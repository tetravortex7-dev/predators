import {
    BaseItem,
    BaseModifier,
    dotaModifierFunction,
    registerItem,
    registerModifier,
} from "../../lib/dota_ts_adapter";
import { EvoItemStateStore, getPrimaryAttrExtraBonus, isValidUnit } from "../item_helpers";

const SCRIPT_PATH = "items/t5/evo_t5_signature_def_b";

for (const modName of [
    "modifier_evo_codex_of_evolution_passive",
    "modifier_evo_tetragrammaton_passive",
    "modifier_evo_tetragrammaton_crown",
]) {
    LinkLuaModifier(modName, SCRIPT_PATH, LuaModifierMotionType.NONE);
}

function readSpecial(ab: CDOTABaseAbility | undefined, key: string, fallback: number): number {
    if (!ab || ab.IsNull()) return fallback;
    const val = ab.GetSpecialValueFor(key);
    return val !== 0 ? val : fallback;
}

function isPrimaryItemCopy(unit: CDOTA_BaseNPC, item: CDOTABaseAbility | undefined): boolean {
    if (!item || item.IsNull() || !IsValidEntity(item)) return false;
    const itemName = item.GetAbilityName();
    for (let slot = 0; slot <= 5; slot++) {
        const slotItem = unit.GetItemInSlot(slot);
        if (slotItem && !slotItem.IsNull() && IsValidEntity(slotItem) && slotItem.GetAbilityName() === itemName) {
            return slotItem === item;
        }
    }
    return false;
}

@registerItem("item_evo_codex_of_evolution")
export class item_evo_codex_of_evolution extends BaseItem {
    public GetIntrinsicModifierName(): string { return "modifier_evo_codex_of_evolution_passive"; }
}

@registerModifier("modifier_evo_codex_of_evolution_passive")
export class modifier_evo_codex_of_evolution_passive extends BaseModifier {
    private bonusAll!: number;
    private bonusHealth!: number;
    private bonusMana!: number;
    private bonusManaRegen!: number;
    private manaPerKill!: number;
    private manaPerHeroKill!: number;
    private levelsPerStat!: number;
    private maxLevelStats!: number;

    public IsHidden(): boolean { return this.GetStackCount() <= 0; }
    public IsDebuff(): boolean { return false; }
    public IsPurgable(): boolean { return false; }
    public RemoveOnDeath(): boolean { return false; }
    public GetAttributes(): ModifierAttribute { return ModifierAttribute.MULTIPLE; }
    public GetTexture(): string { return "item_spellbook"; }

    public OnCreated(): void {
        this.initValues();
        if (!IsServer()) return;
        this.syncLevelBonus();
        this.StartIntervalThink(0.25);
    }

    public OnRefresh(): void {
        this.initValues();
        if (IsServer()) this.syncLevelBonus();
    }

    private initValues(): void {
        const ab = this.GetAbility();
        this.bonusAll = readSpecial(ab, "bonus_all_stats", 12);
        this.bonusHealth = readSpecial(ab, "bonus_health", 250);
        this.bonusMana = readSpecial(ab, "bonus_mana", 250);
        this.bonusManaRegen = readSpecial(ab, "bonus_mana_regen", 5);
        this.manaPerKill = readSpecial(ab, "mana_per_kill", 6);
        this.manaPerHeroKill = readSpecial(ab, "mana_per_hero_kill", 150);
        this.levelsPerStat = readSpecial(ab, "levels_per_stat", 2);
        this.maxLevelStats = readSpecial(ab, "max_level_stats", 17);
    }

    private syncLevelBonus(): void {
        const parent = this.GetParent();
        if (!isValidUnit(parent)) return;
        const step = Math.max(1, this.levelsPerStat ?? 2);
        const cap = this.maxLevelStats ?? 17;
        const next = !parent.IsIllusion() && isPrimaryItemCopy(parent, this.GetAbility())
            ? Math.min(cap, Math.floor(parent.GetLevel() / step))
            : 0;
        if (this.GetStackCount() !== next) {
            this.SetStackCount(next);
            if (parent.IsHero()) parent.CalculateStatBonus(true);
        }
    }

