import { BossDefinition } from "../../data/bosses_catalog";
import { EVO_CONSTANTS, EVO_PLAYABLE_TEAMS } from "../../data/game_constants";
import { tickBossAdaptiveItemizer } from "./boss_itemizer";
import { getBossBrain } from "./brains/boss_brain_registry";
import {
    ActiveBossRuntime, COMBINED_POTION_COST, HEAL_POTION_BUY_COOLDOWN,
    HEAL_POTION_COST, HEAL_POTION_HP_THRESHOLD, IGNORED_BOSS_ABILITIES,
    computeBossScale, getBossRequiredXp,
} from "./boss_types";

const bossShardKillers: Map<EntityIndex, PlayerID> = new Map();

const BOSS_MUTATION_POOL: readonly string[] = [
    "modifier_evo_mut_colossus",
    "modifier_evo_mut_adaptive_carapace",
    "modifier_evo_mut_colossus_shield",
    "modifier_evo_mut_phase_shift",
    "modifier_evo_mut_mystic_pulse",
    "modifier_evo_mut_blade_resonance",
];

export interface LobbyPowerIndex {
    readonly targetTier: number;
    readonly targetLevel: number;
    readonly targetNetworth: number;
}

export function computeLobbyPowerIndex(): LobbyPowerIndex {
    const samples: Array<{ tier: number; effLevel: number; networth: number }> = [];

    for (let i = 0; i < DOTA_MAX_TEAM_PLAYERS; i++) {
        const pid = i as PlayerID;
        if (!PlayerResource.IsValidPlayerID(pid)) continue;
        if (!EVO_PLAYABLE_TEAMS.includes(PlayerResource.GetTeam(pid))) continue;
        const hero = PlayerResource.GetSelectedHeroEntity(pid);
        if (!hero || hero.IsNull() || !IsValidEntity(hero)) continue;

        const tierMod = hero.FindModifierByName("modifier_evo_hero_tier");
        const tier = Math.max(1, tierMod ? tierMod.GetStackCount() : 1);
        const effLevel = Math.min(EVO_CONSTANTS.BOSS_MAX_LEVEL, (tier - 1) * 4 + hero.GetLevel() + 1);

        let itemValue = 0;
        for (let slot = 0; slot <= 8; slot++) {
            const item = hero.GetItemInSlot(slot);
            if (item && !item.IsNull()) {
                itemValue += item.GetCost();
            }
        }
        const networth = itemValue + PlayerResource.GetGold(pid);
        samples.push({ tier, effLevel, networth });
    }

    if (samples.length === 0) {
        return { targetTier: 1, targetLevel: 1, targetNetworth: 0 };
    }

    samples.sort((a, b) => b.effLevel * 1000 + b.networth - (a.effLevel * 1000 + a.networth));
    const topCount = Math.max(1, Math.ceil(samples.length / 2));

    let sumTier = 0;
    let sumLevel = 0;
    let sumNetworth = 0;
    for (let i = 0; i < topCount; i++) {
        sumTier += samples[i].tier;
        sumLevel += samples[i].effLevel;
        sumNetworth += samples[i].networth;
    }

    const avgTier = sumTier / topCount;
    const avgLevel = sumLevel / topCount;
    const avgNetworth = sumNetworth / topCount;
    const leader = samples[0];

    return {
        targetTier: Math.max(1, Math.round(avgTier * 0.6 + leader.tier * 0.4)),
        targetLevel: Math.min(
            EVO_CONSTANTS.BOSS_MAX_LEVEL,
            Math.max(1, Math.round(avgLevel * 0.6 + leader.effLevel * 0.4))
        ),
        targetNetworth: Math.floor(avgNetworth * 0.6 + leader.networth * 0.4),
    };
}

