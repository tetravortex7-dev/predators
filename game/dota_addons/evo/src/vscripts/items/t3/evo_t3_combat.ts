import { BaseItem, BaseModifier, dotaModifierFunction, dotaModifierState, registerItem, registerModifier } from "../../lib/dota_ts_adapter";
import { applyBonusBarrierDamage, isHeroOrBoss, isValidUnit, isWardOrBioTurret, registerBarrier, unregisterBarrier } from "../item_helpers";

const SCRIPT_PATH = "items/t3/evo_t3_combat";
const LINKED_MODIFIERS = [
    "modifier_evo_shieldbreaker_passive", "modifier_evo_cursed_gloves_passive", "modifier_evo_cursed_gloves_debuff",
    "modifier_evo_dark_bashilium_passive", "modifier_evo_dark_bashilium_stun", "modifier_evo_qanaghat_passive",
    "modifier_evo_qanaghat_active", "modifier_evo_bijou_passive", "modifier_evo_bijou_barrier", "modifier_evo_arc_wand_passive",
];
for (const modName of LINKED_MODIFIERS) {
    LinkLuaModifier(modName, SCRIPT_PATH, LuaModifierMotionType.NONE);
}

function readSpecial(ab: CDOTABaseAbility | undefined, key: string, fallback: number): number {
    return ab && !ab.IsNull() ? ab.GetSpecialValueFor(key) : fallback;
}

function isPrimaryCopy(unit: CDOTA_BaseNPC, ab: CDOTABaseAbility | undefined): boolean {
    if (!ab || ab.IsNull() || !IsValidEntity(ab)) return false;
    const itemName = ab.GetAbilityName();
    for (let slot = 0; slot <= 5; slot++) {
        const slotItem = unit.GetItemInSlot(slot);
        if (slotItem && !slotItem.IsNull() && IsValidEntity(slotItem) && slotItem.GetAbilityName() === itemName) return slotItem === ab;
    }
    return false;
}

function isValidCombatTarget(parent: CDOTA_BaseNPC, target: CBaseEntity | undefined): target is CDOTA_BaseNPC {
    return isValidUnit(target) && target.IsAlive() && !target.IsBuilding() && !target.IsOther() && target.GetTeamNumber() !== parent.GetTeamNumber();
}

function spawnLifestealFx(unit: CDOTA_BaseNPC): void {
    const fx = ParticleManager.CreateParticle("particles/generic_gameplay/generic_lifesteal.vpcf", ParticleAttachment.ABSORIGIN_FOLLOW, unit);
    ParticleManager.ReleaseParticleIndex(fx);
}

class EvoCombatPassiveBase extends BaseModifier {
    IsPurgable(): boolean { return false; }
    RemoveOnDeath(): boolean { return false; }
    GetAttributes(): ModifierAttribute { return ModifierAttribute.MULTIPLE; }
    OnCreated(): void { this.initValues(); }
    OnRefresh(): void { this.initValues(); }
    protected initValues(): void {}
}

@registerItem("item_evo_shieldbreaker")
export class item_evo_shieldbreaker extends BaseItem {
    GetIntrinsicModifierName(): string { return "modifier_evo_shieldbreaker_passive"; }
}

@registerModifier("modifier_evo_shieldbreaker_passive")
export class modifier_evo_shieldbreaker_passive extends EvoCombatPassiveBase {
    private bonusDamage!: number;
    private bonusStrength!: number;
    private shatterMeleePct!: number;
    private shatterRangedPct!: number;
    private shatterCreepCap!: number;
    private barrierBonusPct!: number;

