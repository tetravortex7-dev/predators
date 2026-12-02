export interface BarrierHandle {
    kind: "magic" | "universal" | "physical";
    getRemaining: () => number;
    consume: (amount: number) => number;
    destroy: () => void;
}

const barrierRegistry: Map<EntityIndex, Map<string, BarrierHandle>> = new Map();
const midasXpBypassPlayers: Set<PlayerID> = new Set();
const midasXpBypassUntil: Map<PlayerID, number> = new Map();

export interface FortifiedItemRecord {
    gemItemName: string;
    gemDisplayName: string;
    bonuses: Record<string, number>;
}

const STAT_POTION_MODIFIERS: readonly string[] = [
    "modifier_evo_agility_potion",
    "modifier_evo_strength_potion",
    "modifier_evo_intelligence_potion",
];

export function isValidUnit(unit: CBaseEntity | undefined): unit is CDOTA_BaseNPC {
    if (unit === undefined || unit.IsNull()) return false;
    if (!IsServer()) return true;
    return IsValidEntity(unit) && unit.IsBaseNPC();
}

export function isHeroOrBoss(unit: CDOTA_BaseNPC): boolean {
    return unit.IsRealHero() || unit.IsBossCreature() || unit.GetUnitName().includes("evo_boss");
}

export function isWardOrBioTurret(unit: CDOTA_BaseNPC): boolean {
    return unit.IsWard() || unit.GetUnitName().includes("ward") || unit.GetUnitName().includes("turret");
}

export function getItemPotencyMultiplier(unit: CDOTA_BaseNPC): number {
    if (!unit.IsIllusion() && unit.IsRangedAttacker()) {
        if (unit.HasItemInInventory("item_evo_polar_spear")) {
            return 1.20;
        }
        if (unit.HasItemInInventory("item_evo_boomerang_of_luck")) {
            return 1.15;
        }
    }
    return 1.0;
}

export function getBestItemCdr(unit: CDOTA_BaseNPC): number {
    if (unit.HasItemInInventory("item_evo_tome_of_gaben_newell") || unit.HasItemInInventory("item_octarine_core")) {
        return 25;
    }
    if (unit.HasItemInInventory("item_evo_half_octarine_amulet")) {
        return 12;
    }
    return 0;
}

export function isHighestCdrItem(unit: CDOTA_BaseNPC, myItemName: string): boolean {
    const best = getBestItemCdr(unit);
    if (myItemName === "item_evo_tome_of_gaben_newell") {
        return best === 25 && !unit.HasItemInInventory("item_octarine_core");
    }
    if (myItemName === "item_evo_half_octarine_amulet") {
        return best === 12;
    }
    return false;
}

export function getPrimaryAttrExtraBonus(
    hero: CDOTA_BaseNPC_Hero,
    pct: number,
    universalPct: number
): { str: number; agi: number; int: number } {
    if (!isValidUnit(hero) || !hero.IsHero()) {
        return { str: 0, agi: 0, int: 0 };
    }
    const primary = hero.GetPrimaryAttribute();
    const scale = pct / 100;
    if (primary === Attributes.STRENGTH) {
        return { str: Math.floor(hero.GetStrength() * scale), agi: 0, int: 0 };
    }
    if (primary === Attributes.AGILITY) {
        return { str: 0, agi: Math.floor(hero.GetAgility() * scale), int: 0 };
    }
    if (primary === Attributes.INTELLECT) {
        return { str: 0, agi: 0, int: Math.floor(hero.GetIntellect(false) * scale) };
    }
    if (primary === Attributes.ALL) {
        const uScale = universalPct / 100;
        return {
            str: Math.floor(hero.GetStrength() * uScale),
            agi: Math.floor(hero.GetAgility() * uScale),
            int: Math.floor(hero.GetIntellect(false) * uScale),
        };
    }
    return { str: 0, agi: 0, int: 0 };
}

function matchesBarrierFilter(
    kind: BarrierHandle["kind"],
    kindFilter: "magic_or_universal" | "any"
): boolean {
    if (kindFilter === "magic_or_universal") {
        return kind === "magic" || kind === "universal";
    }
    return true;
}

export function registerBarrier(unit: CDOTA_BaseNPC, key: string, handle: BarrierHandle): void {
    if (!isValidUnit(unit)) return;
    const idx = unit.entindex();
    let unitMap = barrierRegistry.get(idx);
    if (!unitMap) {
        unitMap = new Map();
        barrierRegistry.set(idx, unitMap);
    }
    unitMap.set(key, handle);
}

export function unregisterBarrier(unit: CDOTA_BaseNPC, key: string): void {
    if (!unit || unit.IsNull()) return;
    const idx = unit.entindex();
    const unitMap = barrierRegistry.get(idx);
    if (!unitMap) return;
    unitMap.delete(key);
    if (unitMap.size === 0) {
        barrierRegistry.delete(idx);
    }
}

