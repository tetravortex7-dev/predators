import { EVO_CONSTANTS } from "../../data/game_constants";
import { BaseItem, registerItem } from "../../lib/dota_ts_adapter";
import { EvoItemStateStore, isValidUnit } from "../item_helpers";

interface StatRangeSpec {
    key: string;
    minKey: string;
    maxKey: string;
    defaultMin: number;
    defaultMax: number;
    label: string;
    suffix?: string;
}

export interface GemConfig {
    displayName: string;
    soundName: string;
    stats: readonly StatRangeSpec[];
}

interface ChestRewardEntry {
    itemName: string;
    displayName: string;
    weight: number;
    isElite: boolean;
}

const EXCLUDED_FORTIFY_ITEMS: ReadonlySet<string> = new Set([
    "item_evo_relic_mask",
    "item_evo_gem_amber",
    "item_evo_gem_dark",
    "item_evo_gem_emerald",
    "item_evo_gem_solar",
    "item_evo_grand_magus_core",
    "item_evo_boss_reward_chest",
    "item_evo_boss_core_alpha",
    "item_evo_boss_core_beta",
    "item_awful_mask_lua",
    "item_demons_claw_lua",
    "item_ring_of_the_void_lua",
    "item_aegis",
    "item_cheese",
    "item_refresher_shard",
    "item_roshans_banner",
    "item_aghanims_shard",
    "item_aghanims_shard_roshan",
    "item_ultimate_scepter_roshan",
    "item_tpscroll",
    "item_bottle",
    "item_gem",
    "item_smoke_of_deceit",
    "item_dust",
    "item_ward_observer",
    "item_ward_sentry",
    "item_ward_dispenser",
    "item_tango",
    "item_tango_single",
    "item_clarity",
    "item_flask",
    "item_enchanted_mango",
    "item_faerie_fire",
    "item_blood_grenade",
    "item_royal_jelly",
    "item_experience_tome",
    "item_tome_of_knowledge",
    "item_spellshop_sell_lua",
    "item_famango",
    "item_great_famango",
    "item_greater_famango",
    "item_block_of_cheese",
    "item_repair_kit",
    "item_courier",
    "item_flying_courier",
    "item_tier1_token",
    "item_tier2_token",
    "item_tier3_token",
    "item_tier4_token",
    "item_tier5_token",
    "item_madstone_bundle",
    "item_rapier",
]);

const CHEST_REWARDS: readonly ChestRewardEntry[] = [
    { itemName: "item_evo_gem_amber", displayName: "Amber Inlay Gem", weight: 235, isElite: false },
    { itemName: "item_evo_gem_dark", displayName: "Dark Inlay Gem", weight: 235, isElite: false },
    { itemName: "item_evo_gem_emerald", displayName: "Emerald Inlay Gem", weight: 235, isElite: false },
    { itemName: "item_evo_gem_solar", displayName: "Solar Inlay Gem", weight: 235, isElite: false },
    { itemName: "item_evo_grand_magus_core", displayName: "Grand Magus Core", weight: 60, isElite: true },
];

const AMBER_GEM_CONFIG: GemConfig = {
    displayName: "Amber Inlay Gem",
    soundName: "Item.MoonShard.Consume",
    stats: [
        { key: "bonus_health", minKey: "min_health", maxKey: "max_health", defaultMin: 180, defaultMax: 320, label: "Health" },
        { key: "bonus_armor", minKey: "min_armor", maxKey: "max_armor", defaultMin: 4, defaultMax: 8, label: "Armor" },
    ],
};

const DARK_GEM_CONFIG: GemConfig = {
    displayName: "Dark Inlay Gem",
    soundName: "Item.MoonShard.Consume",
    stats: [
        { key: "bonus_damage", minKey: "min_damage", maxKey: "max_damage", defaultMin: 18, defaultMax: 34, label: "Damage" },
        { key: "bonus_attack_speed", minKey: "min_attack_speed", maxKey: "max_attack_speed", defaultMin: 15, defaultMax: 30, label: "Attack Speed" },
    ],
};

