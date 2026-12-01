import { BaseItem, BaseModifier, dotaModifierFunction, dotaModifierState, registerItem, registerModifier } from "../../lib/dota_ts_adapter";
import { getItemPotencyMultiplier, isValidUnit, registerBarrier, unregisterBarrier } from "../item_helpers";

const SCRIPT_PATH = "items/t4/evo_t4_weapons";
for (const m of ["modifier_evo_echo_axe_passive", "modifier_evo_echo_axe_double", "modifier_evo_echo_axe_slow", "modifier_evo_sovereign_lance_passive", "modifier_evo_sovereign_lance_active", "modifier_evo_bazerald_passive", "modifier_evo_bazerald_poison", "modifier_evo_stalkers_coat_passive", "modifier_evo_stalkers_coat_fade", "modifier_evo_stalkers_coat_veil", "modifier_evo_stalkers_coat_instinct", "modifier_evo_renegra_passive", "modifier_evo_renegra_root", "modifier_evo_renegra_leash", "modifier_evo_bladedancer_passive", "modifier_evo_bladedancer_bleed"]) LinkLuaModifier(m, SCRIPT_PATH, LuaModifierMotionType.NONE);

const df = (names: string[]): ModifierFunction[] => names.map((n) => dotaModifierFunction(n));
const readVal = (ab: CDOTABaseAbility | undefined, key: string, fallback: number): number => (!ab || ab.IsNull() ? fallback : (ab.GetSpecialValueFor(key) !== 0 ? ab.GetSpecialValueFor(key) : fallback));

function isPrimaryCopy(unit: CDOTA_BaseNPC, item: CDOTABaseAbility | undefined): boolean {
    if (!item || item.IsNull() || !IsValidEntity(item)) return false;
    const name = item.GetAbilityName();
    for (let slot = 0; slot <= 5; slot++) {
        const s = unit.GetItemInSlot(slot);
        if (s && !s.IsNull() && IsValidEntity(s) && s.GetAbilityName() === name) return s === item;
    }
    return false;
}

function isValidAttackHit(parent: CDOTA_BaseNPC, params: ModifierAttackEvent, meleeOnly: boolean): params is ModifierAttackEvent & { target: CDOTA_BaseNPC } {
    if (!isValidUnit(parent) || params.attacker !== parent || parent.IsIllusion() || (meleeOnly && parent.IsRangedAttacker())) return false;
    const t = params.target;
    return isValidUnit(t) && !t.IsBuilding() && !t.IsOther() && t.GetTeamNumber() !== parent.GetTeamNumber();
}

