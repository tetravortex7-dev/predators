import { BaseItem, BaseModifier, dotaModifierFunction, registerItem, registerModifier } from "../../lib/dota_ts_adapter";
import {
    EvoItemStateStore, getItemPotencyMultiplier, isHeroOrBoss,
    isValidUnit, isWardOrBioTurret, registerBarrier, unregisterBarrier,
} from "../item_helpers";

LinkLuaModifier("modifier_evo_champion_mentality", "items/t2/evo_t2_magic", LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_hood_of_defiance_passive", "items/t2/evo_t2_magic", LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_hood_of_defiance_barrier", "items/t2/evo_t2_magic", LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_pyrexia_passive", "items/t2/evo_t2_magic", LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_pyrexia_poison", "items/t2/evo_t2_magic", LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_dragneels_ring_passive", "items/t2/evo_t2_magic", LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_dragneels_ring_active", "items/t2/evo_t2_magic", LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_almas_grimoire_passive", "items/t2/evo_t2_magic", LuaModifierMotionType.NONE);

function readSpecial(ab: CDOTABaseAbility | undefined, key: string, fallback: number): number {
    return ab && !ab.IsNull() ? ab.GetSpecialValueFor(key) : fallback;
}

@registerItem("item_evo_champion_mentality")
export class item_evo_champion_mentality extends BaseItem {
    GetIntrinsicModifierName(): string { return "modifier_evo_champion_mentality"; }
}

@registerModifier("modifier_evo_champion_mentality")
export class modifier_evo_champion_mentality extends BaseModifier {
    private bonusAll!: number;
    private bonusHealth!: number;
    private bonusMana!: number;
    private bonusHpRegen!: number;
    private bonusManaRegen!: number;
    private maxStacks!: number;
    private killStacks!: number;
    private assistStacks!: number;
    private statsPerStack!: number;
    private assistRadius!: number;
    private assistWindow!: number;
    private recentDamaged!: Map<EntityIndex, number>;
    private syncPending!: boolean;

    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return false; }
    IsPurgable(): boolean { return false; }
    RemoveOnDeath(): boolean { return false; }
    GetTexture(): string { return "item_circlet_of_majesty"; }
    OnCreated(): void {
        this.initValues();
        this.recentDamaged = new Map();
        this.syncPending = false;
        if (!IsServer()) return;
        this.syncFromStore(true);
        this.StartIntervalThink(0.5);
    }
    OnRefresh(): void {
        this.initValues();
        this.recentDamaged = this.recentDamaged ?? new Map();
        this.syncPending = this.syncPending ?? false;
        if (!IsServer()) return;
        this.syncFromStore(false);
    }
    private initValues(): void {
        const ab = this.GetAbility();
        this.bonusAll = readSpecial(ab, "bonus_all_stats", 12);
        this.bonusHealth = readSpecial(ab, "bonus_health", 100);
        this.bonusMana = readSpecial(ab, "bonus_mana", 100);
        this.bonusHpRegen = readSpecial(ab, "bonus_hp_regen", 1.5);
        this.bonusManaRegen = readSpecial(ab, "bonus_mana_regen", 1);
        this.maxStacks = readSpecial(ab, "max_stacks", 10);
        this.killStacks = readSpecial(ab, "kill_stacks", 2);
        this.assistStacks = readSpecial(ab, "assist_stacks", 1);
        this.statsPerStack = readSpecial(ab, "stats_per_stack", 1);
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
                saved = Math.min(this.maxStacks, itemCharges);
                EvoItemStateStore.setSavedChampionCharges(pid, saved);
            }
        }
        const clamped = Math.min(this.maxStacks, Math.max(0, saved));
        if (this.GetStackCount() !== clamped) this.SetStackCount(clamped);
        if (!parent.IsIllusion() && ab.GetCurrentCharges() !== clamped) ab.SetCurrentCharges(clamped);
    }
    OnIntervalThink(): void {
        if (!IsServer()) return;
        this.syncFromStore(false);
        if (this.syncPending) {
            this.syncPending = false;
            this.StartIntervalThink(0.5);
        }
    }
    DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_HEALTH_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_MANA_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT"),
            dotaModifierFunction("MODIFIER_PROPERTY_MANA_REGEN_CONSTANT"),
            dotaModifierFunction("MODIFIER_PROPERTY_TOOLTIP"),
            dotaModifierFunction("MODIFIER_EVENT_ON_TAKEDAMAGE"),
            dotaModifierFunction("MODIFIER_EVENT_ON_DEATH"),
        ];
    }
    GetModifierBonusStats_Strength(): number { return (this.bonusAll ?? 12) + this.GetStackCount() * (this.statsPerStack ?? 1); }
    GetModifierBonusStats_Agility(): number { return (this.bonusAll ?? 12) + this.GetStackCount() * (this.statsPerStack ?? 1); }
    GetModifierBonusStats_Intellect(): number { return (this.bonusAll ?? 12) + this.GetStackCount() * (this.statsPerStack ?? 1); }
    GetModifierHealthBonus(): number { return this.bonusHealth ?? 100; }
    GetModifierManaBonus(): number { return this.bonusMana ?? 100; }
    GetModifierConstantHealthRegen(): number { return this.bonusHpRegen ?? 1.5; }
    GetModifierConstantManaRegen(): number { return this.bonusManaRegen ?? 1; }
    OnTooltip(): number { return this.GetStackCount() * (this.statsPerStack ?? 1); }
    OnTakeDamage(event: ModifierInstanceEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!isValidUnit(parent) || parent.IsIllusion() || !parent.IsRealHero()) return;
        if (event.attacker !== parent || event.damage <= 0) return;
        const victim = event.unit;
        if (!isValidUnit(victim) || !victim.IsRealHero() || victim.GetTeamNumber() === parent.GetTeamNumber()) return;
        this.recentDamaged.set(victim.entindex(), GameRules.GetDOTATime(false, false));
    }
    OnDeath(event: ModifierInstanceEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const ab = this.GetAbility() as CDOTA_Item | undefined;
        if (!isValidUnit(parent) || !ab || ab.IsNull() || parent.IsIllusion() || !parent.IsRealHero()) return;
        const pid = parent.GetPlayerOwnerID();
        if (!PlayerResource.IsValidPlayerID(pid)) return;
        const victim = event.unit;
        if (!isValidUnit(victim)) return;
        if (victim === parent) { this.syncPending = true; this.StartIntervalThink(0.05); return; }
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
        const next = Math.min(this.maxStacks ?? 10, EvoItemStateStore.getSavedChampionCharges(pid) + gain);
        EvoItemStateStore.setSavedChampionCharges(pid, next);
        ab.SetCurrentCharges(next);
        this.SetStackCount(next);
    }
}

