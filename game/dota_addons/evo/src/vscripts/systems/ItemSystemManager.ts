import { EventBus } from "../core/EventBus";
import {
    EvoItemStateStore,
    applyBonusBarrierDamage,
    getItemPotencyMultiplier,
    getTotalBarrier,
    isValidUnit,
    markMidasXpBypassUntil,
} from "../items/item_helpers";
import { linkItemSystemModifiers } from "../modifiers/modifier_evo_fortified_bonus";
import { DamageFilterManager } from "./DamageFilterManager";
import { OrderFilterManager } from "./OrderFilterManager";

const FORTIFIED_BLOCKED_ORDERS: ReadonlySet<dotaunitorder_t> = new Set([
    UnitOrder.DROP_ITEM,
    UnitOrder.SELL_ITEM,
    UnitOrder.SET_ITEM_MARK_FOR_SELL,
    UnitOrder.GIVE_ITEM,
    UnitOrder.DISASSEMBLE_ITEM,
    UnitOrder.DROP_ITEM_AT_FOUNTAIN,
    UnitOrder.EJECT_ITEM_FROM_STASH,
]);

const REFRESHER_IMMUNE_ITEMS: ReadonlySet<string> = new Set([
    "item_evo_grand_cross",
    "item_evo_ahura_mazdah",
    "item_evo_cat_figure_of_resistance",
]);

const CHAMPION_CHARGE_ITEMS: ReadonlySet<string> = new Set([
    "item_evo_champion_mentality",
    "item_evo_champions_mentality",
    "item_evo_tetragrammaton",
]);

export class ItemSystemManager {
    private readonly protectedCooldownEndTimes: Map<EntityIndex, number> = new Map();
    private readonly refresherRestoreActive: Set<EntityIndex> = new Set();

    constructor(
        private readonly eventBus: EventBus,
        private readonly damageFilterManager: DamageFilterManager,
        private readonly orderFilterManager: OrderFilterManager
    ) {}

    public init(): void {
        linkItemSystemModifiers();

        this.orderFilterManager.registerGuard((event) => this.onExecuteOrder(event));
        this.damageFilterManager.registerRawHook((event, attacker, victim, isItem, abilityName) =>
            this.onRawDamage(event, attacker, victim, isItem, abilityName)
        );
        this.damageFilterManager.registerPostRuleHook((event, attacker, victim, isItem, abilityName) =>
            this.onPostRuleDamage(event, attacker, victim, isItem, abilityName)
        );

        this.eventBus.on("hero_leveled_up", ({ hero, newUniqueLevels }) => {
            this.onHeroLeveledUp(hero, newUniqueLevels);
        });
        this.eventBus.on("body_morphed", ({ playerId }) => {
            this.onBodyMorphed(playerId);
        });

        ListenToGameEvent("npc_spawned", (event) => this.onNpcSpawned(event), undefined);
        ListenToGameEvent("entity_killed", (event) => this.onEntityKilled(event), undefined);
        ListenToGameEvent("dota_player_used_ability", (event) => this.onAbilityUsed(event), undefined);

        GameRules.GetGameModeEntity().SetContextThink(
            "EvoItemCooldownSnapshot",
            () => {
                this.onCooldownSnapshotTick();
                return 0.25;
            },
            0.25
        );
    }