class T4PassiveBase extends BaseModifier {
    protected vals!: Record<string, number>;
    public IsDebuff(): boolean { return false; }
    public IsPurgable(): boolean { return false; }
    public RemoveOnDeath(): boolean { return false; }
    public GetAttributes(): ModifierAttribute { return ModifierAttribute.MULTIPLE; }
    public OnCreated(): void {
        this.vals = {};
        const ab = this.GetAbility();
        for (const [k, d] of Object.entries(this.defs())) this.vals[k] = readVal(ab, k, d);
    }
    public OnRefresh(): void { this.OnCreated(); }
    protected defs(): Record<string, number> { return {}; }
    protected val(key: string, fallback: number): number { return this.vals && this.vals[key] !== undefined ? this.vals[key] : fallback; }
    public GetModifierBonusStats_Strength(): number { return this.val("bonus_strength", 0); } public GetModifierBonusStats_Agility(): number { return this.val("bonus_agility", 0); }
    public GetModifierBonusStats_Intellect(): number { return this.val("bonus_intellect", 0); } public GetModifierPreAttack_BonusDamage(): number { return this.val("bonus_damage", 0); }
    public GetModifierAttackSpeedBonus_Constant(): number { return this.val("bonus_attack_speed", 0); } public GetModifierPhysicalArmorBonus(): number { return this.val("bonus_armor", 0); }
    public GetModifierHealthBonus(): number { return this.val("bonus_health", 0); } public GetModifierManaBonus(): number { return this.val("bonus_mana", 0); }
    public GetModifierConstantManaRegen(): number { return this.val("bonus_mana_regen", 0); } public GetModifierMagicalResistanceBonus(): number { return this.val("bonus_magic_resist", 0); }
    public GetModifierEvasion_Constant(): number { return this.val("bonus_evasion", 0); } public GetModifierMoveSpeedBonus_Constant(): number { return this.val("bonus_movement_speed", 0); }
    public GetModifierMPRegenAmplify_Percentage(): number { return this.val("mana_regen_amp", 0); } public GetModifierSpellAmplifyPercentage(): number { return this.val("spell_amp", 0); }
    public GetModifierProjectileSpeedBonus(): number { return this.val("bonus_projectile_speed", 0); } public GetModifierStatusResistanceStacking(): number { return this.val("status_resistance", 0); }
    public GetModifierSlowResistance_Stacking(): number { return this.val("slow_resistance", 0); } public GetModifierHPRegenAmplify_Percentage(): number { return this.val("hp_regen_amp", 0); }
    public GetModifierLifestealRegenAmplify_Percentage(): number { return this.val("hp_regen_amp", 0); }
}
class T4MoveSpeedBuffBase extends BaseModifier {
    protected msVal!: number;
    protected msCfg(): [string, number, number] { return ["slow_pct", 100, -1]; }
    public IsHidden(): boolean { return false; } public IsPurgable(): boolean { return true; }
    public OnCreated(): void { const [k, d] = this.msCfg(); this.msVal = readVal(this.GetAbility(), k, d); }
    public OnRefresh(): void { this.OnCreated(); }
    public DeclareFunctions(): ModifierFunction[] { return df(["MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE"]); }
    public GetModifierMoveSpeedBonus_Percentage(): number { const [, d, s] = this.msCfg(); return s * (this.msVal ?? d); }
}
class T4StateDebuffBase extends BaseModifier {
    public IsHidden(): boolean { return false; } public IsDebuff(): boolean { return true; }
    public GetTexture(): string { return "item_renegra"; } public GetEffectAttachType(): ParticleAttachment { return ParticleAttachment.ABSORIGIN_FOLLOW; }
}
class T4DotDebuffBase extends BaseModifier {
    protected tickInterval!: number;
    public IsHidden(): boolean { return false; } public IsDebuff(): boolean { return true; } public IsPurgable(): boolean { return true; }
    public GetEffectAttachType(): ParticleAttachment { return ParticleAttachment.ABSORIGIN_FOLLOW; }
    public OnCreated(): void { this.loadDot(false); if (IsServer()) this.StartIntervalThink(this.tickInterval); }
    public OnRefresh(): void { this.loadDot(true); }
    protected loadDot(_refresh: boolean): void {}
    protected tickSpec(_parent: CDOTA_BaseNPC): [number, DamageTypes] { return [0, DamageTypes.MAGICAL]; }
    public OnIntervalThink(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const caster = this.GetCaster();
        const ab = this.GetAbility();
        if (!isValidUnit(parent) || !parent.IsAlive() || !isValidUnit(caster)) return;
        const [dmg, damage_type] = this.tickSpec(parent);
        if (dmg > 0) ApplyDamage({ victim: parent, attacker: caster, ability: ab && !ab.IsNull() ? ab : undefined, damage: dmg, damage_type });
    }
}

@registerItem("item_evo_echo_axe")
export class item_evo_echo_axe extends BaseItem { public GetIntrinsicModifierName(): string { return "modifier_evo_echo_axe_passive"; } }

@registerModifier("modifier_evo_echo_axe_passive")
export class modifier_evo_echo_axe_passive extends T4PassiveBase {
    public IsHidden(): boolean { return true; }
    protected defs(): Record<string, number> { return { bonus_strength: 26, bonus_damage: 32, bonus_mana_regen: 2.25, slow_duration: 0.8 }; }
    public DeclareFunctions(): ModifierFunction[] { return df(["MODIFIER_PROPERTY_STATS_STRENGTH_BONUS", "MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE", "MODIFIER_PROPERTY_MANA_REGEN_CONSTANT", "MODIFIER_EVENT_ON_ATTACK_LANDED"]); }
    public OnAttackLanded(params: ModifierAttackEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const ab = this.GetAbility();
        if (!ab || ab.IsNull() || !isValidAttackHit(parent, params, true)) return;
        if (parent.HasModifier("modifier_evo_echo_axe_double") || !ab.IsCooldownReady()) return;
        ab.UseResources(false, false, false, true);
        params.target.AddNewModifier(parent, ab, "modifier_evo_echo_axe_slow", { duration: this.val("slow_duration", 0.8) });
        parent.AddNewModifier(parent, ab, "modifier_evo_echo_axe_double", { duration: 1.5 });
    }
}

