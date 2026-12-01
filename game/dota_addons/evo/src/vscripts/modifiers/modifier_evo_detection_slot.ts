import { EVO_CONSTANTS } from "../data/game_constants";
import { BaseModifier, dotaModifierFunction, registerModifier } from "../lib/dota_ts_adapter";

const MODIFIER_SCRIPT_PATH = "modifiers/modifier_evo_detection_slot";

export function linkDetectionSlotModifiers(): void {
    LinkLuaModifier("modifier_evo_detection_gem_aura", MODIFIER_SCRIPT_PATH, LuaModifierMotionType.NONE);
    LinkLuaModifier("modifier_evo_detection_dust_cloud", MODIFIER_SCRIPT_PATH, LuaModifierMotionType.NONE);
    LinkLuaModifier("modifier_evo_detection_dust_debuff", MODIFIER_SCRIPT_PATH, LuaModifierMotionType.NONE);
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

@registerModifier("modifier_evo_detection_dust_cloud")
export class modifier_evo_detection_dust_cloud extends BaseModifier {
    private radius = 1050;
    private hitUnits: Set<EntityIndex> = new Set();

    IsHidden(): boolean {
        return true;
    }

    IsPurgable(): boolean {
        return false;
    }

    OnCreated(params: { radius?: number }): void {
        this.radius = params?.radius ?? EVO_CONSTANTS.DETECTION_DUST_RADIUS;
        this.hitUnits = new Set<EntityIndex>();
        if (!IsServer()) return;

        const parent = this.GetParent();
        if (!parent || parent.IsNull() || !IsValidEntity(parent)) return;

        const pfx = ParticleManager.CreateParticle(
            "particles/items_fx/dust_of_appearance.vpcf",
            ParticleAttachment.WORLDORIGIN,
            undefined
        );
        ParticleManager.SetParticleControl(pfx, 0, parent.GetAbsOrigin());
        ParticleManager.SetParticleControl(pfx, 1, Vector(this.radius, 1, 1));
        ParticleManager.ReleaseParticleIndex(pfx);

        this.pulse();
        this.StartIntervalThink(0.25);
    }

    OnIntervalThink(): void {
        if (!IsServer()) return;
        this.pulse();
    }

    private pulse(): void {
        const parent = this.GetParent();
        if (!parent || parent.IsNull() || !IsValidEntity(parent)) return;
        const caster = this.GetCaster();
        const team = caster && !caster.IsNull() && IsValidEntity(caster) ? caster.GetTeamNumber() : parent.GetTeamNumber();

        const enemies = FindUnitsInRadius(
            team,
            parent.GetAbsOrigin(),
            undefined,
            this.radius,
            UnitTargetTeam.ENEMY,
            (UnitTargetType.HERO + UnitTargetType.BASIC) as UnitTargetType,
            (UnitTargetFlags.MAGIC_IMMUNE_ENEMIES + UnitTargetFlags.INVULNERABLE) as UnitTargetFlags,
            FindOrder.ANY,
            false
        );

        for (const enemy of enemies) {
            if (!enemy || enemy.IsNull() || !IsValidEntity(enemy) || !enemy.IsAlive()) continue;
            const debuffSource = caster && !caster.IsNull() && IsValidEntity(caster) ? caster : parent;
            enemy.AddNewModifier(debuffSource, undefined, "modifier_evo_detection_dust_debuff", {
                duration: EVO_CONSTANTS.DETECTION_DUST_LINGER_DURATION,
            });
            const eIdx = enemy.entindex();
            if (!this.hitUnits.has(eIdx)) {
                this.hitUnits.add(eIdx);
                if (caster && !caster.IsNull() && IsValidEntity(caster) && enemy.IsInvisible() && !enemy.IsMagicImmune()) {
                    ApplyDamage({
                        victim: enemy,
                        attacker: caster,
                        ability: undefined,
                        damage: EVO_CONSTANTS.DETECTION_DUST_DAMAGE,
                        damage_type: DamageTypes.MAGICAL,
                    });
                }
            }
        }
    }
}

@registerModifier("modifier_evo_detection_dust_debuff")
export class modifier_evo_detection_dust_debuff extends BaseModifier {
    private trueSightMod?: CDOTA_Buff;

    IsHidden(): boolean {
        return false;
    }

    IsDebuff(): boolean {
        return true;
    }

    IsPurgable(): boolean {
        return true;
    }

    GetTexture(): string {
        return "item_dust";
    }

    GetEffectName(): string {
        return "particles/items_fx/dust_of_appearance_debuff.vpcf";
    }

    GetEffectAttachType(): ParticleAttachment {
        return ParticleAttachment.ABSORIGIN_FOLLOW;
    }

    OnCreated(): void {
        this.trueSightMod = undefined;
        if (!IsServer()) return;
        this.applyTrueSight();
    }

    OnRefresh(): void {
        if (!IsServer()) return;
        this.applyTrueSight();
    }

    OnDestroy(): void {
        if (!IsServer()) return;
        if (this.trueSightMod && !this.trueSightMod.IsNull()) {
            this.trueSightMod.Destroy();
        }
        this.trueSightMod = undefined;
    }

    DeclareFunctions(): ModifierFunction[] {
        return [dotaModifierFunction("MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE")];
    }

    GetModifierMoveSpeedBonus_Percentage(): number {
        const parent = this.GetParent();
        if (parent && !parent.IsNull() && parent.IsInvisible()) {
            return EVO_CONSTANTS.DETECTION_DUST_SLOW_PCT;
        }
        return 0;
    }

    private applyTrueSight(): void {
        const parent = this.GetParent();
        if (!parent || parent.IsNull() || !IsValidEntity(parent) || !parent.IsAlive()) return;
        const caster = this.GetCaster();
        const source = caster && !caster.IsNull() && IsValidEntity(caster) ? caster : parent;
        this.trueSightMod = parent.AddNewModifier(source, undefined, "modifier_truesight", {
            duration: Math.max(0.1, this.GetRemainingTime()),
        });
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