    private onExecuteOrder(event: ExecuteOrderFilterEvent): boolean {
        if (FORTIFIED_BLOCKED_ORDERS.has(event.order_type)) {
            if (event.entindex_ability > 0) {
                const ent = EntIndexToHScript(event.entindex_ability);
                if (this.isFortifiedItemEntity(ent)) {
                    this.notifyBlockedOrder(event.issuer_player_id_const);
                    return false;
                }
            }
        }

        if (event.order_type === UnitOrder.MOVE_ITEM) {
            const sourceEnt = event.entindex_ability > 0 ? EntIndexToHScript(event.entindex_ability) : undefined;
            const sourceFortified = this.isFortifiedItemEntity(sourceEnt);

            for (const unitIdx of Object.values(event.units)) {
                const unit = EntIndexToHScript(unitIdx);
                if (!isValidUnit(unit)) continue;

                const sourceSlot = this.findSlotOfItem(unit, sourceEnt);
                let targetSlot = -1;
                let targetEntFromIdx: CBaseEntity | undefined;
                if (event.entindex_target >= 0 && event.entindex_target <= 16) {
                    targetSlot = event.entindex_target;
                } else if (event.entindex_target > 16) {
                    targetEntFromIdx = EntIndexToHScript(event.entindex_target);
                    targetSlot = this.findSlotOfItem(unit, targetEntFromIdx);
                }

                const targetItem = targetSlot >= 0 && targetSlot <= 16 ? unit.GetItemInSlot(targetSlot) : undefined;
                const targetFortified =
                    this.isFortifiedItemEntity(targetItem) || this.isFortifiedItemEntity(targetEntFromIdx);

                if (sourceFortified && (targetSlot < 0 || targetSlot > 5)) {
                    this.notifyBlockedOrder(event.issuer_player_id_const);
                    return false;
                }

                if (targetFortified && (sourceSlot < 0 || sourceSlot > 5 || targetSlot < 0 || targetSlot > 5)) {
                    this.notifyBlockedOrder(event.issuer_player_id_const);
                    return false;
                }
            }
        }

        if (event.order_type === UnitOrder.CAST_NO_TARGET && event.entindex_ability > 0) {
            const abilityEnt = EntIndexToHScript(event.entindex_ability) as Partial<CDOTABaseAbility> | undefined;
            if (
                abilityEnt &&
                !abilityEnt.IsNull?.() &&
                IsValidEntity(abilityEnt as CBaseEntity) &&
                abilityEnt.GetAbilityName?.() === "item_refresher"
            ) {
                const now = GameRules.GetDOTATime(false, true);
                for (const unitIdx of Object.values(event.units)) {
                    const unit = EntIndexToHScript(unitIdx);
                    if (isValidUnit(unit)) {
                        this.snapshotProtectedCooldowns(unit, now);
                    }
                }
            }
        }

        return true;
    }

    private findSlotOfItem(unit: CDOTA_BaseNPC, itemEnt: CBaseEntity | undefined): number {
        if (!itemEnt || itemEnt.IsNull() || !IsValidEntity(itemEnt)) return -1;
        const targetIdx = itemEnt.entindex();
        for (let slot = 0; slot <= 16; slot++) {
            const slotItem = unit.GetItemInSlot(slot);
            if (slotItem && !slotItem.IsNull() && IsValidEntity(slotItem) && slotItem.entindex() === targetIdx) {
                return slot;
            }
        }
        return -1;
    }

    private isFortifiedItemEntity(ent: CBaseEntity | undefined): boolean {
        if (!ent || ent.IsNull() || !IsValidEntity(ent)) return false;
        const candidate = ent as Partial<CDOTABaseAbility>;
        if (!candidate.IsItem?.()) return false;
        return EvoItemStateStore.isItemFortified(ent as CDOTA_Item);
    }

    private notifyBlockedOrder(issuerId: PlayerID): void {
        if (!PlayerResource.IsValidPlayerID(issuerId)) return;
        const player = PlayerResource.GetPlayer(issuerId);
        if (!player || player.IsNull()) return;
        EmitSoundOnClient("General.CastFail_InvalidTarget_Hero", player);
    }