@registerModifier("modifier_evo_echo_axe_double")
export class modifier_evo_echo_axe_double extends BaseModifier {
    private attackSpeed!: number;
    private baseDmg!: number;
    private strPct!: number;
    public IsHidden(): boolean { return true; }
    public IsPurgable(): boolean { return false; }
    public OnCreated(): void {
        const ab = this.GetAbility();
        this.attackSpeed = readVal(ab, "double_attack_speed", 500);
        this.baseDmg = readVal(ab, "second_hit_base_dmg", 45);
        this.strPct = readVal(ab, "second_hit_str_pct", 65);
    }
    public OnRefresh(): void { this.OnCreated(); }
    public DeclareFunctions(): ModifierFunction[] { return df(["MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT", "MODIFIER_PROPERTY_PROCATTACK_BONUS_DAMAGE_PHYSICAL", "MODIFIER_EVENT_ON_ATTACK_LANDED"]); }
    public GetModifierAttackSpeedBonus_Constant(): number { return this.attackSpeed ?? 500; }
    public GetModifierProcAttack_BonusDamage_Physical(params: ModifierAttackEvent): number {
        if (!IsServer()) return 0;
        const parent = this.GetParent();
        if (!isValidAttackHit(parent, params, false)) return 0;
        return (this.baseDmg ?? 45) + (parent.IsHero() ? parent.GetStrength() : 0) * ((this.strPct ?? 65) / 100);
    }
    public OnAttackLanded(params: ModifierAttackEvent): void { if (IsServer() && isValidUnit(this.GetParent()) && params.attacker === this.GetParent()) this.Destroy(); }
}

@registerModifier("modifier_evo_echo_axe_slow")
export class modifier_evo_echo_axe_slow extends T4MoveSpeedBuffBase {
    public IsDebuff(): boolean { return true; }
    public GetTexture(): string { return "item_demonic_axe"; }
}

@registerItem("item_evo_sovereign_lance")
export class item_evo_sovereign_lance extends BaseItem {
    public GetIntrinsicModifierName(): string { return "modifier_evo_sovereign_lance_passive"; }
    public OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        if (!isValidUnit(caster) || caster.IsIllusion()) return;
        caster.AddNewModifier(caster, this, "modifier_evo_sovereign_lance_active", { duration: this.GetSpecialValueFor("active_duration") });
        caster.EmitSound("DOTA_Item.Bloodthorn.Activate");
    }
}

@registerModifier("modifier_evo_sovereign_lance_passive")
export class modifier_evo_sovereign_lance_passive extends T4PassiveBase {
    private pierceRecords!: Set<number>;
    public IsHidden(): boolean { return true; }
    protected defs(): Record<string, number> {
        this.pierceRecords = this.pierceRecords ?? new Set();
        return { bonus_agility: 26, bonus_damage: 15, melee_attack_range: 45, pierce_chance: 25, pierce_damage: 60 };
    }
    public CheckState(): Partial<Record<ModifierState, boolean>> { return IsServer() && (this.pierceRecords?.size ?? 0) > 0 ? { [dotaModifierState("MODIFIER_STATE_CANNOT_MISS")]: true } : {}; }
    public DeclareFunctions(): ModifierFunction[] {
        return df(["MODIFIER_PROPERTY_STATS_AGILITY_BONUS", "MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE", "MODIFIER_PROPERTY_ATTACK_RANGE_BONUS", "MODIFIER_PROPERTY_PROCATTACK_BONUS_DAMAGE_MAGICAL", "MODIFIER_EVENT_ON_ATTACK_RECORD", "MODIFIER_EVENT_ON_ATTACK_LANDED", "MODIFIER_EVENT_ON_ATTACK_RECORD_DESTROY"]);
    }
    public GetModifierAttackRangeBonus(): number { const p = this.GetParent(); return p && !p.IsNull() && !p.IsRangedAttacker() ? this.val("melee_attack_range", 45) : 0; }
    public OnAttackRecord(params: ModifierAttackEvent): void { if (IsServer() && isValidAttackHit(this.GetParent(), params, false) && RollPercentage(this.val("pierce_chance", 25))) this.pierceRecords.add(params.record); }
    public GetModifierProcAttack_BonusDamage_Magical(params: ModifierAttackEvent): number {
        return IsServer() && isValidAttackHit(this.GetParent(), params, false) && this.pierceRecords?.has(params.record) ? this.val("pierce_damage", 60) : 0;
    }
    public OnAttackLanded(params: ModifierAttackEvent): void {
        if (IsServer() && isValidAttackHit(this.GetParent(), params, false) && this.pierceRecords?.has(params.record)) {
            ParticleManager.ReleaseParticleIndex(ParticleManager.CreateParticle("particles/items5_fx/javelin_tgt.vpcf", ParticleAttachment.ABSORIGIN_FOLLOW, params.target));
        }
    }
    public OnAttackRecordDestroy(params: ModifierAttackEvent): void { if (IsServer()) this.pierceRecords?.delete(params.record); }
}