    IsHidden(): boolean { return true; }
    protected initValues(): void {
        const ab = this.GetAbility();
        this.bonusDamage = readSpecial(ab, "bonus_damage", 30);
        this.bonusStrength = readSpecial(ab, "bonus_strength", 12);
        this.shatterMeleePct = readSpecial(ab, "shatter_melee_pct", 4);
        this.shatterRangedPct = readSpecial(ab, "shatter_ranged_pct", 2.5);
        this.shatterCreepCap = readSpecial(ab, "shatter_creep_cap", 60);
        this.barrierBonusPct = readSpecial(ab, "barrier_bonus_pct", 60);
    }
    DeclareFunctions(): ModifierFunction[] {
        return [dotaModifierFunction("MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE"), dotaModifierFunction("MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"), dotaModifierFunction("MODIFIER_EVENT_ON_ATTACK_LANDED")];
    }
    GetModifierPreAttack_BonusDamage(): number { return this.bonusDamage ?? 30; }
    GetModifierBonusStats_Strength(): number { return this.bonusStrength ?? 12; }
    OnAttackLanded(event: ModifierAttackEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const ab = this.GetAbility();
        if (!isValidUnit(parent) || event.attacker !== parent || parent.IsIllusion() || isWardOrBioTurret(parent)) return;
        if (!ab || ab.IsNull() || !isPrimaryCopy(parent, ab) || !isValidCombatTarget(parent, event.target)) return;
        const pct = parent.IsRangedAttacker() ? (this.shatterRangedPct ?? 2.5) : (this.shatterMeleePct ?? 4);
        let shatterDmg = event.target.GetHealth() * (pct / 100);
        if (!event.target.IsRealHero()) shatterDmg = Math.min(shatterDmg, this.shatterCreepCap ?? 60);
        const totalDmg = (event.damage > 0 ? event.damage : (event.original_damage ?? 0)) + Math.max(0, shatterDmg);
        if (totalDmg > 0) applyBonusBarrierDamage(event.target, totalDmg * ((this.barrierBonusPct ?? 60) / 100), "any");
        if (shatterDmg > 0) ApplyDamage({ victim: event.target, attacker: parent, ability: ab, damage: shatterDmg, damage_type: DamageTypes.PHYSICAL });
    }
}

@registerItem("item_evo_cursed_gloves")
export class item_evo_cursed_gloves extends BaseItem {
    GetIntrinsicModifierName(): string { return "modifier_evo_cursed_gloves_passive"; }
}

@registerModifier("modifier_evo_cursed_gloves_passive")
export class modifier_evo_cursed_gloves_passive extends EvoCombatPassiveBase {
    private bonusAttackSpeed!: number;
    private bonusDamage!: number;
    private bonusIntellect!: number;
    private bonusManaRegen!: number;
    private curseDuration!: number;

    IsHidden(): boolean { return true; }
    protected initValues(): void {
        const ab = this.GetAbility();
        this.bonusAttackSpeed = readSpecial(ab, "bonus_attack_speed", 50);
        this.bonusDamage = readSpecial(ab, "bonus_damage", 15);
        this.bonusIntellect = readSpecial(ab, "bonus_intellect", 12);
        this.bonusManaRegen = readSpecial(ab, "bonus_mana_regen", 1.5);
        this.curseDuration = readSpecial(ab, "curse_duration", 3.5);
    }
    DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT"), dotaModifierFunction("MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE"),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"), dotaModifierFunction("MODIFIER_PROPERTY_MANA_REGEN_CONSTANT"),
            dotaModifierFunction("MODIFIER_EVENT_ON_ATTACK_LANDED"),
        ];
    }
    GetModifierAttackSpeedBonus_Constant(): number { return this.bonusAttackSpeed ?? 50; }
    GetModifierPreAttack_BonusDamage(): number { return this.bonusDamage ?? 15; }
    GetModifierBonusStats_Intellect(): number { return this.bonusIntellect ?? 12; }
    GetModifierConstantManaRegen(): number { return this.bonusManaRegen ?? 1.5; }
    OnAttackLanded(event: ModifierAttackEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const ab = this.GetAbility();
        if (!isValidUnit(parent) || event.attacker !== parent || isWardOrBioTurret(parent)) return;
        if (!ab || ab.IsNull() || !isPrimaryCopy(parent, ab) || !isValidCombatTarget(parent, event.target)) return;
        event.target.AddNewModifier(parent, ab, "modifier_evo_cursed_gloves_debuff", { duration: this.curseDuration ?? 3.5 });
    }
}

@registerModifier("modifier_evo_cursed_gloves_debuff")
export class modifier_evo_cursed_gloves_debuff extends BaseModifier {
    private manacostIncreasePct!: number;
    private castSpeedSlowPct!: number;

    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return true; }
    IsPurgable(): boolean { return true; }
    GetTexture(): string { return "item_cursed_gloves"; }
    OnCreated(): void { this.initValues(); }
    OnRefresh(): void { this.initValues(); }
    private initValues(): void {
        const ab = this.GetAbility();
        this.manacostIncreasePct = readSpecial(ab, "manacost_increase_pct", 25);
        this.castSpeedSlowPct = readSpecial(ab, "cast_speed_slow_pct", 25);
    }
    DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_MANACOST_PERCENTAGE_STACKING"), dotaModifierFunction("MODIFIER_PROPERTY_CASTTIME_PERCENTAGE"),
            dotaModifierFunction("MODIFIER_PROPERTY_TOOLTIP"),
        ];
    }
    GetModifierPercentageManacostStacking(): number { return -(this.manacostIncreasePct ?? 25); }
    GetModifierPercentageCasttime(): number { return -(this.castSpeedSlowPct ?? 25); }
    OnTooltip(): number { return this.manacostIncreasePct ?? 25; }
}