const EMERALD_GEM_CONFIG: GemConfig = {
    displayName: "Emerald Inlay Gem",
    soundName: "Item.MoonShard.Consume",
    stats: [
        { key: "bonus_agi", minKey: "min_agi", maxKey: "max_agi", defaultMin: 10, defaultMax: 18, label: "Agility" },
        { key: "bonus_move_speed", minKey: "min_move_speed", maxKey: "max_move_speed", defaultMin: 15, defaultMax: 25, label: "Move Speed" },
    ],
};

const SOLAR_GEM_CONFIG: GemConfig = {
    displayName: "Solar Inlay Gem",
    soundName: "Item.MoonShard.Consume",
    stats: [
        { key: "bonus_int", minKey: "min_int", maxKey: "max_int", defaultMin: 10, defaultMax: 18, label: "Intelligence" },
        { key: "bonus_spell_amp", minKey: "min_spell_amp", maxKey: "max_spell_amp", defaultMin: 5, defaultMax: 10, label: "Spell Amp", suffix: "%" },
    ],
};

const GRAND_MAGUS_CORE_CONFIG: GemConfig = {
    displayName: "Grand Magus Core",
    soundName: "DOTA_Item.Refresher.Activate",
    stats: [
        { key: "bonus_str", minKey: "min_str", maxKey: "max_str", defaultMin: 14, defaultMax: 22, label: "Strength" },
        { key: "bonus_agi", minKey: "min_agi", maxKey: "max_agi", defaultMin: 14, defaultMax: 22, label: "Agility" },
        { key: "bonus_int", minKey: "min_int", maxKey: "max_int", defaultMin: 14, defaultMax: 22, label: "Intelligence" },
        { key: "bonus_damage", minKey: "min_damage", maxKey: "max_damage", defaultMin: 30, defaultMax: 50, label: "Damage" },
        { key: "bonus_health", minKey: "min_health", maxKey: "max_health", defaultMin: 300, defaultMax: 500, label: "Health" },
    ],
};

export const GEM_CONFIG_BY_NAME: Record<string, GemConfig> = {
    item_evo_gem_amber: AMBER_GEM_CONFIG,
    item_evo_gem_dark: DARK_GEM_CONFIG,
    item_evo_gem_emerald: EMERALD_GEM_CONFIG,
    item_evo_gem_solar: SOLAR_GEM_CONFIG,
    item_evo_grand_magus_core: GRAND_MAGUS_CORE_CONFIG,
};

export type GemSocketOpener = (caster: CDOTA_BaseNPC, gemItem: CDOTA_Item, config: GemConfig) => void;
const openerHost = globalThis as unknown as { __evoGemSocketOpener?: GemSocketOpener };

export function registerGemSocketOpener(opener: GemSocketOpener): void {
    openerHost.__evoGemSocketOpener = opener;
}

function readSpecialValue(ability: CDOTABaseAbility | undefined, key: string, fallback: number): number {
    if (!ability || ability.IsNull()) return fallback;
    const val = ability.GetSpecialValueFor(key);
    return val !== 0 ? val : fallback;
}

function consumeSingleItemUse(_caster: CDOTA_BaseNPC, item: CDOTA_Item): void {
    if (!item || item.IsNull() || !IsValidEntity(item)) return;
    item.SpendCharge(0.01);
}

export function isFortifiableCandidate(item: CDOTA_Item | undefined, selfItem?: CDOTA_Item): item is CDOTA_Item {
    if (!item || item.IsNull() || !IsValidEntity(item)) return false;
    if (selfItem !== undefined && item === selfItem) return false;
    if (EvoItemStateStore.isItemFortified(item)) return false;
    if (!item.IsPermanent() || item.IsStackable()) return false;
    if (item.IsRecipe()) return false;
    if (item.IsActiveNeutral()) return false;

    const name = item.GetAbilityName();
    if (EXCLUDED_FORTIFY_ITEMS.has(name)) return false;
    if (
        name.startsWith("item_recipe_") ||
        name.startsWith("item_evo_gem_") ||
        name.startsWith("item_evo_boss_") ||
        name.startsWith("item_evo_relic_")
    ) {
        return false;
    }

    return true;
}