    public OnIntervalThink(): void { if (IsServer()) this.syncLevelBonus(); }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_HEALTH_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_MANA_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_MANA_REGEN_CONSTANT"),
            dotaModifierFunction("MODIFIER_PROPERTY_TOOLTIP"),
            dotaModifierFunction("MODIFIER_EVENT_ON_DEATH"),
        ];
    }

    public GetModifierBonusStats_Strength(): number { return (this.bonusAll ?? 12) + this.GetStackCount(); }
    public GetModifierBonusStats_Agility(): number { return (this.bonusAll ?? 12) + this.GetStackCount(); }
    public GetModifierBonusStats_Intellect(): number { return (this.bonusAll ?? 12) + this.GetStackCount(); }
    public GetModifierHealthBonus(): number { return this.bonusHealth ?? 250; }
    public GetModifierManaBonus(): number { return this.bonusMana ?? 250; }
    public GetModifierConstantManaRegen(): number { return this.bonusManaRegen ?? 5; }
    public OnTooltip(): number { return this.GetStackCount(); }

    public OnDeath(params: ModifierInstanceEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!isValidUnit(parent) || parent.IsIllusion() || !isPrimaryItemCopy(parent, this.GetAbility())) return;
        if (params.attacker !== parent || !isValidUnit(params.unit) || params.unit === parent) return;
        if (params.unit.IsReincarnating()) return;
        if (params.unit.IsRealHero() && params.unit.GetTeamNumber() !== parent.GetTeamNumber()) {
            parent.GiveMana(this.manaPerHeroKill ?? 150);
        } else {
            parent.GiveMana(this.manaPerKill ?? 6);
        }
    }
}

@registerItem("item_evo_tetragrammaton")
export class item_evo_tetragrammaton extends BaseItem {
    public GetIntrinsicModifierName(): string { return "modifier_evo_tetragrammaton_passive"; }
}

@registerModifier("modifier_evo_tetragrammaton_passive")
export class modifier_evo_tetragrammaton_passive extends BaseModifier {
    private bonusAll!: number;
    private bonusHealth!: number;
    private bonusMana!: number;
    private bonusHpRegen!: number;
    private bonusManaRegen!: number;

    public IsHidden(): boolean { return true; }
    public IsPurgable(): boolean { return false; }
    public RemoveOnDeath(): boolean { return false; }
    public GetAttributes(): ModifierAttribute { return ModifierAttribute.MULTIPLE; }

    public OnCreated(): void {
        this.initValues();
        if (!IsServer()) return;
        this.ensureCrownModifier();
        this.StartIntervalThink(0.5);
    }

    public OnRefresh(): void {
        this.initValues();
        if (IsServer()) this.ensureCrownModifier();
    }

    private initValues(): void {
        const ab = this.GetAbility();
        this.bonusAll = readSpecial(ab, "bonus_all_stats", 35);
        this.bonusHealth = readSpecial(ab, "bonus_health", 200);
        this.bonusMana = readSpecial(ab, "bonus_mana", 200);
        this.bonusHpRegen = readSpecial(ab, "bonus_hp_regen", 2.5);
        this.bonusManaRegen = readSpecial(ab, "bonus_mana_regen", 2);
    }

    private ensureCrownModifier(): void {
        const parent = this.GetParent();
        const ab = this.GetAbility();
        if (!isValidUnit(parent) || !ab || ab.IsNull() || !isPrimaryItemCopy(parent, ab)) return;
        if (!parent.HasModifier("modifier_evo_tetragrammaton_crown")) {
            parent.AddNewModifier(parent, ab, "modifier_evo_tetragrammaton_crown", {});
        }
    }

    public OnIntervalThink(): void { if (IsServer()) this.ensureCrownModifier(); }

    public OnDestroy(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!isValidUnit(parent)) return;
        const remaining = parent.FindAllModifiersByName("modifier_evo_tetragrammaton_passive").filter((m) => m !== this);
        const crown = parent.FindModifierByName("modifier_evo_tetragrammaton_crown");
        if (remaining.length === 0) {
            if (crown && !crown.IsNull()) crown.Destroy();
        } else if (crown && !crown.IsNull() && crown.GetAbility() === this.GetAbility()) {
            crown.Destroy();
            const fallbackAb = remaining[0].GetAbility();
            if (fallbackAb && !fallbackAb.IsNull()) {
                parent.AddNewModifier(parent, fallbackAb, "modifier_evo_tetragrammaton_crown", {});
            }
        }
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_HEALTH_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_MANA_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT"),
            dotaModifierFunction("MODIFIER_PROPERTY_MANA_REGEN_CONSTANT"),
        ];
    }

    public GetModifierBonusStats_Strength(): number { return this.bonusAll ?? 35; }
    public GetModifierBonusStats_Agility(): number { return this.bonusAll ?? 35; }
    public GetModifierBonusStats_Intellect(): number { return this.bonusAll ?? 35; }
    public GetModifierHealthBonus(): number { return this.bonusHealth ?? 200; }
    public GetModifierManaBonus(): number { return this.bonusMana ?? 200; }
    public GetModifierConstantHealthRegen(): number { return this.bonusHpRegen ?? 2.5; }
    public GetModifierConstantManaRegen(): number { return this.bonusManaRegen ?? 2; }
}