@registerItem("item_evo_dark_bashilium")
export class item_evo_dark_bashilium extends BaseItem {
    GetIntrinsicModifierName(): string { return "modifier_evo_dark_bashilium_passive"; }
}

@registerModifier("modifier_evo_dark_bashilium_passive")
export class modifier_evo_dark_bashilium_passive extends EvoCombatPassiveBase {
    private bonusStrength!: number;
    private bonusDamage!: number;
    private bonusManaRegen!: number;
    private bashChanceMelee!: number;
    private bashChanceRanged!: number;
    private bashDuration!: number;
    private bashDamage!: number;
    private bashCooldown!: number;

    IsHidden(): boolean { return true; }
    protected initValues(): void {
        const ab = this.GetAbility();
        this.bonusStrength = readSpecial(ab, "bonus_strength", 16);
        this.bonusDamage = readSpecial(ab, "bonus_damage", 34);
        this.bonusManaRegen = readSpecial(ab, "bonus_mana_regen", 1.75);
        this.bashChanceMelee = readSpecial(ab, "bash_chance_melee", 25);
        this.bashChanceRanged = readSpecial(ab, "bash_chance_ranged", 10);
        this.bashDuration = readSpecial(ab, "bash_duration", 0.8);
        this.bashDamage = readSpecial(ab, "bash_damage", 120);
        this.bashCooldown = readSpecial(ab, "bash_cooldown", 2.3);
    }
    DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"), dotaModifierFunction("MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE"),
            dotaModifierFunction("MODIFIER_PROPERTY_MANA_REGEN_CONSTANT"), dotaModifierFunction("MODIFIER_EVENT_ON_ATTACK_LANDED"),
        ];
    }
    GetModifierBonusStats_Strength(): number { return this.bonusStrength ?? 16; }
    GetModifierPreAttack_BonusDamage(): number { return this.bonusDamage ?? 34; }
    GetModifierConstantManaRegen(): number { return this.bonusManaRegen ?? 1.75; }
    OnAttackLanded(event: ModifierAttackEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const ab = this.GetAbility();
        if (!isValidUnit(parent) || event.attacker !== parent || parent.IsIllusion() || isWardOrBioTurret(parent)) return;
        if (parent.HasItemInInventory("item_basher") || parent.HasItemInInventory("item_abyssal_blade")) return;
        if (!ab || ab.IsNull() || !isPrimaryCopy(parent, ab) || !ab.IsCooldownReady() || !isValidCombatTarget(parent, event.target)) return;
        const chance = parent.IsRangedAttacker() ? (this.bashChanceRanged ?? 10) : (this.bashChanceMelee ?? 25);
        if (!RollPercentage(chance)) return;
        ab.StartCooldown(this.bashCooldown ?? 2.3);
        event.target.EmitSound("DOTA_Item.SkullBasher");
        const stunDur = (this.bashDuration ?? 0.8) * (1 - event.target.GetStatusResistance());
        event.target.AddNewModifier(parent, ab, "modifier_evo_dark_bashilium_stun", { duration: stunDur });
        ApplyDamage({ victim: event.target, attacker: parent, ability: ab, damage: this.bashDamage ?? 120, damage_type: DamageTypes.PHYSICAL });
    }
}

@registerModifier("modifier_evo_dark_bashilium_stun")
export class modifier_evo_dark_bashilium_stun extends BaseModifier {
    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return true; }
    IsStunDebuff(): boolean { return true; }
    IsPurgable(): boolean { return false; }
    IsPurgeException(): boolean { return true; }
    GetTexture(): string { return "item_dark_bashilium"; }
    GetEffectName(): string { return "particles/generic_gameplay/generic_stunned.vpcf"; }
    GetEffectAttachType(): ParticleAttachment { return ParticleAttachment.OVERHEAD_FOLLOW; }
    CheckState(): Partial<Record<ModifierState, boolean>> { return { [dotaModifierState("MODIFIER_STATE_STUNNED")]: true }; }
    DeclareFunctions(): ModifierFunction[] { return [dotaModifierFunction("MODIFIER_PROPERTY_OVERRIDE_ANIMATION")]; }
    GetOverrideAnimation(): GameActivity { return GameActivity.DOTA_DISABLED; }
}

