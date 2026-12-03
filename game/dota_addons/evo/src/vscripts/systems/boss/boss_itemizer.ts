import { EVO_PLAYABLE_TEAMS } from "../../data/game_constants";
import { GEM_CONFIG_BY_NAME, applyFortificationToTarget, isFortifiableCandidate } from "../../items/boss/evo_boss_relics";
import { ActiveBossRuntime } from "./boss_types";

export type LobbyThreatProfile = "TANKS" | "MAGES" | "CARRIES" | "BALANCED";

interface BossUpgradeOption {
    readonly itemName: string;
    readonly replaces?: string;
    readonly goldCost: number;
    readonly isT5?: boolean;
}

export const BOSS_T5_ITEMS: ReadonlySet<string> = new Set([
    "item_evo_grand_cross",
    "item_evo_reflect_shield",
    "item_evo_aegis_cloak",
    "item_evo_thors_hammer",
    "item_evo_scarlet_edge",
    "item_evo_ironclad_blink",
    "item_evo_phantom_blink",
    "item_evo_aether_blink",
    "item_evo_tetragrammaton",
    "item_evo_bloodsucker",
    "item_evo_battle_wrath",
    "item_evo_durandal",
    "item_evo_archmages_staff",
    "item_evo_solomons_grimoire",
    "item_abyssal_blade",
    "item_satanic",
    "item_heart",
    "item_skadi",
    "item_assault",
    "item_shivas_guard",
    "item_greater_crit",
    "item_hurricane_pike",
    "item_octarine_core",
]);

const BOSS_GEM_POOL: readonly string[] = [
    "item_evo_gem_amber",
    "item_evo_gem_dark",
    "item_evo_gem_emerald",
    "item_evo_gem_solar",
];

const TANK_ITEMS: ReadonlySet<string> = new Set([
    "item_heart",
    "item_assault",
    "item_shivas_guard",
    "item_evo_reflect_shield",
    "item_evo_aegis_cloak",
    "item_evo_armor_plate",
    "item_evo_advanced_armor_plate",
    "item_vanguard",
    "item_crimson_guard",
]);

const MAGE_ITEMS: ReadonlySet<string> = new Set([
    "item_dagon",
    "item_dagon_5",
    "item_evo_durandal",
    "item_evo_archmages_staff",
    "item_evo_solomons_grimoire",
    "item_evo_bazerald",
    "item_evo_tome_of_gaben_newell",
    "item_sheepstick",
    "item_kaya",
    "item_octarine_core",
    "item_ethereal_blade",
]);

const CARRY_ITEMS: ReadonlySet<string> = new Set([
    "item_greater_crit",
    "item_butterfly",
    "item_monkey_king_bar",
    "item_evo_bloodsucker",
    "item_evo_bladedancer",
    "item_desolator",
    "item_satanic",
    "item_mjollnir",
    "item_bloodthorn",
]);

export function analyzeEnemyThreatProfile(): LobbyThreatProfile {
    let tankScore = 0;
    let mageScore = 0;
    let carryScore = 0;

    for (let i = 0; i < DOTA_MAX_TEAM_PLAYERS; i++) {
        const pid = i as PlayerID;
        if (!PlayerResource.IsValidPlayerID(pid)) continue;
        if (!EVO_PLAYABLE_TEAMS.includes(PlayerResource.GetTeam(pid))) continue;
        const hero = PlayerResource.GetSelectedHeroEntity(pid);
        if (!hero || hero.IsNull() || !IsValidEntity(hero)) continue;

        const primary = hero.GetPrimaryAttribute();
        if (primary === Attributes.STRENGTH) tankScore += 1;
        else if (primary === Attributes.INTELLECT) mageScore += 1;
        else if (primary === Attributes.AGILITY) carryScore += 1;

        if (hero.GetMaxHealth() >= 2400 || hero.GetPhysicalArmorValue(false) >= 18) {
            tankScore += 1.5;
        }

        for (let slot = 0; slot <= 5; slot++) {
            const item = hero.GetItemInSlot(slot);
            if (!item || item.IsNull()) continue;
            const name = item.GetAbilityName();
            if (TANK_ITEMS.has(name)) tankScore += 1.5;
            if (MAGE_ITEMS.has(name)) mageScore += 1.5;
            if (CARRY_ITEMS.has(name)) carryScore += 1.5;
        }
    }

    const total = tankScore + mageScore + carryScore;
    if (total < 2) return "BALANCED";
    if (mageScore >= tankScore && mageScore >= carryScore && mageScore >= 2.5) return "MAGES";
    if (tankScore >= mageScore && tankScore >= carryScore && tankScore >= 2.5) return "TANKS";
    if (carryScore >= tankScore && carryScore >= mageScore && carryScore >= 2.5) return "CARRIES";
    return "BALANCED";
}