@registerModifier("modifier_evo_sovereign_lance_active")
export class modifier_evo_sovereign_lance_active extends BaseModifier {
    private bonusDmg!: number;
    private stuns!: number[];
    public IsHidden(): boolean { return false; }
    public IsDebuff(): boolean { return false; }
    public IsPurgable(): boolean { return true; }
    public AllowIllusionDuplicate(): boolean { return false; }
    public GetTexture(): string { return "item_greater_javelin"; }
    public OnCreated(): void {
        const ab = this.GetAbility();
        this.bonusDmg = readVal(ab, "active_bonus_damage", 65);
        this.stuns = [readVal(ab, "stun_4", 0.1), readVal(ab, "stun_3", 0.3), readVal(ab, "stun_2", 0.5), readVal(ab, "stun_1", 0.7)];
        if (IsServer()) this.SetStackCount(readVal(ab, "active_attacks", 4));
    }
    public OnRefresh(): void { this.OnCreated(); }
    public CheckState(): Partial<Record<ModifierState, boolean>> { const p = this.GetParent(); return p && !p.IsNull() && !p.IsIllusion() ? { [dotaModifierState("MODIFIER_STATE_CANNOT_MISS")]: true } : {}; }
    public DeclareFunctions(): ModifierFunction[] { return df(["MODIFIER_PROPERTY_PROCATTACK_BONUS_DAMAGE_MAGICAL", "MODIFIER_EVENT_ON_ATTACK_LANDED"]); }
    public GetModifierProcAttack_BonusDamage_Magical(params: ModifierAttackEvent): number {
        return IsServer() && isValidAttackHit(this.GetParent(), params, false) && this.GetStackCount() > 0 ? (this.bonusDmg ?? 65) : 0;
    }
    public OnAttackLanded(params: ModifierAttackEvent): void {
        if (!IsServer() || !isValidAttackHit(this.GetParent(), params, false)) return;
        const stacks = this.GetStackCount();
        if (stacks <= 0) return;
        const ab = this.GetAbility();
        const stunDur = (this.stuns ?? [0.1, 0.3, 0.5, 0.7])[Math.min(3, Math.max(0, stacks - 1))] ?? 0.1;
        params.target.AddNewModifier(this.GetParent(), ab && !ab.IsNull() ? ab : undefined, "modifier_stunned", { duration: stunDur });
        params.target.EmitSound("DOTA_Item.MKB.Minibash");
        if (stacks - 1 <= 0) this.Destroy(); else this.SetStackCount(stacks - 1);
    }
}

@registerItem("item_evo_bazerald")
export class item_evo_bazerald extends BaseItem { public GetIntrinsicModifierName(): string { return "modifier_evo_bazerald_passive"; } }