@registerItem("item_evo_hood_of_defiance")
export class item_evo_hood_of_defiance extends BaseItem {
    GetIntrinsicModifierName(): string { return "modifier_evo_hood_of_defiance_passive"; }
    OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        if (!isValidUnit(caster)) return;
        caster.AddNewModifier(caster, this, "modifier_evo_hood_of_defiance_barrier", { duration: this.GetSpecialValueFor("barrier_duration") });
        caster.EmitSound("Item.Pipe.Activate");
    }
}

@registerModifier("modifier_evo_hood_of_defiance_passive")
export class modifier_evo_hood_of_defiance_passive extends BaseModifier {
    private bonusMr!: number;
    private bonusHpRegen!: number;
    private bonusHealth!: number;

    IsHidden(): boolean { return true; }
    IsPurgable(): boolean { return false; }
    GetAttributes(): ModifierAttribute { return ModifierAttribute.MULTIPLE; }
    OnCreated(): void { this.initValues(); }
    OnRefresh(): void { this.initValues(); }
    private initValues(): void {
        const ab = this.GetAbility();
        this.bonusMr = readSpecial(ab, "bonus_magic_resist", 20);
        this.bonusHpRegen = readSpecial(ab, "bonus_hp_regen", 6);
        this.bonusHealth = readSpecial(ab, "bonus_health", 150);
    }
    DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_MAGICAL_RESISTANCE_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT"),
            dotaModifierFunction("MODIFIER_PROPERTY_HEALTH_BONUS"),
        ];
    }
    GetModifierMagicalResistanceBonus(): number { return this.bonusMr ?? 20; }
    GetModifierConstantHealthRegen(): number { return this.bonusHpRegen ?? 6; }
    GetModifierHealthBonus(): number { return this.bonusHealth ?? 150; }
}