@registerItem("item_evo_qanaghat")
export class item_evo_qanaghat extends BaseItem {
    GetIntrinsicModifierName(): string { return "modifier_evo_qanaghat_passive"; }
    OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        if (!isValidUnit(caster)) return;
        caster.AddNewModifier(caster, this, "modifier_evo_qanaghat_active", { duration: this.GetSpecialValueFor("active_duration") });
        caster.EmitSound("DOTA_Item.PhaseBoots.Activate");
    }
}

@registerModifier("modifier_evo_qanaghat_passive")
export class modifier_evo_qanaghat_passive extends EvoCombatPassiveBase {
    private bonusAgility!: number;
    private bonusAll!: number;
    private bonusEvasion!: number;
    private bonusMoveSpeed!: number;

    IsHidden(): boolean { return true; }
    protected initValues(): void {
        const ab = this.GetAbility();
        this.bonusAgility = readSpecial(ab, "bonus_agility", 18);
        this.bonusAll = readSpecial(ab, "bonus_all_stats", 4);
        this.bonusEvasion = readSpecial(ab, "bonus_evasion", 20);
        this.bonusMoveSpeed = readSpecial(ab, "bonus_move_speed", 20);
    }
    DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"), dotaModifierFunction("MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"), dotaModifierFunction("MODIFIER_PROPERTY_EVASION_CONSTANT"),
            dotaModifierFunction("MODIFIER_PROPERTY_MOVESPEED_BONUS_CONSTANT"),
        ];
    }
    GetModifierBonusStats_Strength(): number { return this.bonusAll ?? 4; }
    GetModifierBonusStats_Agility(): number { return (this.bonusAgility ?? 18) + (this.bonusAll ?? 4); }
    GetModifierBonusStats_Intellect(): number { return this.bonusAll ?? 4; }
    GetModifierEvasion_Constant(): number { return this.bonusEvasion ?? 20; }
    GetModifierMoveSpeedBonus_Constant(): number { return this.bonusMoveSpeed ?? 20; }
}

@registerModifier("modifier_evo_qanaghat_active")
export class modifier_evo_qanaghat_active extends BaseModifier {
    private bonusMsPct!: number;
    private extendDuration!: number;
    private extended!: boolean;

    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return false; }
    IsPurgable(): boolean { return true; }
    GetTexture(): string { return "item_evasion_wings"; }
    OnCreated(): void { this.initValues(); }
    OnRefresh(): void { this.initValues(); }
    private initValues(): void {
        const ab = this.GetAbility();
        this.bonusMsPct = readSpecial(ab, "active_movespeed_pct", 25);
        this.extendDuration = readSpecial(ab, "evade_extend_duration", 1.0);
        this.extended = false;
    }
    CheckState(): Partial<Record<ModifierState, boolean>> { return { [dotaModifierState("MODIFIER_STATE_NO_UNIT_COLLISION")]: true }; }
    DeclareFunctions(): ModifierFunction[] {
        return [dotaModifierFunction("MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE"), dotaModifierFunction("MODIFIER_EVENT_ON_ATTACK_FAIL")];
    }
    GetModifierMoveSpeedBonus_Percentage(): number { return this.bonusMsPct ?? 25; }
    OnAttackFail(event: ModifierAttackEvent): void {
        if (!IsServer() || this.extended) return;
        const parent = this.GetParent();
        if (!isValidUnit(parent) || event.target !== parent) return;
        const attacker = event.attacker;
        if (!isValidUnit(attacker) || !attacker.IsRealHero() || attacker.GetTeamNumber() === parent.GetTeamNumber()) return;
        const failType = event.fail_type as number | undefined;
        if (failType !== undefined && (failType <= 0 || failType > 3)) return;
        this.extended = true;
        this.SetDuration(this.GetRemainingTime() + (this.extendDuration ?? 1.0), true);
    }
}