@registerModifier("modifier_evo_tetragrammaton_crown")
export class modifier_evo_tetragrammaton_crown extends BaseModifier {
    private maxStacks!: number;
    private killStacks!: number;
    private assistStacks!: number;
    private statsPerStack!: number;
    private primaryPct!: number;
    private universalPct!: number;
    private assistRadius!: number;
    private assistWindow!: number;
    private recentDamaged!: Map<EntityIndex, number>;
    private syncPending!: boolean;
    private extraStr!: number;
    private extraAgi!: number;
    private extraInt!: number;
    private suppressExtra!: boolean;
    private lastBaseSig!: string;

    public IsHidden(): boolean { return false; }
    public IsDebuff(): boolean { return false; }
    public IsPurgable(): boolean { return false; }
    public RemoveOnDeath(): boolean { return false; }
    public GetTexture(): string { return "item_tetragrammaton"; }

    public OnCreated(): void {
        this.initValues();
        this.recentDamaged = new Map();
        this.syncPending = false;
        this.extraStr = 0;
        this.extraAgi = 0;
        this.extraInt = 0;
        this.suppressExtra = false;
        this.lastBaseSig = "";
        this.SetHasCustomTransmitterData(true);
        if (!IsServer()) return;
        this.syncFromStore(true);
        this.recalculatePrimaryBonus();
        this.StartIntervalThink(0.25);
    }

    public OnRefresh(): void {
        this.initValues();
        this.recentDamaged = this.recentDamaged ?? new Map();
        this.syncPending = this.syncPending ?? false;
        this.extraStr = this.extraStr ?? 0;
        this.extraAgi = this.extraAgi ?? 0;
        this.extraInt = this.extraInt ?? 0;
        this.suppressExtra = false;
        this.lastBaseSig = this.lastBaseSig ?? "";
        if (!IsServer()) return;
        this.syncFromStore(false);
        this.recalculatePrimaryBonus();
    }

    private initValues(): void {
        const ab = this.GetAbility();
        this.maxStacks = readSpecial(ab, "max_stacks", 12);
        this.killStacks = readSpecial(ab, "kill_stacks", 2);
        this.assistStacks = readSpecial(ab, "assist_stacks", 1);
        this.statsPerStack = readSpecial(ab, "stats_per_stack", 2);
        this.primaryPct = readSpecial(ab, "primary_attr_pct", 8);
        this.universalPct = readSpecial(ab, "universal_attr_pct", 6);
        this.assistRadius = readSpecial(ab, "assist_radius", 1300);
        this.assistWindow = readSpecial(ab, "assist_window", 15);
    }

    private syncFromStore(seedIfZero: boolean): void {
        const parent = this.GetParent();
        const ab = this.GetAbility() as CDOTA_Item | undefined;
        if (!isValidUnit(parent) || !ab || ab.IsNull()) return;
        const pid = parent.GetPlayerOwnerID();
        if (!PlayerResource.IsValidPlayerID(pid)) return;
        let saved = EvoItemStateStore.getSavedChampionCharges(pid);
        if (!parent.IsIllusion() && parent.IsRealHero() && seedIfZero && saved === 0) {
            const itemCharges = ab.GetCurrentCharges();
            if (itemCharges > 0) {
                saved = Math.min(this.maxStacks ?? 12, itemCharges);
                EvoItemStateStore.setSavedChampionCharges(pid, saved);
            }
        }
        const clamped = Math.min(this.maxStacks ?? 12, Math.max(0, saved));
        if (this.GetStackCount() !== clamped) this.SetStackCount(clamped);
        if (!parent.IsIllusion() && ab.GetCurrentCharges() !== clamped) ab.SetCurrentCharges(clamped);
    }

    private recalculatePrimaryBonus(): void {
        const parent = this.GetParent();
        if (!isValidUnit(parent) || !parent.IsHero()) return;
        const hero = parent;
        const baseStr = Math.max(0, Math.round(hero.GetStrength() - (this.extraStr ?? 0)));
        const baseAgi = Math.max(0, Math.round(hero.GetAgility() - (this.extraAgi ?? 0)));
        const baseInt = Math.max(0, Math.round(hero.GetIntellect(false) - (this.extraInt ?? 0)));
        const primary = hero.GetPrimaryAttribute();
        const sig = `${baseStr}:${baseAgi}:${baseInt}:${primary}`;
        if (sig === this.lastBaseSig) return;
        this.lastBaseSig = sig;

        const alive = hero.IsAlive();
        const prevHp = alive ? hero.GetHealth() : 0;
        const prevMana = alive ? hero.GetMana() : 0;

        this.suppressExtra = true;
        hero.CalculateStatBonus(false);
        const extra = getPrimaryAttrExtraBonus(hero, this.primaryPct ?? 8, this.universalPct ?? 6);
        this.suppressExtra = false;

        this.extraStr = extra.str;
        this.extraAgi = extra.agi;
        this.extraInt = extra.int;
        hero.CalculateStatBonus(false);
        if (alive && hero.IsAlive()) {
            hero.SetHealth(Math.max(1, Math.min(hero.GetMaxHealth(), prevHp)));
            hero.SetMana(Math.max(0, Math.min(hero.GetMaxMana(), prevMana)));
        }
        this.SendBuffRefreshToClients();
    }

