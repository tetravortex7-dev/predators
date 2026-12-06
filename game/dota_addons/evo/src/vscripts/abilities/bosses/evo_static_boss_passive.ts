import {
    BaseAbility,
    BaseModifier,
    dotaModifierFunction,
    dotaModifierState,
    registerAbility,
    registerModifier,
} from "../../lib/dota_ts_adapter";

LinkLuaModifier(
    "modifier_evo_static_boss_passive",
    "abilities/bosses/evo_static_boss_passive",
    LuaModifierMotionType.NONE
);

@registerAbility("evo_static_boss_passive")
export class evo_static_boss_passive extends BaseAbility {
    public GetIntrinsicModifierName(): string {
        return "modifier_evo_static_boss_passive";
    }
}

@registerModifier("modifier_evo_static_boss_passive")
export class modifier_evo_static_boss_passive extends BaseModifier {
    private trueSightRadius: number = 1000;
    private statusResistance: number = 35;

    public IsHidden(): boolean {
        return true;
    }

    public IsPurgable(): boolean {
        return false;
    }

    public OnCreated(): void {
        this.OnRefresh();
    }

    public OnRefresh(): void {
        const ability = this.GetAbility();
        this.trueSightRadius = ability && !ability.IsNull() ? ability.GetSpecialValueFor("true_sight_radius") : 1000;
        this.statusResistance = ability && !ability.IsNull() ? ability.GetSpecialValueFor("status_resistance") : 35;
    }

    public CheckState(): Partial<Record<ModifierState, boolean>> {
        return {
            [dotaModifierState("MODIFIER_STATE_CANNOT_MISS")]: true,
            [dotaModifierState("MODIFIER_STATE_FLYING_FOR_PATHING_PURPOSES_ONLY")]: true,
            [dotaModifierState("MODIFIER_STATE_UNSLOWABLE")]: true,
        };
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [dotaModifierFunction("MODIFIER_PROPERTY_STATUS_RESISTANCE_STACKING")];
    }

    public GetModifierStatusResistanceStacking(): number {
        return this.statusResistance ?? 35;
    }

    public IsAura(): boolean {
        return true;
    }

    public GetAuraRadius(): number {
        return this.trueSightRadius ?? 1000;
    }

    public GetModifierAura(): string {
        return "modifier_truesight";
    }

    public GetAuraSearchTeam(): UnitTargetTeam {
        return UnitTargetTeam.ENEMY;
    }

    public GetAuraSearchType(): UnitTargetType {
        return UnitTargetType.HERO + UnitTargetType.BASIC + UnitTargetType.OTHER;
    }

    public GetAuraSearchFlags(): UnitTargetFlags {
        return UnitTargetFlags.MAGIC_IMMUNE_ENEMIES + UnitTargetFlags.INVULNERABLE;
    }

    public GetAuraDuration(): number {
        return 0.5;
    }
}