@registerModifier("modifier_evo_bazerald_passive")
export class modifier_evo_bazerald_passive extends T4PassiveBase {
    public IsHidden(): boolean { return true; }
    protected defs(): Record<string, number> { return { bonus_intellect: 28, bonus_attack_speed: 35, bonus_armor: 6, bonus_mana_regen: 1.5, mana_regen_amp: 50, spell_amp: 10, bonus_projectile_speed: 300, poison_duration: 4 }; }
    public CheckState(): Partial<Record<ModifierState, boolean>> {
        if (!IsServer()) return {};
        const p = this.GetParent();
        const ab = this.GetAbility();
        return isValidUnit(p) && !p.IsIllusion() && ab && !ab.IsNull() && ab.IsCooldownReady() ? { [dotaModifierState("MODIFIER_STATE_CANNOT_MISS")]: true } : {};
    }
    public DeclareFunctions(): ModifierFunction[] {
        return df(["MODIFIER_PROPERTY_STATS_INTELLECT_BONUS", "MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT", "MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS", "MODIFIER_PROPERTY_MANA_REGEN_CONSTANT", "MODIFIER_PROPERTY_MP_REGEN_AMPLIFY_PERCENTAGE", "MODIFIER_PROPERTY_SPELL_AMPLIFY_PERCENTAGE", "MODIFIER_PROPERTY_PROJECTILE_SPEED_BONUS", "MODIFIER_EVENT_ON_ATTACK_LANDED"]);
    }
    public OnAttackLanded(params: ModifierAttackEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const ab = this.GetAbility();
        if (!ab || ab.IsNull() || !isValidAttackHit(parent, params, false) || !ab.IsCooldownReady()) return;
        ab.UseResources(false, false, false, true);
        params.target.EmitSound(parent.IsRangedAttacker() ? "Item.WitchBlade.Target.Ranged" : "Item.WitchBlade.Target");
        params.target.AddNewModifier(parent, ab, "modifier_evo_bazerald_poison", { duration: this.val("poison_duration", 4) });
    }
}

@registerModifier("modifier_evo_bazerald_poison")
export class modifier_evo_bazerald_poison extends T4DotDebuffBase {
    private slowPct!: number;
    private dps!: number;
    public GetTexture(): string { return "item_bazerald"; }
    public GetEffectName(): string { return "particles/items3_fx/witch_blade_debuff.vpcf"; }
    protected loadDot(): void {
        const ab = this.GetAbility();
        this.slowPct = readVal(ab, "slow_pct", 25);
        this.tickInterval = readVal(ab, "tick_interval", 0.5);
        if (IsServer()) {
            const caster = this.GetCaster();
            this.dps = (isValidUnit(caster) && caster.IsHero() ? caster.GetIntellect(false) : 0) * readVal(ab, "int_damage_mult", 1.0);
            this.SetStackCount(Math.round(this.dps));
        }
    }
    protected tickSpec(): [number, DamageTypes] { return [(this.dps ?? 0) * (this.tickInterval ?? 0.5), DamageTypes.MAGICAL]; }
    public DeclareFunctions(): ModifierFunction[] { return df(["MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE", "MODIFIER_PROPERTY_TOOLTIP"]); }
    public GetModifierMoveSpeedBonus_Percentage(): number { return -(this.slowPct ?? 25); }
    public OnTooltip(): number { return this.GetStackCount(); }
}

@registerItem("item_evo_stalkers_coat")
export class item_evo_stalkers_coat extends BaseItem {
    public GetIntrinsicModifierName(): string { return "modifier_evo_stalkers_coat_passive"; }
    public OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        const target = this.GetCursorTarget();
        if (!isValidUnit(caster) || !isValidUnit(target) || !target.IsAlive()) return;
        target.EmitSound("Item.GlimmerCape.Activate");
        target.AddNewModifier(caster, this, "modifier_evo_stalkers_coat_fade", { duration: this.GetSpecialValueFor("fade_delay") + 0.05 });
    }
}

@registerModifier("modifier_evo_stalkers_coat_passive")
export class modifier_evo_stalkers_coat_passive extends T4PassiveBase {
    public IsHidden(): boolean { return true; }
    protected defs(): Record<string, number> { return { bonus_magic_resist: 22, bonus_evasion: 20, bonus_movement_speed: 15, kill_restore_pct: 12, kill_ms_duration: 3 }; }
    public DeclareFunctions(): ModifierFunction[] { return df(["MODIFIER_PROPERTY_MAGICAL_RESISTANCE_BONUS", "MODIFIER_PROPERTY_EVASION_CONSTANT", "MODIFIER_PROPERTY_MOVESPEED_BONUS_CONSTANT", "MODIFIER_EVENT_ON_DEATH"]); }
    public OnDeath(params: ModifierInstanceEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const ab = this.GetAbility();
        if (!isValidUnit(parent) || !ab || ab.IsNull() || parent.IsIllusion() || !parent.IsRealHero() || !parent.IsAlive() || !isPrimaryCopy(parent, ab)) return;
        const victim = params.unit;
        if (!isValidUnit(victim) || !victim.IsRealHero() || victim.IsReincarnating() || victim.GetTeamNumber() === parent.GetTeamNumber()) return;
        const attacker = params.attacker;
        if (!isValidUnit(attacker) || (attacker !== parent && attacker.GetPlayerOwnerID() !== parent.GetPlayerOwnerID())) return;
        ab.EndCooldown();
        const pct = this.val("kill_restore_pct", 12) / 100;
        parent.Heal(parent.GetMaxHealth() * pct, ab);
        parent.GiveMana(parent.GetMaxMana() * pct);
        parent.AddNewModifier(parent, ab, "modifier_evo_stalkers_coat_instinct", { duration: this.val("kill_ms_duration", 3) });
    }
}