export function applyBossMutations(runtime: ActiveBossRuntime, unit: CDOTA_BaseNPC, targetTier: number): void {
    const desiredCount = targetTier >= 4 ? 2 : targetTier >= 3 ? 1 : 0;

    while (runtime.grantedMutations.length < desiredCount) {
        const available = BOSS_MUTATION_POOL.filter((m) => !runtime.grantedMutations.includes(m));
        if (available.length === 0) break;
        const chosen = available[RandomInt(0, available.length - 1)];
        runtime.grantedMutations.push(chosen);
        if (IsInToolsMode()) {
            GameRules.SendCustomMessage(`[Evo] ${runtime.definition.id} mutated: ${chosen}`, 0, 0);
        }
    }

    for (const modName of runtime.grantedMutations) {
        if (!unit.HasModifier(modName)) {
            unit.AddNewModifier(unit, undefined, modName, {});
        }
    }
}

export function tickBossLiveCatchup(runtime: ActiveBossRuntime, unit: CDOTA_BaseNPC, now: number): void {
    if (now - runtime.lastCatchupTime < 5.0) return;
    if (now - runtime.lastHeroDamageTime < 4.0) return;
    runtime.lastCatchupTime = now;

    const index = computeLobbyPowerIndex();
    unit.AddNewModifier(unit, undefined, "modifier_evo_boss_resilience", { lobby_tier: index.targetTier });
    applyBossMutations(runtime, unit, index.targetTier);

    let goldDelta = 0;
    const desiredNetworth = Math.floor(index.targetNetworth * 1.15);
    const currentNetworth = runtime.spentGold + runtime.gold;
    if (desiredNetworth > currentNetworth) {
        goldDelta = Math.min(3500, desiredNetworth - currentNetworth);
    }

    if (goldDelta > 0) {
        grantBossProgress(runtime, 0, goldDelta);
        tickBossAdaptiveItemizer(runtime, unit, now);
    }
}

const TALENT_FIRST_UNLOCK_LEVELS: readonly number[] = [10, 15, 20, 25];
const TALENT_SECOND_UNLOCK_LEVELS: readonly number[] = [27, 28, 29, 30];

function pickNextBossTalent(
    hero: CDOTA_BaseNPC_Hero, definition: BossDefinition, skipped: ReadonlySet<string>, runtime?: ActiveBossRuntime
): CDOTABaseAbility | undefined {
    const talents: CDOTABaseAbility[] = [];
    for (let i = 0; i < hero.GetAbilityCount(); i++) {
        const ab = hero.GetAbilityByIndex(i);
        if (!ab || ab.IsNull()) continue;
        const name = ab.GetAbilityName();
        if (name.startsWith("special_bonus_") && !name.startsWith("special_bonus_evo_")) talents.push(ab);
    }
    const heroLevel = hero.GetLevel();
    const pairs = Math.min(4, Math.floor(talents.length / 2));
    const brain = getBossBrain(definition.id);

    for (let tier = 0; tier < pairs; tier++) {
        if (heroLevel < TALENT_FIRST_UNLOCK_LEVELS[tier]) continue;
        const left = talents[tier * 2];
        const right = talents[tier * 2 + 1];
        if (left.GetLevel() > 0 || right.GetLevel() > 0) continue;
        const preferred = brain?.chooseTalent?.(runtime, hero, tier, left, right);
        if (preferred && !skipped.has(preferred.GetAbilityName())) return preferred;
        const opts = [left, right].filter((t) => !skipped.has(t.GetAbilityName()));
        if (opts.length > 0) return opts[RandomInt(0, opts.length - 1)];
    }

    for (let tier = 0; tier < pairs; tier++) {
        if (heroLevel < TALENT_SECOND_UNLOCK_LEVELS[tier]) continue;
        const left = talents[tier * 2];
        const right = talents[tier * 2 + 1];
        if (left.GetLevel() === 0 && !skipped.has(left.GetAbilityName())) return left;
        if (right.GetLevel() === 0 && !skipped.has(right.GetAbilityName())) return right;
    }

    return undefined;
}

function canUpgradeBossAbility(
    hero: CDOTA_BaseNPC_Hero,
    ability: CDOTABaseAbility | undefined,
    skipped: ReadonlySet<string>
): ability is CDOTABaseAbility {
    if (!ability || ability.IsNull()) return false;
    const name = ability.GetAbilityName();
    if (skipped.has(name) || IGNORED_BOSS_ABILITIES.has(name)) return false;
    if (ability.IsHidden()) return false;
    if (ability.GetLevel() >= ability.GetMaxLevel()) return false;
    if (hero.GetLevel() < ability.GetHeroLevelRequiredToUpgrade()) return false;
    const learnResult = ability.CanAbilityBeUpgraded() as unknown;
    if (learnResult === false || (typeof learnResult === "number" && learnResult !== 0)) {
        return false;
    }
    return true;
}