@registerModifier("modifier_evo_hood_of_defiance_barrier")
export class modifier_evo_hood_of_defiance_barrier extends BaseModifier {
    private maxBarrier!: number;
    private remaining!: number;

    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return false; }
    IsPurgable(): boolean { return true; }
    GetTexture(): string { return "item_black_king_hood"; }
    OnCreated(): void { this.initBarrier(); }
    OnRefresh(): void { this.initBarrier(); }
    private initBarrier(): void {
        this.maxBarrier = readSpecial(this.GetAbility(), "barrier_amount", 375);
        this.remaining = this.maxBarrier;
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!isValidUnit(parent)) return;
        this.SetStackCount(Math.ceil(this.remaining));
        registerBarrier(parent, "evo_hood_of_defiance", {
            kind: "magic",
            getRemaining: () => this.remaining,
            consume: (amount: number) => {
                const drained = Math.min(this.remaining, Math.max(0, amount));
                this.remaining = Math.max(0, this.remaining - drained);
                this.SetStackCount(Math.ceil(this.remaining));
                return drained;
            },
            destroy: () => { if (!this.IsNull()) this.Destroy(); },
        });
    }
    OnDestroy(): void { if (IsServer()) unregisterBarrier(this.GetParent(), "evo_hood_of_defiance"); }
    DeclareFunctions(): ModifierFunction[] { return [dotaModifierFunction("MODIFIER_PROPERTY_INCOMING_SPELL_DAMAGE_CONSTANT")]; }
    GetModifierIncomingSpellDamageConstant(event: ModifierAttackEvent): number {
        if (IsClient()) return event.report_max ? (this.maxBarrier ?? 375) : this.GetStackCount();
        if (!IsServer() || event.damage_type !== DamageTypes.MAGICAL || this.remaining <= 0 || event.damage <= 0) return 0;
        const blocked = Math.min(this.remaining, Math.ceil(event.damage));
        this.remaining = Math.max(0, this.remaining - blocked);
        this.SetStackCount(Math.ceil(this.remaining));
        if (this.remaining <= 0) this.Destroy();
        return -blocked;
    }
}

@registerItem("item_evo_pyrexia")
export class item_evo_pyrexia extends BaseItem {
    GetIntrinsicModifierName(): string { return "modifier_evo_pyrexia_passive"; }
}

@registerModifier("modifier_evo_pyrexia_passive")
export class modifier_evo_pyrexia_passive extends BaseModifier {
    private bonusHealth!: number;
    private bonusIntellect!: number;
    private poisonDuration!: number;