@registerModifier("modifier_evo_stalkers_coat_fade")
export class modifier_evo_stalkers_coat_fade extends BaseModifier {
    private activeDur!: number;
    public IsHidden(): boolean { return true; }
    public IsPurgable(): boolean { return true; }
    public GetEffectName(): string { return "particles/items3_fx/glimmer_cape_initial.vpcf"; }
    public GetEffectAttachType(): ParticleAttachment { return ParticleAttachment.ABSORIGIN_FOLLOW; }
    public OnCreated(): void { this.activeDur = readVal(this.GetAbility(), "active_duration", 5); if (IsServer()) this.StartIntervalThink(readVal(this.GetAbility(), "fade_delay", 0.4)); }
    public OnRefresh(): void { this.OnCreated(); }
    public OnIntervalThink(): void {
        if (!IsServer()) return;
        const p = this.GetParent();
        const c = this.GetCaster();
        const ab = this.GetAbility();
        if (isValidUnit(p) && p.IsAlive() && isValidUnit(c)) p.AddNewModifier(c, ab && !ab.IsNull() ? ab : undefined, "modifier_evo_stalkers_coat_veil", { duration: this.activeDur ?? 5 });
        this.Destroy();
    }
}

@registerModifier("modifier_evo_stalkers_coat_veil")
export class modifier_evo_stalkers_coat_veil extends BaseModifier {
    private activeMs!: number; private fadeDelay!: number; private maxBarrier!: number;
    private remaining!: number; private revealUntil!: number; private invisible!: boolean;
    public IsHidden(): boolean { return false; } public IsDebuff(): boolean { return false; } public IsPurgable(): boolean { return true; }
    public GetTexture(): string { return "item_stalker_coat"; }
    public GetEffectName(): string { return "particles/items3_fx/glimmer_cape_mainglow.vpcf"; }
    public GetEffectAttachType(): ParticleAttachment { return ParticleAttachment.ABSORIGIN_FOLLOW; }
    private drainBarrier(amount: number): number {
        const drained = Math.min(this.remaining, Math.max(0, amount));
        this.remaining = Math.max(0, this.remaining - drained);
        this.SetStackCount(Math.ceil(this.remaining));
        return drained;
    }
    public OnCreated(): void {
        const ab = this.GetAbility();
        this.activeMs = readVal(ab, "active_movement_speed", 30);
        this.fadeDelay = readVal(ab, "fade_delay", 0.4);
        const caster = this.GetCaster();
        this.maxBarrier = readVal(ab, "barrier_block", 400) * (isValidUnit(caster) ? getItemPotencyMultiplier(caster) : 1);
        this.remaining = this.maxBarrier; this.revealUntil = 0; this.invisible = true;
        if (!IsServer() || !isValidUnit(this.GetParent())) return;
        this.SetStackCount(Math.ceil(this.remaining));
        registerBarrier(this.GetParent(), "evo_stalkers_coat", {
            kind: "universal",
            getRemaining: () => this.remaining,
            consume: (amount: number) => this.drainBarrier(amount),
            destroy: () => { this.remaining = 0; this.SetStackCount(0); },
        });
        this.StartIntervalThink(0.1);
    }
    public OnRefresh(): void { this.OnCreated(); }
    public OnDestroy(): void { if (IsServer()) unregisterBarrier(this.GetParent(), "evo_stalkers_coat"); }
    public OnIntervalThink(): void { if (IsServer()) this.invisible = GameRules.GetDOTATime(false, false) >= (this.revealUntil ?? 0); }
    public CheckState(): Partial<Record<ModifierState, boolean>> { return this.invisible ? { [dotaModifierState("MODIFIER_STATE_INVISIBLE")]: true } : {}; }
    public DeclareFunctions(): ModifierFunction[] { return df(["MODIFIER_PROPERTY_MOVESPEED_BONUS_CONSTANT", "MODIFIER_PROPERTY_INVISIBILITY_LEVEL", "MODIFIER_PROPERTY_INCOMING_DAMAGE_CONSTANT", "MODIFIER_EVENT_ON_ATTACK", "MODIFIER_EVENT_ON_ABILITY_EXECUTED"]); }
    public GetModifierMoveSpeedBonus_Constant(): number { return this.activeMs ?? 30; }
    public GetModifierInvisibilityLevel(): number { return this.invisible ? 1 : 0; }
    public GetModifierIncomingDamageConstant(event: ModifierAttackEvent): number {
        if (IsClient()) return event.report_max ? (this.maxBarrier ?? 400) : this.GetStackCount();
        if (!IsServer() || (this.remaining ?? 0) <= 0 || event.damage <= 0) return 0;
        return -this.drainBarrier(Math.ceil(event.damage));
    }
    private revealBriefly(): void { this.revealUntil = GameRules.GetDOTATime(false, false) + (this.fadeDelay ?? 0.4); this.invisible = false; }
    public OnAttack(params: ModifierAttackEvent): void { if (IsServer() && params.attacker === this.GetParent()) this.revealBriefly(); }
    public OnAbilityExecuted(params: ModifierAbilityEvent): void {
        if (IsServer() && params.unit === this.GetParent() && (!params.ability || params.ability.GetAbilityName() !== "item_evo_stalkers_coat")) this.revealBriefly();
    }
}