export function getTotalBarrier(
    unit: CDOTA_BaseNPC,
    kindFilter: "magic_or_universal" | "any" = "any"
): number {
    if (!isValidUnit(unit)) return 0;
    const unitMap = barrierRegistry.get(unit.entindex());
    if (!unitMap) return 0;
    let total = 0;
    for (const handle of unitMap.values()) {
        if (!matchesBarrierFilter(handle.kind, kindFilter)) continue;
        const rem = Math.max(0, handle.getRemaining());
        total += rem;
    }
    return total;
}

export function applyBonusBarrierDamage(
    unit: CDOTA_BaseNPC,
    extraDamage: number,
    kindFilter: "magic_or_universal" | "any" = "any"
): number {
    if (!isValidUnit(unit) || extraDamage <= 0) return 0;
    const unitMap = barrierRegistry.get(unit.entindex());
    if (!unitMap) return 0;

    let remainingToDrain = extraDamage;
    let totalDrained = 0;
    const entries = [...unitMap.entries()];

    for (const [, handle] of entries) {
        if (remainingToDrain <= 0) break;
        if (!matchesBarrierFilter(handle.kind, kindFilter)) continue;
        const available = Math.max(0, handle.getRemaining());
        if (available <= 0) continue;
        const toConsume = Math.min(available, remainingToDrain);
        const consumed = Math.max(0, handle.consume(toConsume));
        totalDrained += consumed;
        remainingToDrain -= consumed;
        if (handle.getRemaining() <= 0) {
            handle.destroy();
        }
    }

    return totalDrained;
}

export function destroyTargetBarriers(unit: CDOTA_BaseNPC, maxAmount: number): number {
    if (!isValidUnit(unit) || maxAmount <= 0) return 0;
    return applyBonusBarrierDamage(unit, maxAmount, "any");
}

export function markMidasXpBypass(playerId: PlayerID, active: boolean): void {
    if (active) {
        midasXpBypassPlayers.add(playerId);
    } else {
        midasXpBypassPlayers.delete(playerId);
    }
}

export function markMidasXpBypassUntil(playerId: PlayerID, durationSeconds: number): void {
    const now = GameRules.GetDOTATime(false, true);
    const prev = midasXpBypassUntil.get(playerId) ?? 0;
    const next = now + Math.max(0, durationSeconds);
    if (next > prev) {
        midasXpBypassUntil.set(playerId, next);
    }
}

export function isMidasXpBypassActive(playerId: PlayerID): boolean {
    if (midasXpBypassPlayers.has(playerId)) return true;
    const until = midasXpBypassUntil.get(playerId);
    if (until === undefined) return false;
    if (GameRules.GetDOTATime(false, true) <= until) return true;
    midasXpBypassUntil.delete(playerId);
    return false;
}

export class EvoItemStateStore {
    private static readonly catFigureCharges: Map<PlayerID, number> = new Map();
    private static readonly bountyKatanaBonusDamage: Map<PlayerID, number> = new Map();
    private static readonly savedMidasCharges: Map<PlayerID, number> = new Map();
    private static readonly savedChampionCharges: Map<PlayerID, number> = new Map();
    private static readonly fortifiedItems: Map<EntityIndex, FortifiedItemRecord> = new Map();
    private static readonly heroKillstreaks: Map<PlayerID, number> = new Map();

    public static getCatFigureRemainingCharges(playerId: PlayerID): number {
        if (!PlayerResource.IsValidPlayerID(playerId)) return 0;
        return this.catFigureCharges.get(playerId) ?? 4;
    }

    public static consumeCatFigureCharge(playerId: PlayerID): boolean {
        if (!PlayerResource.IsValidPlayerID(playerId)) return false;
        const current = this.getCatFigureRemainingCharges(playerId);
        if (current <= 0) return false;
        this.catFigureCharges.set(playerId, current - 1);
        return true;
    }

    public static getBountyKatanaBonusDamage(playerId: PlayerID): number {
        if (!PlayerResource.IsValidPlayerID(playerId)) return 0;
        return this.bountyKatanaBonusDamage.get(playerId) ?? 0;
    }

    public static addBountyKatanaBonusDamage(playerId: PlayerID, add: number): number {
        if (!PlayerResource.IsValidPlayerID(playerId)) return 0;
        const prev = this.getBountyKatanaBonusDamage(playerId);
        const next = Math.min(30, Math.max(0, prev + add));
        this.bountyKatanaBonusDamage.set(playerId, next);
        return next;
    }

    public static setSavedMidasCharges(playerId: PlayerID, charges: number): void {
        if (!PlayerResource.IsValidPlayerID(playerId)) return;
        this.savedMidasCharges.set(playerId, Math.max(0, charges));
    }

    public static consumeSavedMidasCharges(playerId: PlayerID): number | undefined {
        if (!PlayerResource.IsValidPlayerID(playerId)) return undefined;
        const saved = this.savedMidasCharges.get(playerId);
        if (saved === undefined) return undefined;
        this.savedMidasCharges.delete(playerId);
        return saved;
    }

