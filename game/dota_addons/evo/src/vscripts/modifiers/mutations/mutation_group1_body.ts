import { BaseModifier, dotaModifierFunction, registerModifier } from "../../lib/dota_ts_adapter";

const GROUP1_SCRIPT = "modifiers/mutations/mutation_group1_body";

export const GROUP1_MUTATION_MODIFIERS: readonly string[] = [
    "modifier_evo_mut_blood_metabolism",
    "modifier_evo_mut_glass_predator",
    "modifier_evo_mut_colossus",
    "modifier_evo_mut_feral_grip",
];

export function linkGroup1MutationModifiers(): void {
    for (const modName of GROUP1_MUTATION_MODIFIERS) {
        LinkLuaModifier(modName, GROUP1_SCRIPT, LuaModifierMotionType.NONE);
    }
}

class BasePermanentMutationModifier extends BaseModifier {
    public IsHidden(): boolean {
        return false;
    }

    public IsDebuff(): boolean {
        return false;
    }

    public IsPurgable(): boolean {
        return false;
    }

    public RemoveOnDeath(): boolean {
        return false;
    }

    public GetAttributes(): ModifierAttribute {
        return ModifierAttribute.PERMANENT;
    }
}

@registerModifier("modifier_evo_mut_blood_metabolism")
export class modifier_evo_mut_blood_metabolism extends BasePermanentMutationModifier {
    private spellLifestealPct!: number;
    private cdrPct!: number;

    public GetTexture(): string {
        return "bloodseeker_bloodrage";
    }

    public OnCreated(): void {
        this.spellLifestealPct = 25;
        this.cdrPct = 20;
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (parent && !parent.IsNull()) {
            parent.SetMana(0);
        }
    }

    public OnRefresh(): void {
        this.spellLifestealPct = 25;
        this.cdrPct = 20;
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_MANA_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_MANACOST_PERCENTAGE_STACKING"),
            dotaModifierFunction("MODIFIER_PROPERTY_COOLDOWN_PERCENTAGE"),
            dotaModifierFunction("MODIFIER_EVENT_ON_ABILITY_EXECUTED"),
            dotaModifierFunction("MODIFIER_EVENT_ON_TAKEDAMAGE"),
        ];
    }

    public GetModifierManaBonus(): number {
        return -99999;
    }

    public GetModifierPercentageManacostStacking(): number {
        return 100;
    }

    public GetModifierPercentageCooldown(): number {
        return this.cdrPct ?? 20;
    }

    public OnAbilityExecuted(event: ModifierAbilityEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!parent || parent.IsNull() || event.unit !== parent) return;
        const ability = event.ability;
        if (!ability || ability.IsNull() || ability.IsToggle()) return;

        const level = Math.max(0, ability.GetLevel() - 1);
        const baseManaCost = ability.GetLevelSpecialValueFor("mana_cost", level);
        const fallbackCost = ability.GetManaCost(level);
        const hpCost = Math.max(baseManaCost, fallbackCost);
        if (hpCost <= 0) return;

        const currentHp = parent.GetHealth();
        if (currentHp <= 1) return;
        const clampedCost = Math.min(hpCost, currentHp - 1);
        if (clampedCost <= 0) return;

        parent.ModifyHealth(currentHp - clampedCost, ability, false, 0);
    }

    public OnTakeDamage(event: ModifierInstanceEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!parent || parent.IsNull() || !parent.IsAlive()) return;
        if (event.attacker !== parent || event.unit === parent) return;
        if (event.damage <= 0 || event.damage_category !== DamageCategory.SPELL) return;
        if ((event.damage_flags & DamageFlag.REFLECTION) !== 0) return;
        if ((event.damage_flags & DamageFlag.NO_SPELL_LIFESTEAL) !== 0) return;

        const victim = event.unit;
        if (!victim || victim.IsNull() || victim.IsBuilding() || victim.IsOther()) return;

        const mult = victim.IsHero() ? 1.0 : 0.35;
        const heal = event.damage * ((this.spellLifestealPct ?? 25) / 100) * mult;
        if (heal <= 0) return;

        parent.Heal(heal, event.inflictor);
        const pfx = ParticleManager.CreateParticle(
            "particles/items3_fx/octarine_core_lifesteal.vpcf",
            ParticleAttachment.ABSORIGIN_FOLLOW,
            parent
        );
        ParticleManager.ReleaseParticleIndex(pfx);
    }
}

@registerModifier("modifier_evo_mut_glass_predator")
export class modifier_evo_mut_glass_predator extends BasePermanentMutationModifier {
    private hpPenaltyPct!: number;
    private dmgAmpPct!: number;
    private cdrPct!: number;

    public GetTexture(): string {
        return "phantom_assassin_coup_de_grace";
    }

    public OnCreated(): void {
        this.hpPenaltyPct = -40;
        this.dmgAmpPct = 45;
        this.cdrPct = 15;
    }