@registerModifier("modifier_evo_stalkers_coat_instinct")
export class modifier_evo_stalkers_coat_instinct extends T4MoveSpeedBuffBase {
    protected msCfg(): [string, number, number] { return ["kill_ms_pct", 20, 1]; }
    public IsDebuff(): boolean { return false; }
    public GetTexture(): string { return "item_stalker_coat"; }
}

@registerItem("item_evo_renegra")
export class item_evo_renegra extends BaseItem {
    public GetIntrinsicModifierName(): string { return "modifier_evo_renegra_passive"; }
    public OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        const target = this.GetCursorTarget();
        if (!isValidUnit(caster) || !isValidUnit(target)) return;
        caster.EmitSound("DOTA_Item.RodOfAtos.Cast");
        ProjectileManager.CreateTrackingProjectile({
            Target: target, Source: caster, Ability: this,
            EffectName: "particles/items2_fx/rod_of_atos_attack.vpcf",
            iMoveSpeed: this.GetSpecialValueFor("projectile_speed"), bDodgeable: true, bProvidesVision: false,
        });
    }
    public OnProjectileHit(target: CDOTA_BaseNPC | undefined, _location: Vector): boolean {
        if (!IsServer()) return true;
        const caster = this.GetCaster();
        if (!isValidUnit(caster) || !isValidUnit(target) || !target.IsAlive() || target.TriggerSpellAbsorb(this)) return true;
        target.EmitSound("DOTA_Item.RodOfAtos.Target");
        target.AddNewModifier(caster, this, "modifier_evo_renegra_root", { duration: this.GetSpecialValueFor("root_duration") });
        target.AddNewModifier(caster, this, "modifier_evo_renegra_leash", { duration: this.GetSpecialValueFor("leash_duration") });
        return true;
    }
}

@registerModifier("modifier_evo_renegra_passive")
export class modifier_evo_renegra_passive extends T4PassiveBase {
    public IsHidden(): boolean { return true; }
    protected defs(): Record<string, number> { return { bonus_health: 475, bonus_mana: 225, bonus_intellect: 18, bonus_strength: 6, bonus_agility: 6 }; }
    public DeclareFunctions(): ModifierFunction[] { return df(["MODIFIER_PROPERTY_HEALTH_BONUS", "MODIFIER_PROPERTY_MANA_BONUS", "MODIFIER_PROPERTY_STATS_INTELLECT_BONUS", "MODIFIER_PROPERTY_STATS_STRENGTH_BONUS", "MODIFIER_PROPERTY_STATS_AGILITY_BONUS"]); }
}