function hasItemOrUpgrade(unit: CDOTA_BaseNPC, names: readonly string[]): boolean {
    for (const n of names) {
        if (unit.FindItemInInventory(n) !== undefined) return true;
    }
    return false;
}

function countMainInventoryItems(unit: CDOTA_BaseNPC): number {
    let count = 0;
    for (let slot = 0; slot <= 5; slot++) {
        const item = unit.GetItemInSlot(slot);
        if (item && !item.IsNull()) count += 1;
    }
    return count;
}

function pickNextAdaptivePurchase(
    runtime: ActiveBossRuntime,
    unit: CDOTA_BaseNPC,
    profile: LobbyThreatProfile
): BossUpgradeOption | undefined {
    const plan: BossUpgradeOption[] = [];

    if (!hasItemOrUpgrade(unit, ["item_phase_boots"])) {
        plan.push({ itemName: "item_phase_boots", goldCost: 1500 });
    }

    if (runtime.playstyle === "GANKER") {
        if (!hasItemOrUpgrade(unit, ["item_blink", "item_evo_ironclad_blink"])) {
            plan.push({ itemName: "item_blink", goldCost: 2250 });
        } else if (unit.FindItemInInventory("item_blink") !== undefined) {
            plan.push({ itemName: "item_evo_ironclad_blink", replaces: "item_blink", goldCost: 3000, isT5: true });
        }
    } else if (!hasItemOrUpgrade(unit, ["item_echo_sabre", "item_evo_echo_axe"])) {
        plan.push({ itemName: "item_echo_sabre", goldCost: 2500 });
    } else if (unit.FindItemInInventory("item_echo_sabre") !== undefined) {
        plan.push({ itemName: "item_evo_echo_axe", replaces: "item_echo_sabre", goldCost: 2200 });
    }

    if (profile === "MAGES") {
        if (!hasItemOrUpgrade(unit, ["item_black_king_bar", "item_evo_grand_cross"])) {
            plan.push({ itemName: "item_black_king_bar", goldCost: 4050 });
        } else if (unit.FindItemInInventory("item_black_king_bar") !== undefined) {
            plan.push({ itemName: "item_evo_grand_cross", replaces: "item_black_king_bar", goldCost: 2800, isT5: true });
        }
        if (!hasItemOrUpgrade(unit, ["item_evo_aegis_cloak"])) {
            plan.push({ itemName: "item_evo_aegis_cloak", goldCost: 4600, isT5: true });
        }
    } else if (profile === "TANKS") {
        if (!hasItemOrUpgrade(unit, ["item_evo_shieldbreaker", "item_evo_thors_hammer"])) {
            plan.push({ itemName: "item_evo_shieldbreaker", goldCost: 3200 });
        } else if (unit.FindItemInInventory("item_evo_shieldbreaker") !== undefined) {
            plan.push({ itemName: "item_evo_thors_hammer", replaces: "item_evo_shieldbreaker", goldCost: 3200, isT5: true });
        }
        if (!hasItemOrUpgrade(unit, ["item_evo_scarlet_edge"])) {
            plan.push({ itemName: "item_evo_scarlet_edge", goldCost: 5400, isT5: true });
        }
    } else if (profile === "CARRIES") {
        if (!hasItemOrUpgrade(unit, ["item_blade_mail", "item_evo_reflect_shield"])) {
            plan.push({ itemName: "item_blade_mail", goldCost: 2100 });
        } else if (unit.FindItemInInventory("item_blade_mail") !== undefined) {
            plan.push({ itemName: "item_evo_reflect_shield", replaces: "item_blade_mail", goldCost: 4200, isT5: true });
        }
        if (!hasItemOrUpgrade(unit, ["item_abyssal_blade"])) {
            plan.push({ itemName: "item_abyssal_blade", goldCost: 6250, isT5: true });
        }
    } else {
        if (!hasItemOrUpgrade(unit, ["item_evo_tetragrammaton"])) {
            plan.push({ itemName: "item_evo_tetragrammaton", goldCost: 5600, isT5: true });
        }
    }

    if (!hasItemOrUpgrade(unit, ["item_black_king_bar", "item_evo_grand_cross"])) {
        plan.push({ itemName: "item_black_king_bar", goldCost: 4050 });
    } else if (unit.FindItemInInventory("item_black_king_bar") !== undefined) {
        plan.push({ itemName: "item_evo_grand_cross", replaces: "item_black_king_bar", goldCost: 2800, isT5: true });
    }

    if (!hasItemOrUpgrade(unit, ["item_satanic", "item_evo_bloodsucker"])) {
        plan.push({ itemName: "item_evo_bloodsucker", goldCost: 5200, isT5: true });
    }
    if (!hasItemOrUpgrade(unit, ["item_evo_thors_hammer"])) {
        plan.push({ itemName: "item_evo_thors_hammer", goldCost: 6200, isT5: true });
    }
    if (!hasItemOrUpgrade(unit, ["item_heart"])) {
        plan.push({ itemName: "item_heart", goldCost: 5200, isT5: true });
    }
    if (!hasItemOrUpgrade(unit, ["item_abyssal_blade"])) {
        plan.push({ itemName: "item_abyssal_blade", goldCost: 6250, isT5: true });
    }

    return resolveAdaptivePlan(runtime, unit, plan);
}