export function getFortifiableCandidates(caster: CDOTA_BaseNPC, selfItem?: CDOTA_Item): CDOTA_Item[] {
    const candidates: CDOTA_Item[] = [];
    for (let slot = 0; slot <= 5; slot++) {
        const slotItem = caster.GetItemInSlot(slot);
        if (isFortifiableCandidate(slotItem, selfItem)) {
            candidates.push(slotItem);
        }
    }
    return candidates;
}

function findBestFortifiableTarget(caster: CDOTA_BaseNPC, selfItem: CDOTA_Item): CDOTA_Item | undefined {
    let bestItem: CDOTA_Item | undefined;
    let bestCost = -1;

    for (let slot = 0; slot <= 5; slot++) {
        const slotItem = caster.GetItemInSlot(slot);
        if (!isFortifiableCandidate(slotItem, selfItem)) continue;
        const cost = slotItem.GetCost();
        if (cost > bestCost) {
            bestCost = cost;
            bestItem = slotItem;
        }
    }

    return bestItem;
}

export function lockFortifiedItem(targetItem: CDOTA_Item): void {
    const lockable = targetItem as CDOTA_Item & {
        SetSellable?: (sellable: boolean) => void;
        SetDroppable?: (droppable: boolean) => void;
    };
    if (lockable.SetSellable !== undefined) {
        lockable.SetSellable(false);
    }
    if (lockable.SetDroppable !== undefined) {
        lockable.SetDroppable(false);
    }
}

function refreshFortifiedModifier(caster: CDOTA_BaseNPC): void {
    const existing = caster.FindModifierByName("modifier_evo_fortified_bonus");
    if (existing && !existing.IsNull()) {
        existing.ForceRefresh();
    } else {
        caster.AddNewModifier(caster, undefined, "modifier_evo_fortified_bonus", {});
    }
}

function notifyFail(caster: CDOTA_BaseNPC, message: string): void {
    const playerId = caster.GetPlayerOwnerID();
    if (PlayerResource.IsValidPlayerID(playerId)) {
        const player = PlayerResource.GetPlayer(playerId);
        if (player && !player.IsNull()) {
            EmitSoundOnClient("General.CastFail_InvalidTarget_Hero", player);
        }
    }
    GameRules.SendCustomMessage(message, 0, 0);
}

export function applyFortificationToTarget(
    caster: CDOTA_BaseNPC,
    gemItem: CDOTA_Item,
    targetItem: CDOTA_Item,
    config: GemConfig
): boolean {
    if (!isFortifiableCandidate(targetItem, gemItem)) {
        return false;
    }

    const bonuses: Record<string, number> = {};
    const summaryParts: string[] = [];
    for (const spec of config.stats) {
        const minVal = Math.floor(readSpecialValue(gemItem, spec.minKey, spec.defaultMin));
        const maxVal = Math.floor(readSpecialValue(gemItem, spec.maxKey, spec.defaultMax));
        const low = Math.min(minVal, maxVal);
        const high = Math.max(minVal, maxVal);
        const rolled = RandomInt(low, high);
        if (rolled > 0) {
            bonuses[spec.key] = rolled;
            summaryParts.push(`+${rolled}${spec.suffix ?? ""} ${spec.label}`);
        }
    }

    EvoItemStateStore.fortifyItem(targetItem, bonuses, gemItem.GetAbilityName(), config.displayName);
    lockFortifiedItem(targetItem);
    refreshFortifiedModifier(caster);

    caster.EmitSound(config.soundName);
    const targetName = targetItem.GetAbilityName();
    GameRules.SendCustomMessage(`[Evo] ${config.displayName} fortified ${targetName}: ${summaryParts.join(", ")}`, 0, 0);
    consumeSingleItemUse(caster, gemItem);
    return true;
}