    IsHidden(): boolean { return true; }
    IsPurgable(): boolean { return false; }
    GetAttributes(): ModifierAttribute { return ModifierAttribute.MULTIPLE; }
    OnCreated(): void { this.initValues(); }
    OnRefresh(): void { this.initValues(); }
    private initValues(): void {
        const ab = this.GetAbility();
        this.bonusHealth = readSpecial(ab, "bonus_health", 275);
        this.bonusIntellect = readSpecial(ab, "bonus_intellect", 14);
        this.poisonDuration = readSpecial(ab, "duration", 3.5);
    }
    DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_HEALTH_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
            dotaModifierFunction("MODIFIER_EVENT_ON_TAKEDAMAGE"),
        ];
    }
    GetModifierHealthBonus(): number { return this.bonusHealth ?? 275; }
    GetModifierBonusStats_Intellect(): number { return this.bonusIntellect ?? 14; }
    OnTakeDamage(event: ModifierInstanceEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const ab = this.GetAbility();
        if (!isValidUnit(parent) || !ab || ab.IsNull() || parent.IsIllusion()) return;
        if (event.attacker !== parent || (event.damage_flags & DamageFlag.REFLECTION) !== 0) return;
        if (event.inflictor === undefined || event.inflictor.IsNull()) return;
        if (event.inflictor.GetAbilityName() === "item_evo_pyrexia" || isWardOrBioTurret(event.attacker)) return;
        const victim = event.unit;
        if (!isValidUnit(victim) || !victim.IsAlive() || victim.IsBuilding()) return;
        if (victim.GetTeamNumber() === parent.GetTeamNumber() || event.damage <= 0) return;
        victim.AddNewModifier(parent, ab, "modifier_evo_pyrexia_poison", { duration: this.poisonDuration ?? 3.5 });
    }
}

@registerModifier("modifier_evo_pyrexia_poison")
export class modifier_evo_pyrexia_poison extends BaseModifier {
    private slowPct!: number;
    private dps!: number;
    private tickInterval!: number;
    private creepDamagePct!: number;

    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return true; }
    IsPurgable(): boolean { return true; }
    GetTexture(): string { return "item_gu"; }
    OnCreated(): void {
        this.initValues();
        if (IsServer()) this.StartIntervalThink(this.tickInterval);
    }
    OnRefresh(): void { this.initValues(); }
    private initValues(): void {
        const ab = this.GetAbility();
        this.slowPct = readSpecial(ab, "slow_pct", 16);
        this.dps = readSpecial(ab, "dps", 24);
        this.tickInterval = readSpecial(ab, "tick_interval", 0.5);
        this.creepDamagePct = readSpecial(ab, "creep_damage_pct", 50);
    }
    DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE"),
            dotaModifierFunction("MODIFIER_PROPERTY_TOOLTIP"),
        ];
    }
    GetModifierMoveSpeedBonus_Percentage(): number { return -(this.slowPct ?? 16); }
    OnTooltip(): number { return this.dps ?? 24; }
    OnIntervalThink(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const caster = this.GetCaster();
        const ab = this.GetAbility();
        if (!isValidUnit(parent) || !parent.IsAlive() || !isValidUnit(caster)) return;
        let dmg = (this.dps ?? 24) * (this.tickInterval ?? 0.5);
        if (!isHeroOrBoss(parent)) dmg *= (this.creepDamagePct ?? 50) / 100;
        ApplyDamage({ victim: parent, attacker: caster, ability: ab && !ab.IsNull() ? ab : undefined, damage: dmg, damage_type: DamageTypes.MAGICAL });
    }
}

@registerItem("item_evo_dragneels_ring")
export class item_evo_dragneels_ring extends BaseItem {
    GetIntrinsicModifierName(): string { return "modifier_evo_dragneels_ring_passive"; }
    OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        if (!isValidUnit(caster)) return;
        caster.Heal(this.GetSpecialValueFor("active_heal") * getItemPotencyMultiplier(caster), this);
        caster.AddNewModifier(caster, this, "modifier_evo_dragneels_ring_active", { duration: this.GetSpecialValueFor("active_duration") });
        caster.EmitSound("DOTA_Item.Mekansm.Activate");
    }
}

@registerModifier("modifier_evo_dragneels_ring_passive")
export class modifier_evo_dragneels_ring_passive extends BaseModifier {
    private bonusHpRegen!: number;
    private bonusAll!: number;
    private passiveHealAmp!: number;