function pickNextAbilityToUpgrade(
    hero: CDOTA_BaseNPC_Hero, definition: BossDefinition, skipped: ReadonlySet<string>, runtime?: ActiveBossRuntime
): CDOTABaseAbility | undefined {
    const abilityCount = hero.GetAbilityCount();

    for (let i = 0; i < abilityCount; i++) {
        const ability = hero.GetAbilityByIndex(i);
        if (!canUpgradeBossAbility(hero, ability, skipped)) continue;
        if (ability.GetAbilityType() === AbilityTypes.ULTIMATE) {
            return ability;
        }
    }

    const talent = pickNextBossTalent(hero, definition, skipped, runtime);
    if (talent) return talent;

    for (const preferredName of definition.abilityUpgradeOrder) {
        const ability = hero.FindAbilityByName(preferredName);
        if (canUpgradeBossAbility(hero, ability, skipped) && ability.GetLevel() === 0) return ability;
    }

    for (const preferredName of definition.abilityUpgradeOrder) {
        const ability = hero.FindAbilityByName(preferredName);
        if (canUpgradeBossAbility(hero, ability, skipped)) return ability;
    }

    for (let i = 0; i < abilityCount; i++) {
        const ability = hero.GetAbilityByIndex(i);
        if (!canUpgradeBossAbility(hero, ability, skipped)) continue;
        const name = ability.GetAbilityName();
        if (name.startsWith("special_bonus_") || ability.IsAttributeBonus()) continue;
        return ability;
    }

    return undefined;
}

export function upgradeBossHeroAbilities(
    hero: CDOTA_BaseNPC_Hero, definition: BossDefinition, runtime?: ActiveBossRuntime
): void {
    const skipped = new Set<string>();
    let safety = 40;
    while (hero.GetAbilityPoints() > 0 && safety > 0) {
        safety -= 1;
        const pointsBefore = hero.GetAbilityPoints();
        const chosen = pickNextAbilityToUpgrade(hero, definition, skipped, runtime);
        if (!chosen) break;

        hero.UpgradeAbility(chosen);
        if (chosen.GetAbilityName().startsWith("special_bonus_") && chosen.GetLevel() === 0) {
            chosen.SetLevel(1);
            hero.SetAbilityPoints(Math.max(0, pointsBefore - 1));
        }
        if (hero.GetAbilityPoints() >= pointsBefore) {
            skipped.add(chosen.GetAbilityName());
        }
    }
}

export function syncBossAbilitiesLevel(unit: CDOTA_BaseNPC, bossLevel: number): void {
    const targetAbilityLevel = Math.min(15, Math.max(1, Math.floor((bossLevel - 1) / 8) + 1));
    for (let i = 0; i < unit.GetAbilityCount(); i++) {
        const ability = unit.GetAbilityByIndex(i);
        if (!ability || ability.IsNull()) continue;
        const capped = Math.min(ability.GetMaxLevel(), targetAbilityLevel);
        if (ability.GetLevel() < capped) {
            ability.SetLevel(capped);
        }
    }
}

export function equipPurchasedItems(unit: CDOTA_BaseNPC, runtime: ActiveBossRuntime): void {
    for (const itemName of runtime.purchasedItems) {
        unit.AddItemByName(itemName);
    }
}

export function syncBossCatchupOnSpawn(runtime: ActiveBossRuntime, _matchTime: number): void {
    const index = computeLobbyPowerIndex();
    const desiredNetworth = Math.floor(index.targetNetworth * 1.15);
    const currentNetworth = runtime.spentGold + runtime.gold;
    if (desiredNetworth > currentNetworth) {
        runtime.gold += desiredNetworth - currentNetworth;
    }
}