function applyFortificationGem(caster: CDOTA_BaseNPC, gemItem: CDOTA_Item, config: GemConfig): void {
    const targetItem = findBestFortifiableTarget(caster, gemItem);
    if (!targetItem || !applyFortificationToTarget(caster, gemItem, targetItem, config)) {
        gemItem.EndCooldown();
        notifyFail(caster, "[Evo] No eligible unfortified permanent item found in main inventory slots.");
    }
}

function rollChestReward(): ChestRewardEntry {
    let totalWeight = 0;
    for (const entry of CHEST_REWARDS) {
        totalWeight += entry.weight;
    }

    const roll = RandomInt(1, totalWeight);
    let cumulative = 0;
    for (const entry of CHEST_REWARDS) {
        cumulative += entry.weight;
        if (roll <= cumulative) {
            return entry;
        }
    }

    return CHEST_REWARDS[0];
}

function grantChestReward(
    caster: CDOTA_BaseNPC,
    itemName: string,
    ownerPlayer: CDOTAPlayerController | undefined,
    purchaser: CDOTA_BaseNPC_Hero | undefined,
    origin: Vector
): void {
    const maxSlot = caster.IsHero() ? 8 : 5;
    let hasEmptySlot = false;
    for (let slot = 0; slot <= maxSlot; slot++) {
        const slotItem = caster.GetItemInSlot(slot);
        if (!slotItem || slotItem.IsNull() || !IsValidEntity(slotItem)) {
            hasEmptySlot = true;
        } else if (slotItem.GetAbilityName() === itemName && slotItem.IsStackable()) {
            slotItem.SetCurrentCharges(slotItem.GetCurrentCharges() + 1);
            return;
        }
    }

    const created = CreateItem(itemName, ownerPlayer, purchaser);
    if (!created || created.IsNull() || !IsValidEntity(created)) return;
    created.SetPurchaseTime(0);

    if (hasEmptySlot) {
        caster.AddItem(created);
        if (created.GetParent() === caster) {
            return;
        }
    }

    CreateItemOnPositionSync(origin, created);
    const dropPos = Vector(
        origin.x + RandomFloat(-80, 80),
        origin.y + RandomFloat(-80, 80),
        origin.z
    );
    created.LaunchLoot(false, 180, 0.45, dropPos, undefined);
}

@registerItem("item_evo_relic_mask")
export class item_evo_relic_mask extends BaseItem {}

class EvoFortificationGemBase extends BaseItem {
    protected getGemConfig(): GemConfig {
        return AMBER_GEM_CONFIG;
    }

    public CastFilterResult(): UnitFilterResult {
        if (!IsServer()) return UnitFilterResult.SUCCESS;
        if (!EVO_CONSTANTS.ENABLE_GEM_FORTIFICATION) return UnitFilterResult.FAIL_CUSTOM;
        const caster = this.GetCaster();
        if (
            !isValidUnit(caster) ||
            caster.IsIllusion() ||
            !caster.IsAlive() ||
            !caster.HasInventory() ||
            !findBestFortifiableTarget(caster, this)
        ) {
            return UnitFilterResult.FAIL_CUSTOM;
        }
        return UnitFilterResult.SUCCESS;
    }

    public GetCustomCastError(): string {
        return "#evo_gem_no_fortifiable_item";
    }

    public OnSpellStart(): void {
        if (!IsServer() || !EVO_CONSTANTS.ENABLE_GEM_FORTIFICATION) return;
        const caster = this.GetCaster();
        if (!isValidUnit(caster) || caster.IsIllusion() || !caster.IsAlive() || !caster.HasInventory()) return;
        const config = this.getGemConfig();
        const opener = openerHost.__evoGemSocketOpener;
        if (opener) {
            opener(caster, this, config);
        } else {
            applyFortificationGem(caster, this, config);
        }
    }
}

@registerItem("item_evo_gem_amber")
export class item_evo_gem_amber extends EvoFortificationGemBase {
    protected getGemConfig(): GemConfig {
        return AMBER_GEM_CONFIG;
    }
}

@registerItem("item_evo_gem_dark")
export class item_evo_gem_dark extends EvoFortificationGemBase {
    protected getGemConfig(): GemConfig {
        return DARK_GEM_CONFIG;
    }
}