    private onRawDamage(
        event: DamageFilterEvent,
        attacker: CDOTA_BaseNPC,
        victim: CDOTA_BaseNPC,
        isItem: boolean,
        abilityName: string | undefined
    ): void {
        const damageFlags = (event as DamageFilterEvent & { damage_flags?: number }).damage_flags ?? 0;

        if (
            !abilityName &&
            event.damagetype_const === DamageTypes.PHYSICAL &&
            (damageFlags & DamageFlag.REFLECTION) === 0 &&
            victim.HasModifier("modifier_evo_no_crit")
        ) {
            const armor = victim.GetPhysicalArmorValue(false);
            const armorFactor = (0.06 * armor) / (1 + 0.06 * Math.abs(armor));
            const expected = Math.max(0, attacker.GetAverageTrueAttackDamage(victim) * (1 - armorFactor));
            if (expected > 0 && event.damage > expected * 1.25) {
                event.damage = expected;
            }
        }

        if (isItem && abilityName !== undefined) {
            const potency = getItemPotencyMultiplier(attacker);
            if (potency > 1.0) {
                event.damage *= potency;
            }
        }

        if (
            !abilityName &&
            event.damagetype_const === DamageTypes.PHYSICAL &&
            victim.HasModifier("modifier_evo_scarlet_edge_debuff")
        ) {
            const armor = victim.GetPhysicalArmorValue(false);
            if (armor > 0) {
                const origMult = 1 - (0.06 * armor) / (1 + 0.06 * armor);
                const newArmor = armor * 0.7;
                const newMult = 1 - (0.06 * newArmor) / (1 + 0.06 * newArmor);
                event.damage *= newMult / Math.max(0.05, origMult);
            }
        }
    }

    private onPostRuleDamage(
        event: DamageFilterEvent,
        attacker: CDOTA_BaseNPC,
        victim: CDOTA_BaseNPC,
        isItem: boolean,
        abilityName: string | undefined
    ): void {
        if (event.damage <= 0 || attacker === victim) return;
        const damageFlags = (event as DamageFilterEvent & { damage_flags?: number }).damage_flags ?? 0;
        if ((damageFlags & DamageFlag.REFLECTION) !== 0) return;

        if (
            attacker.IsRealHero() &&
            victim.IsRealHero() &&
            victim.GetTeamNumber() !== attacker.GetTeamNumber() &&
            attacker.HasModifier("modifier_evo_bounty_katana_passive")
        ) {
            const victimPid = victim.GetPlayerOwnerID();
            if (
                victim.GetLevel() > attacker.GetLevel() ||
                EvoItemStateStore.getHeroKillstreak(victimPid) >= 3
            ) {
                event.damage *= 1.12;
            }
        }

        if (
            abilityName !== undefined &&
            !isItem &&
            victim.GetTeamNumber() !== attacker.GetTeamNumber() &&
            attacker.HasModifier("modifier_evo_archmages_staff_passive") &&
            getTotalBarrier(victim, "magic_or_universal") > 0
        ) {
            applyBonusBarrierDamage(victim, event.damage * 0.40, "magic_or_universal");
        }
    }

    private onHeroLeveledUp(hero: CDOTA_BaseNPC_Hero, newUniqueLevels: number): void {
        if (newUniqueLevels <= 0 || !isValidUnit(hero) || !hero.IsAlive()) return;
        const codex = this.findItemInInventory(hero, "item_evo_codex_of_evolution");
        if (codex) {
            hero.Heal(100 + 0.10 * hero.GetMaxHealth(), codex);
            hero.GiveMana(100 + 0.10 * hero.GetMaxMana());
            return;
        }
        const grimoire = this.findItemInInventory(hero, "item_evo_almas_grimoire");
        if (grimoire) {
            hero.Heal(75 + 0.075 * hero.GetMaxHealth(), grimoire);
            hero.GiveMana(75 + 0.075 * hero.GetMaxMana());
        }
    }

    private onBodyMorphed(playerId: PlayerID): void {
        if (!PlayerResource.IsValidPlayerID(playerId)) return;
        const hero = PlayerResource.GetSelectedHeroEntity(playerId);
        if (!isValidUnit(hero)) return;
        this.syncFortifiedModifier(hero);
    }

    private onNpcSpawned(event: GameEventProvidedProperties & NpcSpawnedEvent): void {
        const unit = EntIndexToHScript(event.entindex);
        if (!isValidUnit(unit) || !unit.IsRealHero()) return;
        this.syncFortifiedModifier(unit);
    }

    private syncFortifiedModifier(unit: CDOTA_BaseNPC): void {
        const bonuses = EvoItemStateStore.getFortifiedBonuses(unit);
        const hasBonuses = Object.keys(bonuses).length > 0;
        if (hasBonuses) {
            unit.AddNewModifier(unit, undefined, "modifier_evo_fortified_bonus", {});
        } else {
            unit.RemoveModifierByName("modifier_evo_fortified_bonus");
        }
    }