    public AddCustomTransmitterData(): { extraStr: number; extraAgi: number; extraInt: number } {
        return { extraStr: this.extraStr ?? 0, extraAgi: this.extraAgi ?? 0, extraInt: this.extraInt ?? 0 };
    }

    public HandleCustomTransmitterData(data: { extraStr?: number; extraAgi?: number; extraInt?: number }): void {
        this.extraStr = data.extraStr ?? 0;
        this.extraAgi = data.extraAgi ?? 0;
        this.extraInt = data.extraInt ?? 0;
    }

    public OnIntervalThink(): void {
        if (!IsServer()) return;
        this.syncFromStore(false);
        this.recalculatePrimaryBonus();
        if (this.syncPending) {
            this.syncPending = false;
            this.StartIntervalThink(0.25);
        }
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_TOOLTIP"),
            dotaModifierFunction("MODIFIER_PROPERTY_TOOLTIP2"),
            dotaModifierFunction("MODIFIER_EVENT_ON_TAKEDAMAGE"),
            dotaModifierFunction("MODIFIER_EVENT_ON_DEATH"),
        ];
    }

    public GetModifierBonusStats_Strength(): number {
        return this.GetStackCount() * (this.statsPerStack ?? 2) + (this.suppressExtra ? 0 : (this.extraStr ?? 0));
    }
    public GetModifierBonusStats_Agility(): number {
        return this.GetStackCount() * (this.statsPerStack ?? 2) + (this.suppressExtra ? 0 : (this.extraAgi ?? 0));
    }
    public GetModifierBonusStats_Intellect(): number {
        return this.GetStackCount() * (this.statsPerStack ?? 2) + (this.suppressExtra ? 0 : (this.extraInt ?? 0));
    }
    public OnTooltip(): number { return this.GetStackCount() * (this.statsPerStack ?? 2); }
    public OnTooltip2(): number { return (this.extraStr ?? 0) + (this.extraAgi ?? 0) + (this.extraInt ?? 0); }

    public OnTakeDamage(event: ModifierInstanceEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!isValidUnit(parent) || parent.IsIllusion() || !parent.IsRealHero()) return;
        if (event.attacker !== parent || event.damage <= 0) return;
        const victim = event.unit;
        if (!isValidUnit(victim) || !victim.IsRealHero() || victim.GetTeamNumber() === parent.GetTeamNumber()) return;
        this.recentDamaged.set(victim.entindex(), GameRules.GetDOTATime(false, false));
    }

    public OnDeath(event: ModifierInstanceEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const ab = this.GetAbility() as CDOTA_Item | undefined;
        if (!isValidUnit(parent) || !ab || ab.IsNull() || parent.IsIllusion() || !parent.IsRealHero()) return;
        const pid = parent.GetPlayerOwnerID();
        if (!PlayerResource.IsValidPlayerID(pid)) return;
        const victim = event.unit;
        if (!isValidUnit(victim)) return;
        if (victim === parent) {
            this.syncPending = true;
            this.StartIntervalThink(0.05);
            return;
        }
        if (!victim.IsRealHero() || victim.IsReincarnating() || victim.GetTeamNumber() === parent.GetTeamNumber()) return;
        const attacker = event.attacker;
        const isKill = isValidUnit(attacker) && (attacker === parent || attacker.GetPlayerOwnerID() === pid);
        let isAssist = false;
        if (!isKill) {
            const now = GameRules.GetDOTATime(false, false);
            const lastHit = this.recentDamaged.get(victim.entindex());
            const dealtRecent = lastHit !== undefined && now - lastHit <= (this.assistWindow ?? 15);
            const dist = ((parent.GetAbsOrigin() - victim.GetAbsOrigin()) as Vector).Length2D();
            isAssist = dealtRecent || (parent.IsAlive() && dist <= (this.assistRadius ?? 1300));
        }
        this.recentDamaged.delete(victim.entindex());
        if (!isKill && !isAssist) return;
        const gain = isKill ? (this.killStacks ?? 2) : (this.assistStacks ?? 1);
        const next = Math.min(this.maxStacks ?? 12, EvoItemStateStore.getSavedChampionCharges(pid) + gain);
        EvoItemStateStore.setSavedChampionCharges(pid, next);
        ab.SetCurrentCharges(next);
        this.SetStackCount(next);
        this.recalculatePrimaryBonus();
    }
}