function resolveAdaptivePlan(
    runtime: ActiveBossRuntime,
    unit: CDOTA_BaseNPC,
    plan: readonly BossUpgradeOption[]
): BossUpgradeOption | undefined {
    const usedSlots = countMainInventoryItems(unit);
    for (const opt of plan) {
        if (opt.replaces !== undefined) return opt;
        if (usedSlots < 6) return opt;
    }

    if (usedSlots >= 6) {
        for (const opt of plan) {
            if (!opt.isT5) continue;
            for (let slot = 0; slot <= 5; slot++) {
                const existing = unit.GetItemInSlot(slot);
                if (!existing || existing.IsNull()) continue;
                const name = existing.GetAbilityName();
                if (
                    name === "item_phase_boots" ||
                    name === "item_power_treads" ||
                    runtime.lockedT5Items.has(name) ||
                    BOSS_T5_ITEMS.has(name)
                ) {
                    continue;
                }
                return { ...opt, replaces: name };
            }
        }
    }

    return undefined;
}

function pickNevermoreAdaptivePurchase(
    runtime: ActiveBossRuntime,
    unit: CDOTA_BaseNPC,
    profile: LobbyThreatProfile
): BossUpgradeOption | undefined {
    const plan: BossUpgradeOption[] = [];
    const preferMagic = runtime.playstyle === "GANKER" || profile === "CARRIES";

    if (!hasItemOrUpgrade(unit, ["item_power_treads"])) {
        plan.push({ itemName: "item_power_treads", goldCost: 1400 });
    }

    if (preferMagic) {
        if (!hasItemOrUpgrade(unit, ["item_blink", "item_evo_aether_blink", "item_evo_phantom_blink"])) {
            plan.push({ itemName: "item_blink", goldCost: 2250 });
        } else if (unit.FindItemInInventory("item_blink") !== undefined) {
            plan.push({ itemName: "item_evo_aether_blink", replaces: "item_blink", goldCost: 3000, isT5: true });
        }
        if (!hasItemOrUpgrade(unit, ["item_cyclone"])) {
            plan.push({ itemName: "item_cyclone", goldCost: 2725 });
        }
        if (!hasItemOrUpgrade(unit, ["item_shivas_guard"])) {
            plan.push({ itemName: "item_shivas_guard", goldCost: 5175, isT5: true });
        }
        if (!hasItemOrUpgrade(unit, ["item_evo_archmages_staff"])) {
            plan.push({ itemName: "item_evo_archmages_staff", goldCost: 5400, isT5: true });
        }
    } else {
        if (!hasItemOrUpgrade(unit, ["item_dragon_lance", "item_hurricane_pike"])) {
            plan.push({ itemName: "item_dragon_lance", goldCost: 1900 });
        } else if (unit.FindItemInInventory("item_dragon_lance") !== undefined) {
            plan.push({ itemName: "item_hurricane_pike", replaces: "item_dragon_lance", goldCost: 2550, isT5: true });
        }
        if (profile === "TANKS") {
            if (!hasItemOrUpgrade(unit, ["item_evo_shieldbreaker", "item_evo_thors_hammer"])) {
                plan.push({ itemName: "item_evo_shieldbreaker", goldCost: 3200 });
            } else if (unit.FindItemInInventory("item_evo_shieldbreaker") !== undefined) {
                plan.push({ itemName: "item_evo_thors_hammer", replaces: "item_evo_shieldbreaker", goldCost: 3200, isT5: true });
            }
        } else if (profile === "MAGES" && !hasItemOrUpgrade(unit, ["item_evo_aegis_cloak"])) {
            plan.push({ itemName: "item_evo_aegis_cloak", goldCost: 4600, isT5: true });
        }
    }

    if (!hasItemOrUpgrade(unit, ["item_black_king_bar", "item_evo_grand_cross"])) {
        plan.push({ itemName: "item_black_king_bar", goldCost: 4050 });
    } else if (unit.FindItemInInventory("item_black_king_bar") !== undefined) {
        plan.push({ itemName: "item_evo_grand_cross", replaces: "item_black_king_bar", goldCost: 2800, isT5: true });
    }

    if (!hasItemOrUpgrade(unit, ["item_satanic", "item_evo_bloodsucker"])) {
        plan.push({ itemName: "item_evo_bloodsucker", goldCost: 5200, isT5: true });
    }
    if (!hasItemOrUpgrade(unit, ["item_skadi"])) {
        plan.push({ itemName: "item_skadi", goldCost: 5300, isT5: true });
    }
    if (!hasItemOrUpgrade(unit, ["item_greater_crit"])) {
        plan.push({ itemName: "item_greater_crit", goldCost: 5100, isT5: true });
    }

    return resolveAdaptivePlan(runtime, unit, plan);
}