    public static setSavedChampionCharges(playerId: PlayerID, charges: number): void {
        if (!PlayerResource.IsValidPlayerID(playerId)) return;
        this.savedChampionCharges.set(playerId, Math.max(0, charges));
    }

    public static getSavedChampionCharges(playerId: PlayerID): number {
        if (!PlayerResource.IsValidPlayerID(playerId)) return 0;
        return this.savedChampionCharges.get(playerId) ?? 0;
    }

    public static fortifyItem(
        item: CDOTA_Item,
        bonusData: Record<string, number>,
        gemItemName: string = "item_evo_boss_gem",
        gemDisplayName: string = gemItemName
    ): void {
        if (!item || item.IsNull() || !IsValidEntity(item)) return;
        this.fortifiedItems.set(item.entindex(), {
            gemItemName,
            gemDisplayName,
            bonuses: { ...bonusData },
        });
        const parent = item.GetParent() as CBaseEntity | undefined;
        if (isValidUnit(parent)) {
            parent.AddNewModifier(parent, undefined, "modifier_evo_fortified_bonus", {});
        }
    }

    public static isItemFortified(item: CDOTA_Item): boolean {
        if (!item || item.IsNull() || !IsValidEntity(item)) return false;
        return this.fortifiedItems.has(item.entindex());
    }

    public static getFortifiedRecord(item: CDOTA_Item): FortifiedItemRecord | undefined {
        if (!item || item.IsNull() || !IsValidEntity(item)) return undefined;
        return this.fortifiedItems.get(item.entindex());
    }

    public static getFortifiedRecordByIndex(itemIndex: EntityIndex): FortifiedItemRecord | undefined {
        return this.fortifiedItems.get(itemIndex);
    }

    public static transferFortification(fromIndex: EntityIndex, toItem: CDOTA_Item): boolean {
        if (!toItem || toItem.IsNull() || !IsValidEntity(toItem)) return false;
        const record = this.fortifiedItems.get(fromIndex);
        if (!record) return false;
        this.fortifiedItems.delete(fromIndex);
        this.fortifiedItems.set(toItem.entindex(), {
            gemItemName: record.gemItemName,
            gemDisplayName: record.gemDisplayName,
            bonuses: { ...record.bonuses },
        });
        const parent = toItem.GetParent() as CBaseEntity | undefined;
        if (isValidUnit(parent)) {
            parent.AddNewModifier(parent, undefined, "modifier_evo_fortified_bonus", {});
        }
        return true;
    }

    public static clearFortification(itemIndex: EntityIndex): void {
        this.fortifiedItems.delete(itemIndex);
    }

    public static getFortifiedEntries(): Array<{ itemIndex: EntityIndex; record: FortifiedItemRecord }> {
        const result: Array<{ itemIndex: EntityIndex; record: FortifiedItemRecord }> = [];
        for (const [itemIndex, record] of this.fortifiedItems.entries()) {
            result.push({ itemIndex, record });
        }
        return result;
    }

    public static getFortifiedBonuses(unit: CDOTA_BaseNPC): Record<string, number> {
        const totals: Record<string, number> = {};
        if (!isValidUnit(unit)) return totals;
        for (let slot = 0; slot <= 5; slot++) {
            const item = unit.GetItemInSlot(slot);
            if (!item || item.IsNull() || !IsValidEntity(item)) continue;
            const record = this.fortifiedItems.get(item.entindex());
            if (!record) continue;
            for (const [key, value] of Object.entries(record.bonuses)) {
                if (typeof value === "number" && value !== 0) {
                    totals[key] = (totals[key] ?? 0) + value;
                }
            }
        }
        return totals;
    }

    public static recordHeroKill(killerPid: PlayerID | undefined, victimPid: PlayerID | undefined): void {
        const hasValidVictim = victimPid !== undefined && PlayerResource.IsValidPlayerID(victimPid);
        if (hasValidVictim && victimPid !== undefined) {
            this.heroKillstreaks.set(victimPid, 0);
        }
        if (
            killerPid !== undefined &&
            PlayerResource.IsValidPlayerID(killerPid) &&
            killerPid !== victimPid &&
            (!hasValidVictim ||
                victimPid === undefined ||
                PlayerResource.GetTeam(killerPid) !== PlayerResource.GetTeam(victimPid))
        ) {
            this.heroKillstreaks.set(killerPid, (this.heroKillstreaks.get(killerPid) ?? 0) + 1);
        }
    }

    public static getHeroKillstreak(playerId: PlayerID): number {
        if (!PlayerResource.IsValidPlayerID(playerId)) return 0;
        return this.heroKillstreaks.get(playerId) ?? 0;
    }

    public static syncStatPotion(hero: CDOTA_BaseNPC, keepModifierName: string): void {
        if (!isValidUnit(hero)) return;
        for (const modName of STAT_POTION_MODIFIERS) {
            if (modName !== keepModifierName) {
                hero.RemoveModifierByName(modName);
            }
        }
    }
}