@registerItem("item_evo_gem_emerald")
export class item_evo_gem_emerald extends EvoFortificationGemBase {
    protected getGemConfig(): GemConfig {
        return EMERALD_GEM_CONFIG;
    }
}

@registerItem("item_evo_gem_solar")
export class item_evo_gem_solar extends EvoFortificationGemBase {
    protected getGemConfig(): GemConfig {
        return SOLAR_GEM_CONFIG;
    }
}

@registerItem("item_evo_grand_magus_core")
export class item_evo_grand_magus_core extends EvoFortificationGemBase {
    protected getGemConfig(): GemConfig {
        return GRAND_MAGUS_CORE_CONFIG;
    }
}

@registerItem("item_evo_boss_reward_chest")
export class item_evo_boss_reward_chest extends BaseItem {
    public OnSpellStart(): void {
        if (!IsServer() || !EVO_CONSTANTS.ENABLE_GEM_FORTIFICATION) return;
        const caster = this.GetCaster();
        if (!isValidUnit(caster) || caster.IsIllusion() || !caster.IsAlive() || !caster.HasInventory()) return;

        const origin = caster.GetAbsOrigin();
        const playerId = caster.GetPlayerOwnerID();
        const ownerPlayer = PlayerResource.IsValidPlayerID(playerId)
            ? PlayerResource.GetPlayer(playerId)
            : undefined;
        const purchaser = caster.IsHero()
            ? caster
            : (PlayerResource.IsValidPlayerID(playerId) ? PlayerResource.GetSelectedHeroEntity(playerId) : undefined);

        if (!EVO_CONSTANTS.ENABLE_GEM_FORTIFICATION) {
            const minutes = Math.max(0, GameRules.GetDOTATime(false, false) / 60);
            const progress = Math.min(1, minutes / EVO_CONSTANTS.BOSS_CHEST_GOLD_SCALE_MINUTES);
            const spread = 100;
            const span = Math.max(0, EVO_CONSTANTS.BOSS_CHEST_GOLD_MAX - EVO_CONSTANTS.BOSS_CHEST_GOLD_MIN - spread);
            const minRoll = Math.round(EVO_CONSTANTS.BOSS_CHEST_GOLD_MIN + progress * span);
            const maxRoll = Math.min(EVO_CONSTANTS.BOSS_CHEST_GOLD_MAX, minRoll + spread);
            const goldReward = RandomInt(minRoll, maxRoll);

            consumeSingleItemUse(caster, this);
            if (purchaser && isValidUnit(purchaser)) {
                purchaser.ModifyGold(goldReward, true, ModifyGoldReason.BOUNTY_RUNE);
            } else if (PlayerResource.IsValidPlayerID(playerId)) {
                PlayerResource.ModifyGold(playerId, goldReward, true, ModifyGoldReason.BOUNTY_RUNE);
            }
            caster.EmitSound("General.CoinsBig");
            SendOverheadEventMessage(undefined, OverheadAlert.GOLD, caster, goldReward, undefined);
            return;
        }

        const reward = rollChestReward();
        consumeSingleItemUse(caster, this);

        caster.EmitSound(reward.isElite ? "DOTA_Item.Refresher.Activate" : "General.RunePickUp");
        GameRules.SendCustomMessage(`[Evo] Boss Reward Chest opened: received ${reward.displayName}!`, 0, 0);

        GameRules.GetGameModeEntity().SetContextThink(
            DoUniqueString("EvoBossChestGrant"),
            () => {
                if (isValidUnit(caster) && caster.HasInventory()) {
                    grantChestReward(caster, reward.itemName, ownerPlayer, purchaser, caster.GetAbsOrigin());
                } else {
                    const created = CreateItem(reward.itemName, ownerPlayer, purchaser);
                    if (created && !created.IsNull() && IsValidEntity(created)) {
                        created.SetPurchaseTime(0);
                        CreateItemOnPositionSync(origin, created);
                    }
                }
                return undefined;
            },
            0.03
        );
    }
}