export function tickBossAdaptiveItemizer(runtime: ActiveBossRuntime, unit: CDOTA_BaseNPC, now: number): void {
    const profile = analyzeEnemyThreatProfile();
    const nextOpt =
        runtime.definition.id === "evo_boss_nevermore"
            ? pickNevermoreAdaptivePurchase(runtime, unit, profile)
            : pickNextAdaptivePurchase(runtime, unit, profile);

    if (nextOpt && runtime.gold >= nextOpt.goldCost) {
        if (nextOpt.replaces !== undefined) {
            const oldItem = unit.FindItemInInventory(nextOpt.replaces);
            if (oldItem && !oldItem.IsNull()) {
                UTIL_Remove(oldItem);
            }
        }
        runtime.gold -= nextOpt.goldCost;
        runtime.spentGold += nextOpt.goldCost;
        runtime.nextItemIndex += 1;
        unit.AddItemByName(nextOpt.itemName);
        if (!runtime.purchasedItems.includes(nextOpt.itemName)) {
            runtime.purchasedItems.push(nextOpt.itemName);
        }
        if (nextOpt.replaces !== undefined) {
            const idx = runtime.purchasedItems.indexOf(nextOpt.replaces);
            if (idx !== -1) runtime.purchasedItems.splice(idx, 1);
        }
        if (IsInToolsMode()) {
            GameRules.SendCustomMessage(
                `[Evo] ${runtime.definition.id} (${profile}) bought ${nextOpt.itemName}`,
                0,
                0
            );
        }
    }

    tryLockAndFortifyT5Slot(runtime, unit, now);
}

function tryLockAndFortifyT5Slot(runtime: ActiveBossRuntime, unit: CDOTA_BaseNPC, now: number): void {
    if (now < 300 || now - runtime.lastT5LockTime < 300) return;

    let candidate: CDOTA_Item | undefined;
    for (let slot = 0; slot <= 5; slot++) {
        const item = unit.GetItemInSlot(slot);
        if (!item || item.IsNull() || !IsValidEntity(item)) continue;
        const name = item.GetAbilityName();
        if (!BOSS_T5_ITEMS.has(name)) continue;
        if (runtime.lockedT5Items.has(name) || !isFortifiableCandidate(item)) continue;
        candidate = item;
        break;
    }

    if (!candidate) return;

    runtime.lastT5LockTime = now;
    const itemName = candidate.GetAbilityName();
    runtime.lockedT5Items.add(itemName);

    const gemName = BOSS_GEM_POOL[RandomInt(0, BOSS_GEM_POOL.length - 1)];
    const config = GEM_CONFIG_BY_NAME[gemName];
    if (!config) return;

    const tempGem = CreateItem(gemName, undefined, undefined);
    if (tempGem && !tempGem.IsNull()) {
        applyFortificationToTarget(unit, tempGem, candidate, config);
        UTIL_Remove(tempGem);
    }
}

export function ensureBossTpScroll(runtime: ActiveBossRuntime, unit: CDOTA_BaseNPC): CDOTA_Item | undefined {
    const tpSlotItem = unit.GetItemInSlot(15);
    if (tpSlotItem && !tpSlotItem.IsNull() && tpSlotItem.GetAbilityName() === "item_tpscroll") {
        return tpSlotItem;
    }
    const existing = unit.FindItemInInventory("item_tpscroll");
    if (existing && !existing.IsNull()) {
        return existing;
    }
    if (runtime.gold < 100) return undefined;
    runtime.gold -= 100;
    return unit.AddItemByName("item_tpscroll");
}