    private onEntityKilled(event: GameEventProvidedProperties & EntityKilledEvent): void {
        const victim = EntIndexToHScript(event.entindex_killed);
        if (!isValidUnit(victim) || !victim.IsRealHero() || victim.IsReincarnating()) return;

        const victimPid = victim.GetPlayerOwnerID();
        const hasValidVictimPid = PlayerResource.IsValidPlayerID(victimPid);
        const victimKillstreak = hasValidVictimPid ? EvoItemStateStore.getHeroKillstreak(victimPid) : 0;

        let killerPid: PlayerID | undefined;
        if (event.entindex_attacker !== undefined) {
            const attacker = EntIndexToHScript(event.entindex_attacker);
            if (isValidUnit(attacker)) {
                const rawPid = attacker.GetPlayerOwnerID();
                if (PlayerResource.IsValidPlayerID(rawPid)) {
                    killerPid = rawPid;
                }
            }
        }

        if (
            killerPid !== undefined &&
            killerPid !== victimPid &&
            (!hasValidVictimPid || PlayerResource.GetTeam(killerPid) !== PlayerResource.GetTeam(victimPid))
        ) {
            const killerHero = PlayerResource.GetSelectedHeroEntity(killerPid);
            if (
                isValidUnit(killerHero) &&
                killerHero.IsRealHero() &&
                killerHero.HasItemInInventory("item_evo_bounty_katana")
            ) {
                const isGiantTarget = victim.GetLevel() > killerHero.GetLevel() || victimKillstreak >= 3;
                if (isGiantTarget) {
                    const bonusGold = 150 + 25 * Math.max(0, victim.GetLevel() - killerHero.GetLevel());
                    PlayerResource.ModifyGold(killerPid, bonusGold, true, ModifyGoldReason.HERO_KILL);
                    EvoItemStateStore.addBountyKatanaBonusDamage(killerPid, 3);
                }
            }
        }

        EvoItemStateStore.recordHeroKill(killerPid, hasValidVictimPid ? victimPid : undefined);

        if (hasValidVictimPid) {
            let foundChampionItem = false;
            for (let slot = 0; slot <= 14; slot++) {
                const item = victim.GetItemInSlot(slot);
                if (!item || item.IsNull() || !IsValidEntity(item)) continue;
                if (!CHAMPION_CHARGE_ITEMS.has(item.GetAbilityName())) continue;
                foundChampionItem = true;
                const currentCharges = item.GetCurrentCharges();
                const sourceCharges =
                    currentCharges > 0 ? currentCharges : EvoItemStateStore.getSavedChampionCharges(victimPid);
                const nextCharges = Math.floor(sourceCharges / 2);
                item.SetCurrentCharges(nextCharges);
                EvoItemStateStore.setSavedChampionCharges(victimPid, nextCharges);
            }
            if (!foundChampionItem) {
                const saved = EvoItemStateStore.getSavedChampionCharges(victimPid);
                if (saved > 0) {
                    EvoItemStateStore.setSavedChampionCharges(victimPid, Math.floor(saved / 2));
                }
            }
        }
    }