    IsHidden(): boolean { return true; }
    IsPurgable(): boolean { return false; }
    GetAttributes(): ModifierAttribute { return ModifierAttribute.MULTIPLE; }
    OnCreated(): void { this.initValues(); }
    OnRefresh(): void { this.initValues(); }
    private initValues(): void {
        const ab = this.GetAbility();
        this.bonusHpRegen = readSpecial(ab, "bonus_hp_regen", 7);
        this.bonusAll = readSpecial(ab, "bonus_all_stats", 5);
        this.passiveHealAmp = readSpecial(ab, "passive_heal_amp", 18);
    }
    DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT"),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_HEAL_AMPLIFY_PERCENTAGE_TARGET"),
            dotaModifierFunction("MODIFIER_PROPERTY_HP_REGEN_AMPLIFY_PERCENTAGE"),
            dotaModifierFunction("MODIFIER_PROPERTY_LIFESTEAL_AMPLIFY_PERCENTAGE"),
        ];
    }
    GetModifierConstantHealthRegen(): number { return this.bonusHpRegen ?? 7; }
    GetModifierBonusStats_Strength(): number { return this.bonusAll ?? 5; }
    GetModifierBonusStats_Agility(): number { return this.bonusAll ?? 5; }
    GetModifierBonusStats_Intellect(): number { return this.bonusAll ?? 5; }
    GetModifierHealAmplify_PercentageTarget(): number { return this.passiveHealAmp ?? 18; }
    GetModifierHPRegenAmplify_Percentage(): number { return this.passiveHealAmp ?? 18; }
    GetModifierLifestealRegenAmplify_Percentage(): number { return this.passiveHealAmp ?? 18; }
}

@registerModifier("modifier_evo_dragneels_ring_active")
export class modifier_evo_dragneels_ring_active extends BaseModifier {
    private activeHealAmp!: number;

    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return false; }
    IsPurgable(): boolean { return true; }
    GetTexture(): string { return "item_healing_ring"; }
    OnCreated(): void { this.activeHealAmp = readSpecial(this.GetAbility(), "active_heal_amp", 20); }
    OnRefresh(): void { this.activeHealAmp = readSpecial(this.GetAbility(), "active_heal_amp", 20); }
    DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_HEAL_AMPLIFY_PERCENTAGE_TARGET"),
            dotaModifierFunction("MODIFIER_PROPERTY_HP_REGEN_AMPLIFY_PERCENTAGE"),
            dotaModifierFunction("MODIFIER_PROPERTY_LIFESTEAL_AMPLIFY_PERCENTAGE"),
        ];
    }
    GetModifierHealAmplify_PercentageTarget(): number { return this.activeHealAmp ?? 20; }
    GetModifierHPRegenAmplify_Percentage(): number { return this.activeHealAmp ?? 20; }
    GetModifierLifestealRegenAmplify_Percentage(): number { return this.activeHealAmp ?? 20; }
}

@registerItem("item_evo_almas_grimoire")
export class item_evo_almas_grimoire extends BaseItem {
    GetIntrinsicModifierName(): string { return "modifier_evo_almas_grimoire_passive"; }
}

@registerModifier("modifier_evo_almas_grimoire_passive")
export class modifier_evo_almas_grimoire_passive extends BaseModifier {
    private bonusAll!: number;
    private bonusManaRegen!: number;

    IsHidden(): boolean { return true; }
    IsPurgable(): boolean { return false; }
    GetAttributes(): ModifierAttribute { return ModifierAttribute.MULTIPLE; }
    OnCreated(): void { this.initValues(); }
    OnRefresh(): void { this.initValues(); }
    private initValues(): void {
        const ab = this.GetAbility();
        this.bonusAll = readSpecial(ab, "bonus_all_stats", 8);
        this.bonusManaRegen = readSpecial(ab, "bonus_mana_regen", 2);
    }
    DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_MANA_REGEN_CONSTANT"),
        ];
    }
    GetModifierBonusStats_Strength(): number { return this.bonusAll ?? 8; }
    GetModifierBonusStats_Agility(): number { return this.bonusAll ?? 8; }
    GetModifierBonusStats_Intellect(): number { return this.bonusAll ?? 8; }
    GetModifierConstantManaRegen(): number { return this.bonusManaRegen ?? 2; }
}