    public OnRefresh(): void {
        this.hpPenaltyPct = -40;
        this.dmgAmpPct = 45;
        this.cdrPct = 15;
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_EXTRA_HEALTH_PERCENTAGE"),
            dotaModifierFunction("MODIFIER_PROPERTY_TOTALDAMAGEOUTGOING_PERCENTAGE"),
            dotaModifierFunction("MODIFIER_PROPERTY_COOLDOWN_PERCENTAGE"),
        ];
    }

    public GetModifierExtraHealthPercentage(): number {
        return this.hpPenaltyPct ?? -40;
    }

    public GetModifierTotalDamageOutgoing_Percentage(): number {
        return this.dmgAmpPct ?? 45;
    }

    public GetModifierPercentageCooldown(): number {
        return this.cdrPct ?? 15;
    }
}

@registerModifier("modifier_evo_mut_colossus")
export class modifier_evo_mut_colossus extends BasePermanentMutationModifier {
    private scaleBonus!: number;
    private hpBonusPct!: number;
    private msPenaltyPct!: number;

    public GetTexture(): string {
        return "tiny_grow";
    }

    public OnCreated(): void {
        this.scaleBonus = 35;
        this.hpBonusPct = 35;
        this.msPenaltyPct = -10;
    }

    public OnRefresh(): void {
        this.scaleBonus = 35;
        this.hpBonusPct = 35;
        this.msPenaltyPct = -10;
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_MODEL_SCALE"),
            dotaModifierFunction("MODIFIER_PROPERTY_EXTRA_HEALTH_PERCENTAGE"),
            dotaModifierFunction("MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE"),
        ];
    }

    public GetModifierModelScale(): number {
        return this.scaleBonus ?? 35;
    }

    public GetModifierExtraHealthPercentage(): number {
        return this.hpBonusPct ?? 35;
    }

    public GetModifierMoveSpeedBonus_Percentage(): number {
        return this.msPenaltyPct ?? -10;
    }
}

@registerModifier("modifier_evo_mut_feral_grip")
export class modifier_evo_mut_feral_grip extends BasePermanentMutationModifier {
    private isRangedMode!: boolean;
    private rangeDelta!: number;

    public GetTexture(): string {
        return "ursa_fury_swipes";
    }

    public OnCreated(): void {
        this.computeMode();
    }

    public OnRefresh(): void {
        this.computeMode();
    }

    private computeMode(): void {
        const parent = this.GetParent();
        if (!parent || parent.IsNull()) {
            this.isRangedMode = false;
            this.rangeDelta = 140;
            return;
        }
        const ranged = parent.IsRangedAttacker();
        this.isRangedMode = ranged;
        if (ranged) {
            const baseRange = parent.GetBaseAttackRange();
            this.rangeDelta = Math.min(0, 175 - baseRange);
        } else {
            this.rangeDelta = 140;
        }
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_ATTACK_RANGE_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_BASEDAMAGEOUTGOING_PERCENTAGE"),
            dotaModifierFunction("MODIFIER_PROPERTY_EXTRA_HEALTH_PERCENTAGE"),
            dotaModifierFunction("MODIFIER_PROPERTY_MOVESPEED_BONUS_CONSTANT"),
            dotaModifierFunction("MODIFIER_EVENT_ON_TAKEDAMAGE"),
            dotaModifierFunction("MODIFIER_EVENT_ON_ATTACK_LANDED"),
        ];
    }

    public GetModifierAttackRangeBonus(): number {
        return this.rangeDelta ?? 0;
    }

    public GetModifierBaseDamageOutgoing_Percentage(): number {
        return this.isRangedMode ? 40 : 0;
    }

    public GetModifierExtraHealthPercentage(): number {
        return this.isRangedMode ? 35 : 0;
    }

    public GetModifierMoveSpeedBonus_Constant(): number {
        return this.isRangedMode ? 30 : 0;
    }

    public OnTakeDamage(event: ModifierInstanceEvent): void {
        if (!IsServer() || !this.isRangedMode) return;
        const parent = this.GetParent();
        if (!parent || parent.IsNull() || !parent.IsAlive()) return;
        if (event.attacker !== parent || event.unit === parent) return;
        if (event.damage <= 0 || event.damage_category !== DamageCategory.ATTACK) return;
        if ((event.damage_flags & DamageFlag.REFLECTION) !== 0) return;

        const victim = event.unit;
        if (!victim || victim.IsNull() || victim.IsBuilding() || victim.IsOther()) return;

        const heal = event.damage * 0.2;
        if (heal <= 0) return;
        parent.Heal(heal, undefined);
        const pfx = ParticleManager.CreateParticle(
            "particles/generic_gameplay/generic_lifesteal.vpcf",
            ParticleAttachment.ABSORIGIN_FOLLOW,
            parent
        );
        ParticleManager.ReleaseParticleIndex(pfx);
    }

    public OnAttackLanded(event: ModifierAttackEvent): void {
        if (!IsServer() || this.isRangedMode) return;
        const parent = this.GetParent();
        if (!parent || parent.IsNull() || event.attacker !== parent) return;
        if (parent.IsIllusion() || parent.PassivesDisabled()) return;

        const target = event.target;
        if (!target || target.IsNull() || target.IsBuilding() || target.GetTeamNumber() === parent.GetTeamNumber()) {
            return;
        }
        if (event.damage <= 0) return;

        DoCleaveAttack(
            parent,
            target,
            undefined,
            event.damage * 0.35,
            150,
            320,
            480,
            "particles/units/heroes/hero_sven/sven_spell_great_cleave.vpcf"
        );
    }
}