@registerItem("item_evo_bijou")
export class item_evo_bijou extends BaseItem {
    GetIntrinsicModifierName(): string { return "modifier_evo_bijou_passive"; }
}

@registerModifier("modifier_evo_bijou_passive")
export class modifier_evo_bijou_passive extends EvoCombatPassiveBase {
    private bonusHealth!: number;
    private bonusAll!: number;
    private lifestealPct!: number;
    private lifestealCreepsPct!: number;
    private barrierDuration!: number;

    IsHidden(): boolean { return true; }
    protected initValues(): void {
        const ab = this.GetAbility();
        this.bonusHealth = readSpecial(ab, "bonus_health", 250);
        this.bonusAll = readSpecial(ab, "bonus_all_stats", 8);
        this.lifestealPct = readSpecial(ab, "lifesteal_pct", 20);
        this.lifestealCreepsPct = readSpecial(ab, "lifesteal_creeps_pct", 50);
        this.barrierDuration = readSpecial(ab, "barrier_duration", 6);
    }
    DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_HEALTH_BONUS"), dotaModifierFunction("MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_AGILITY_BONUS"), dotaModifierFunction("MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
            dotaModifierFunction("MODIFIER_EVENT_ON_TAKEDAMAGE"),
        ];
    }
    GetModifierHealthBonus(): number { return this.bonusHealth ?? 250; }
    GetModifierBonusStats_Strength(): number { return this.bonusAll ?? 8; }
    GetModifierBonusStats_Agility(): number { return this.bonusAll ?? 8; }
    GetModifierBonusStats_Intellect(): number { return this.bonusAll ?? 8; }
    OnTakeDamage(params: ModifierInstanceEvent): void {
        if (!IsServer() || (params.damage_flags & DamageFlag.REFLECTION) !== 0) return;
        const parent = this.GetParent();
        const ab = this.GetAbility();
        if (!isValidUnit(parent) || params.attacker !== parent || parent.IsIllusion() || isWardOrBioTurret(parent)) return;
        if (!ab || ab.IsNull() || !isPrimaryCopy(parent, ab) || params.damage_category !== DamageCategory.ATTACK || params.damage <= 0) return;
        const target = params.unit;
        if (!isValidUnit(target) || target.IsBuilding() || target.IsOther() || target.GetTeamNumber() === parent.GetTeamNumber()) return;
        const isCreep = target.IsCreep() && !isHeroOrBoss(target);
        const pct = (this.lifestealPct ?? 20) * (isCreep ? (this.lifestealCreepsPct ?? 50) / 100 : 1);
        const healAmount = params.damage * (pct / 100);
        if (healAmount <= 0) return;
        const overheal = Math.max(0, healAmount - Math.max(0, parent.GetMaxHealth() - parent.GetHealth()));
        parent.Heal(healAmount, ab);
        spawnLifestealFx(parent);
        if (overheal > 0 && parent.IsAlive()) {
            parent.AddNewModifier(parent, ab, "modifier_evo_bijou_barrier", { duration: this.barrierDuration ?? 6, add_amount: overheal });
        }
    }
}

