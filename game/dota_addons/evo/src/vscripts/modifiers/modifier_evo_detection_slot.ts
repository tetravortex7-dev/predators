import { EVO_CONSTANTS } from "../data/game_constants";
import { BaseModifier, registerModifier } from "../lib/dota_ts_adapter";

const MODIFIER_SCRIPT_PATH = "modifiers/modifier_evo_detection_slot";

export function linkDetectionSlotModifiers(): void {
    LinkLuaModifier("modifier_evo_detection_gem_aura", MODIFIER_SCRIPT_PATH, LuaModifierMotionType.NONE);
    LinkLuaModifier("modifier_evo_detection_gem_reveal", MODIFIER_SCRIPT_PATH, LuaModifierMotionType.NONE);
}

@registerModifier("modifier_evo_detection_gem_aura")
export class modifier_evo_detection_gem_aura extends BaseModifier {
    IsHidden(): boolean {
        return false;
    }

    IsDebuff(): boolean {
        return false;
    }

    IsPurgable(): boolean {
        return false;
    }

    RemoveOnDeath(): boolean {
        return false;
    }

    GetTexture(): string {
        return "item_gem";
    }

    IsAura(): boolean {
        const parent = this.GetParent();
        return parent !== undefined && !parent.IsNull() && IsValidEntity(parent) && parent.IsAlive();
    }

    GetModifierAura(): string {
        return "modifier_truesight";
    }

    GetAuraRadius(): number {
        return EVO_CONSTANTS.DETECTION_GEM_AURA_RADIUS;
    }

    GetAuraSearchTeam(): UnitTargetTeam {
        return UnitTargetTeam.ENEMY;
    }

    GetAuraSearchType(): UnitTargetType {
        return (UnitTargetType.HERO + UnitTargetType.BASIC + UnitTargetType.OTHER) as UnitTargetType;
    }

    GetAuraSearchFlags(): UnitTargetFlags {
        return (UnitTargetFlags.MAGIC_IMMUNE_ENEMIES + UnitTargetFlags.INVULNERABLE) as UnitTargetFlags;
    }
}

@registerModifier("modifier_evo_detection_gem_reveal")
export class modifier_evo_detection_gem_reveal extends BaseModifier {
    private radius = 300;
    private pfx?: ParticleID;

    IsHidden(): boolean {
        return true;
    }

    IsPurgable(): boolean {
        return false;
    }

    OnCreated(params: { radius?: number }): void {
        this.radius = params?.radius ?? EVO_CONSTANTS.DETECTION_GEM_ACTIVE_RADIUS;
        this.pfx = undefined;
        if (!IsServer()) return;

        const parent = this.GetParent();
        const caster = this.GetCaster();
        if (!parent || parent.IsNull() || !IsValidEntity(parent)) return;

        const origin = parent.GetAbsOrigin();
        const team = caster && !caster.IsNull() && IsValidEntity(caster) ? caster.GetTeamNumber() : parent.GetTeamNumber();
        AddFOWViewer(team, origin, this.radius, Math.max(0.1, this.GetDuration()), false);

        this.pfx = ParticleManager.CreateParticle(
            "particles/items_fx/gem_truesight_aura.vpcf",
            ParticleAttachment.WORLDORIGIN,
            undefined
        );
        ParticleManager.SetParticleControl(this.pfx, 0, origin);
        ParticleManager.SetParticleControl(this.pfx, 1, Vector(this.radius, 0, 0));
        ParticleManager.SetParticleControl(this.pfx, 3, origin);
    }

    OnDestroy(): void {
        if (!IsServer()) return;
        if (this.pfx !== undefined) {
            ParticleManager.DestroyParticle(this.pfx, false);
            ParticleManager.ReleaseParticleIndex(this.pfx);
            this.pfx = undefined;
        }
    }

    IsAura(): boolean {
        return true;
    }

    GetModifierAura(): string {
        return "modifier_truesight";
    }

    GetAuraRadius(): number {
        return this.radius ?? EVO_CONSTANTS.DETECTION_GEM_ACTIVE_RADIUS;
    }

    GetAuraSearchTeam(): UnitTargetTeam {
        return UnitTargetTeam.ENEMY;
    }

    GetAuraSearchType(): UnitTargetType {
        return (UnitTargetType.HERO + UnitTargetType.BASIC + UnitTargetType.OTHER) as UnitTargetType;
    }

    GetAuraSearchFlags(): UnitTargetFlags {
        return (UnitTargetFlags.MAGIC_IMMUNE_ENEMIES + UnitTargetFlags.INVULNERABLE) as UnitTargetFlags;
    }
}