@registerModifier("modifier_evo_renegra_root")
export class modifier_evo_renegra_root extends T4StateDebuffBase {
    public IsPurgable(): boolean { return true; }
    public GetEffectName(): string { return "particles/items2_fx/rod_of_atos_debuff.vpcf"; }
    public CheckState(): Partial<Record<ModifierState, boolean>> { return { [dotaModifierState("MODIFIER_STATE_ROOTED")]: true }; }
}
@registerModifier("modifier_evo_renegra_leash")
export class modifier_evo_renegra_leash extends T4StateDebuffBase {
    public IsPurgable(): boolean { return false; } public IsPurgeException(): boolean { return true; }
    public GetEffectName(): string { return "particles/items2_fx/rod_of_atos_debuff_sticky.vpcf"; }
    public CheckState(): Partial<Record<ModifierState, boolean>> { return { [dotaModifierState("MODIFIER_STATE_TETHERED")]: true }; }
}
@registerItem("item_evo_bladedancer")
export class item_evo_bladedancer extends BaseItem { public GetIntrinsicModifierName(): string { return "modifier_evo_bladedancer_passive"; } }
@registerModifier("modifier_evo_bladedancer_passive")
export class modifier_evo_bladedancer_passive extends T4PassiveBase {
    public IsHidden(): boolean { return true; }
    protected defs(): Record<string, number> { return { bonus_strength: 16, bonus_attack_speed: 65, bonus_damage: 24, status_resistance: 15, slow_resistance: 15, hp_regen_amp: 20, bleed_duration: 4 }; }
    public DeclareFunctions(): ModifierFunction[] { return df(["MODIFIER_PROPERTY_STATS_STRENGTH_BONUS", "MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT", "MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE", "MODIFIER_PROPERTY_STATUS_RESISTANCE_STACKING", "MODIFIER_PROPERTY_SLOW_RESISTANCE_STACKING", "MODIFIER_PROPERTY_HP_REGEN_AMPLIFY_PERCENTAGE", "MODIFIER_PROPERTY_LIFESTEAL_AMPLIFY_PERCENTAGE", "MODIFIER_EVENT_ON_ATTACK_LANDED"]); }
    public OnAttackLanded(params: ModifierAttackEvent): void {
        if (!IsServer()) return;
        const ab = this.GetAbility();
        if (isPrimaryCopy(this.GetParent(), ab) && ab && !ab.IsNull() && isValidAttackHit(this.GetParent(), params, true)) params.target.AddNewModifier(this.GetParent(), ab, "modifier_evo_bladedancer_bleed", { duration: this.val("bleed_duration", 4) });
    }
}
@registerModifier("modifier_evo_bladedancer_bleed")
export class modifier_evo_bladedancer_bleed extends T4DotDebuffBase {
    private maxStacks!: number; private baseDps!: number; private maxHpPct!: number;
    public GetTexture(): string { return "item_blaze_lance"; }
    public GetEffectName(): string { return "particles/items2_fx/blood_grenade_debuff.vpcf"; }
    protected loadDot(refresh: boolean): void {
        const ab = this.GetAbility();
        this.maxStacks = readVal(ab, "bleed_max_stacks", 4); this.baseDps = readVal(ab, "bleed_base_dps", 20);
        this.maxHpPct = readVal(ab, "bleed_max_hp_pct", 0.5); this.tickInterval = readVal(ab, "bleed_tick_interval", 0.5);
        if (IsServer()) this.SetStackCount(refresh ? Math.min(this.maxStacks, this.GetStackCount() + 1) : 1);
    }
    private dpsFor(p: CDOTA_BaseNPC): number { return ((this.baseDps ?? 20) + p.GetMaxHealth() * ((this.maxHpPct ?? 0.5) / 100)) * Math.max(1, this.GetStackCount()); }
    protected tickSpec(parent: CDOTA_BaseNPC): [number, DamageTypes] { return [this.dpsFor(parent) * (this.tickInterval ?? 0.5), DamageTypes.PHYSICAL]; }
    public DeclareFunctions(): ModifierFunction[] { return df(["MODIFIER_PROPERTY_TOOLTIP"]); }
    public OnTooltip(): number { const p = this.GetParent(); return p && !p.IsNull() ? Math.round(this.dpsFor(p)) : 0; }
}