@registerModifier("modifier_evo_bijou_barrier")
export class modifier_evo_bijou_barrier extends BaseModifier {
    private maxBarrier!: number;
    private remaining!: number;

    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return false; }
    IsPurgable(): boolean { return true; }
    GetTexture(): string { return "item_amulet_of_life"; }
    OnCreated(params: { add_amount?: number }): void { this.initBarrier(params, true); }
    OnRefresh(params: { add_amount?: number }): void { this.initBarrier(params, false); }
    private initBarrier(params: { add_amount?: number }, isNew: boolean): void {
        const parent = this.GetParent();
        const maxPct = readSpecial(this.GetAbility(), "max_barrier_pct", 20);
        this.maxBarrier = isValidUnit(parent) ? Math.max(1, Math.floor(parent.GetMaxHealth() * (maxPct / 100))) : 0;
        if (!IsServer() || !isValidUnit(parent)) return;
        this.remaining = Math.min(this.maxBarrier, (isNew ? 0 : (this.remaining ?? 0)) + Math.max(0, params?.add_amount ?? 0));
        if (this.remaining <= 0) { this.Destroy(); return; }
        this.SetStackCount(Math.ceil(this.remaining));
        if (isNew) {
            registerBarrier(parent, "evo_bijou", {
                kind: "universal",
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
    }
    OnDestroy(): void { if (IsServer()) unregisterBarrier(this.GetParent(), "evo_bijou"); }
    DeclareFunctions(): ModifierFunction[] { return [dotaModifierFunction("MODIFIER_PROPERTY_INCOMING_DAMAGE_CONSTANT")]; }
    GetModifierIncomingDamageConstant(event: ModifierAttackEvent): number {
        if (IsClient()) return event.report_max ? (this.maxBarrier ?? 0) : this.GetStackCount();
        if (!IsServer() || this.remaining <= 0 || event.damage <= 0) return 0;
        const blocked = Math.min(this.remaining, Math.ceil(event.damage));
        this.remaining = Math.max(0, this.remaining - blocked);
        this.SetStackCount(Math.ceil(this.remaining));
        if (this.remaining <= 0) this.Destroy();
        return -blocked;
    }
}

@registerItem("item_evo_arc_wand")
export class item_evo_arc_wand extends BaseItem {
    GetIntrinsicModifierName(): string { return "modifier_evo_arc_wand_passive"; }
}

@registerModifier("modifier_evo_arc_wand_passive")
export class modifier_evo_arc_wand_passive extends EvoCombatPassiveBase {
    private bonusAll!: number;
    private lifestealPct!: number;
    private lifestealCreepsPct!: number;
    private spellLifestealPct!: number;
    private crimsonHpThreshold!: number;
    private crimsonAmpPct!: number;
    private lastFxTime!: number;

    IsHidden(): boolean { return true; }
    protected initValues(): void {
        const ab = this.GetAbility();
        this.bonusAll = readSpecial(ab, "bonus_all_stats", 12);
        this.lifestealPct = readSpecial(ab, "lifesteal_pct", 18);
        this.lifestealCreepsPct = readSpecial(ab, "lifesteal_creeps_pct", 50);
        this.spellLifestealPct = readSpecial(ab, "spell_lifesteal_pct", 18);
        this.crimsonHpThreshold = readSpecial(ab, "crimson_hp_threshold", 45);
        this.crimsonAmpPct = readSpecial(ab, "crimson_lifesteal_amp_pct", 25);
        this.lastFxTime = this.lastFxTime ?? -1;
    }
    DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"), dotaModifierFunction("MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"), dotaModifierFunction("MODIFIER_EVENT_ON_TAKEDAMAGE"),
        ];
    }
    GetModifierBonusStats_Strength(): number { return this.bonusAll ?? 12; }
    GetModifierBonusStats_Agility(): number { return this.bonusAll ?? 12; }
    GetModifierBonusStats_Intellect(): number { return this.bonusAll ?? 12; }
    OnTakeDamage(params: ModifierInstanceEvent): void {
        if (!IsServer() || (params.damage_flags & DamageFlag.REFLECTION) !== 0) return;
        const parent = this.GetParent();
        const ab = this.GetAbility();
        if (!isValidUnit(parent) || params.attacker !== parent || parent.IsIllusion() || isWardOrBioTurret(parent)) return;
        if (!ab || ab.IsNull() || !isPrimaryCopy(parent, ab) || params.damage <= 0) return;
        const target = params.unit;
        if (!isValidUnit(target) || target.IsBuilding() || target.IsOther() || target.GetTeamNumber() === parent.GetTeamNumber()) return;
        let pct = 0;
        if (params.damage_category === DamageCategory.ATTACK) {
            const isCreep = target.IsCreep() && !isHeroOrBoss(target);
            pct = (this.lifestealPct ?? 18) * (isCreep ? (this.lifestealCreepsPct ?? 50) / 100 : 1);
        } else if (params.inflictor !== undefined && !params.inflictor.IsNull() && (params.damage_flags & (DamageFlag.NO_SPELL_LIFESTEAL | DamageFlag.HPLOSS)) === 0) {
            pct = this.spellLifestealPct ?? 18;
        } else {
            return;
        }
        if (target.IsRealHero() && target.GetHealthPercent() < (this.crimsonHpThreshold ?? 45)) {
            pct *= 1 + (this.crimsonAmpPct ?? 25) / 100;
        }
        const heal = params.damage * (pct / 100);
        if (heal <= 0) return;
        parent.Heal(heal, ab);
        const now = GameRules.GetDOTATime(false, false);
        if (now - (this.lastFxTime ?? -1) >= 0.2) {
            this.lastFxTime = now;
            spawnLifestealFx(parent);
        }
    }
}