    private onAbilityUsed(event: GameEventProvidedProperties & DotaPlayerUsedAbilityEvent): void {
        if (event.abilityname === "item_hand_of_midas") {
            const caster = EntIndexToHScript(event.caster_entindex);
            if (isValidUnit(caster)) {
                const pid = caster.GetPlayerOwnerID();
                if (PlayerResource.IsValidPlayerID(pid)) {
                    markMidasXpBypassUntil(pid, 0.25);
                    const midas = this.findItemInInventory(caster, "item_hand_of_midas");
                    if (midas) {
                        EvoItemStateStore.setSavedMidasCharges(pid, midas.GetCurrentCharges());
                    }
                }
            }
            return;
        }
        if (event.abilityname !== "item_refresher") return;
        const caster = EntIndexToHScript(event.caster_entindex);
        if (!isValidUnit(caster)) return;

        const casterIdx = caster.entindex();
        const now = GameRules.GetDOTATime(false, true);
        this.refresherRestoreActive.add(casterIdx);

        const toRestore: Array<{ item: CDOTA_Item; cd: number }> = [];
        for (let slot = 0; slot <= 14; slot++) {
            const item = caster.GetItemInSlot(slot);
            if (!item || item.IsNull() || !IsValidEntity(item)) continue;
            if (!REFRESHER_IMMUNE_ITEMS.has(item.GetAbilityName())) continue;
            const currentCd = item.GetCooldownTimeRemaining();
            const snapEnd = this.protectedCooldownEndTimes.get(item.entindex()) ?? 0;
            const snapCd = Math.max(0, snapEnd - now);
            const restoreCd = Math.max(currentCd, snapCd);
            if (restoreCd > 0) {
                toRestore.push({ item, cd: restoreCd });
                if (currentCd < restoreCd - 0.05) {
                    item.EndCooldown();
                    item.StartCooldown(restoreCd);
                }
            }
        }

        if (toRestore.length === 0) {
            this.refresherRestoreActive.delete(casterIdx);
            return;
        }

        GameRules.GetGameModeEntity().SetContextThink(
            DoUniqueString("EvoRefresherGuard"),
            () => {
                const checkNow = GameRules.GetDOTATime(false, true);
                for (const entry of toRestore) {
                    const item = entry.item;
                    if (!item || item.IsNull() || !IsValidEntity(item)) continue;
                    const targetCd = Math.max(0.05, entry.cd - 0.03);
                    if (item.GetCooldownTimeRemaining() < targetCd - 0.05) {
                        item.EndCooldown();
                        item.StartCooldown(targetCd);
                    }
                    this.protectedCooldownEndTimes.set(item.entindex(), checkNow + item.GetCooldownTimeRemaining());
                }
                this.refresherRestoreActive.delete(casterIdx);
                return undefined;
            },
            0.03
        );
    }

    private onCooldownSnapshotTick(): void {
        const now = GameRules.GetDOTATime(false, true);
        for (let i = 0; i < DOTA_MAX_TEAM_PLAYERS; i++) {
            const playerId = i as PlayerID;
            if (!PlayerResource.IsValidPlayerID(playerId)) continue;
            const hero = PlayerResource.GetSelectedHeroEntity(playerId);
            if (!isValidUnit(hero)) continue;
            if (this.refresherRestoreActive.has(hero.entindex())) continue;
            this.snapshotProtectedCooldowns(hero, now);
        }
    }

    private snapshotProtectedCooldowns(unit: CDOTA_BaseNPC, now: number): void {
        let hasUpgradedMidas = false;
        let vanillaMidasCharges: number | undefined;
        for (let slot = 0; slot <= 14; slot++) {
            const item = unit.GetItemInSlot(slot);
            if (!item || item.IsNull() || !IsValidEntity(item)) continue;
            const itemName = item.GetAbilityName();
            if (itemName === "item_evo_hand_of_midas_2" || itemName === "item_evo_midas_blade") {
                hasUpgradedMidas = true;
            } else if (itemName === "item_hand_of_midas" && vanillaMidasCharges === undefined) {
                vanillaMidasCharges = item.GetCurrentCharges();
            }
            if (!REFRESHER_IMMUNE_ITEMS.has(itemName)) continue;
            const rem = item.GetCooldownTimeRemaining();
            if (rem > 0) {
                this.protectedCooldownEndTimes.set(item.entindex(), now + rem);
            } else {
                this.protectedCooldownEndTimes.delete(item.entindex());
            }
        }
        if (!hasUpgradedMidas && vanillaMidasCharges !== undefined) {
            const pid = unit.GetPlayerOwnerID();
            if (PlayerResource.IsValidPlayerID(pid)) {
                EvoItemStateStore.setSavedMidasCharges(pid, vanillaMidasCharges);
            }
        }
    }

    private findItemInInventory(unit: CDOTA_BaseNPC, itemName: string): CDOTA_Item | undefined {
        for (let slot = 0; slot <= 5; slot++) {
            const item = unit.GetItemInSlot(slot);
            if (item && !item.IsNull() && IsValidEntity(item) && item.GetAbilityName() === itemName) {
                return item;
            }
        }
        return undefined;
    }
}