export function grantBossProgress(
    runtime: ActiveBossRuntime,
    xpDelta: number,
    goldDelta: number,
    allowWhileDead: boolean = false
): void {
    const unit = runtime.unit;
    const isAliveUnit = unit !== undefined && !unit.IsNull() && IsValidEntity(unit) && unit.IsAlive();
    if (!isAliveUnit && !allowWhileDead) return;

    runtime.xp += xpDelta;
    runtime.gold += goldDelta;

    if (isAliveUnit && unit.IsHero()) {
        const nativeLevel = unit.GetLevel();
        if (nativeLevel > runtime.level) {
            runtime.level = nativeLevel;
        }
    }

    let leveledUp = false;
    while (runtime.level < EVO_CONSTANTS.BOSS_MAX_LEVEL) {
        const nextLevel = runtime.level + 1;
        const requiredXp = getBossRequiredXp(nextLevel);
        if (runtime.xp < requiredXp) break;

        runtime.level = nextLevel;
        leveledUp = true;
        if (isAliveUnit) {
            if (unit.IsHero()) {
                while (unit.GetLevel() < runtime.level) {
                    unit.HeroLevelUp(false);
                }
            } else if (unit.IsCreature()) {
                unit.CreatureLevelUp(1);
            }
        }
    }

    if (!isAliveUnit) return;

    if (leveledUp) {
        unit.SetModelScale(computeBossScale(runtime.definition, runtime.level));
    }

    if (unit.IsHero()) {
        if (unit.GetAbilityPoints() > 0) {
            upgradeBossHeroAbilities(unit, runtime.definition, runtime);
        }
    } else {
        syncBossAbilitiesLevel(unit, runtime.level);
    }

    tickBossAdaptiveItemizer(runtime, unit, GameRules.GetDOTATime(false, false));
}

export function dropBossCore(_definition: BossDefinition, origin: Vector, killerPlayerId?: PlayerID): void {
    const shard = CreateItem("item_aghanims_shard_roshan", undefined, undefined);
    if (shard && !shard.IsNull()) {
        shard.SetPurchaseTime(0);
        CreateItemOnPositionSync(origin, shard);
        const shardDestination = Vector(
            origin.x + RandomFloat(-140, -40),
            origin.y + RandomFloat(-140, 140),
            origin.z
        );
        shard.LaunchLoot(false, 280, 0.7, shardDestination, undefined);
        if (killerPlayerId !== undefined && PlayerResource.IsValidPlayerID(killerPlayerId)) {
            bossShardKillers.set(shard.entindex(), killerPlayerId);
        }
    }

    const chest = CreateItem("item_evo_boss_reward_chest", undefined, undefined);
    if (chest && !chest.IsNull()) {
        chest.SetPurchaseTime(0);
        CreateItemOnPositionSync(origin, chest);
        const chestDestination = Vector(
            origin.x + RandomFloat(40, 140),
            origin.y + RandomFloat(-140, 140),
            origin.z
        );
        chest.LaunchLoot(false, 280, 0.7, chestDestination, undefined);
    }
}

export function filterBossShardOrder(event: ExecuteOrderFilterEvent): boolean {
    if (event.order_type !== UnitOrder.ATTACK_TARGET) return true;

    const target = EntIndexToHScript(event.entindex_target);
    if (target && !target.IsNull() && IsValidEntity(target) && target.GetClassname() === "dota_item_drop") {
        const contained = (target as CDOTA_Item_Physical).GetContainedItem();
        if (
            contained &&
            !contained.IsNull() &&
            IsValidEntity(contained) &&
            contained.GetAbilityName() === "item_aghanims_shard_roshan"
        ) {
            const killerPid = bossShardKillers.get(contained.entindex());
            if (killerPid !== undefined && event.issuer_player_id_const !== killerPid) {
                if (PlayerResource.IsValidPlayerID(event.issuer_player_id_const)) {
                    const player = PlayerResource.GetPlayer(event.issuer_player_id_const);
                    if (player && !player.IsNull()) {
                        EmitSoundOnClient("General.CastFail_InvalidTarget_Hero", player);
                    }
                }
                return false;
            }
        }
    }

    return true;
}

function hasFreeInventorySlot(unit: CDOTA_BaseNPC): boolean {
    for (let slot = 0; slot < 6; slot++) {
        const item = unit.GetItemInSlot(slot);
        if (!item || item.IsNull()) return true;
    }
    return false;
}

export function tryMaintainBossHealth(
    runtime: ActiveBossRuntime,
    unit: CDOTA_BaseNPC,
    hpRatio: number,
    now: number
): void {
    if (hpRatio > HEAL_POTION_HP_THRESHOLD) return;
    if (now - runtime.lastHeroDamageTime < 3.0) return;
    if (
        unit.HasModifier("modifier_heal_potion_active") ||
        unit.HasModifier("modifier_combined_potion_active") ||
        unit.HasModifier("modifier_flask_healing")
    ) {
        return;
    }

    const existing =
        unit.FindItemInInventory("item_combined_potion") ??
        unit.FindItemInInventory("item_heal_potion") ??
        unit.FindItemInInventory("item_flask");

    if (existing && !existing.IsNull() && existing.IsFullyCastable()) {
        ExecuteOrderFromTable({
            UnitIndex: unit.entindex(),
            OrderType: UnitOrder.CAST_TARGET,
            TargetIndex: unit.entindex(),
            AbilityIndex: existing.entindex(),
            Queue: false,
        });
        return;
    }

    if (now - runtime.lastHealBuyTime < HEAL_POTION_BUY_COOLDOWN) return;
    if (!hasFreeInventorySlot(unit)) return;

    const maxMana = unit.GetMaxMana();
    const lowMana = maxMana > 0 && unit.GetMana() / maxMana < 0.55;
    let potionName: string | undefined;
    let potionCost = 0;

    if (lowMana && runtime.gold >= COMBINED_POTION_COST) {
        potionName = "item_combined_potion";
        potionCost = COMBINED_POTION_COST;
    } else if (runtime.gold >= HEAL_POTION_COST) {
        potionName = "item_heal_potion";
        potionCost = HEAL_POTION_COST;
    }

    if (!potionName) return;

    runtime.gold -= potionCost;
    runtime.lastHealBuyTime = now;
    const bought = unit.AddItemByName(potionName);
    if (bought && !bought.IsNull()) {
        ExecuteOrderFromTable({
            UnitIndex: unit.entindex(),
            OrderType: UnitOrder.CAST_TARGET,
            TargetIndex: unit.entindex(),
            AbilityIndex: bought.entindex(),
            Queue: false,
        });
    }
}

export function consumeRuneForBoss(
    runtime: ActiveBossRuntime,
    unit: CDOTA_BaseNPC,
    rune: CBaseEntity
): void {
    if (!rune || rune.IsNull() || !IsValidEntity(rune)) return;
    const runeApi = rune as unknown as { GetRuneType?: () => RuneType };
    const runeType = runeApi.GetRuneType !== undefined ? runeApi.GetRuneType() : RuneType.BOUNTY;

    if (runeType === RuneType.BOUNTY) {
        grantBossProgress(runtime, 220, 250);
    } else if (runeType === RuneType.DOUBLEDAMAGE) {
        unit.AddNewModifier(unit, undefined, "modifier_rune_doubledamage", { duration: 45 });
    } else if (runeType === RuneType.HASTE) {
        unit.AddNewModifier(unit, undefined, "modifier_rune_haste", { duration: 22 });
    } else if (runeType === RuneType.REGENERATION) {
        unit.AddNewModifier(unit, undefined, "modifier_rune_regen", { duration: 30 });
    } else if (runeType === RuneType.ARCANE) {
        unit.AddNewModifier(unit, undefined, "modifier_rune_arcane", { duration: 50 });
    } else if (runeType === RuneType.SHIELD) {
        unit.AddNewModifier(unit, undefined, "modifier_rune_shield", { duration: 75 });
    } else {
        unit.AddNewModifier(unit, undefined, "modifier_rune_haste", { duration: 12 });
        grantBossProgress(runtime, 180, 180);
    }

    unit.EmitSound("General.RunePickUp");
    UTIL_Remove(rune);
}
