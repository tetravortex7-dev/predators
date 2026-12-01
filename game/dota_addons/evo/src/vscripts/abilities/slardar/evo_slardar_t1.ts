import {
    BaseAbility,
    BaseModifier,
    registerAbility,
    registerModifier,
} from "../../lib/dota_ts_adapter";
import {
    applySlardarMark,
    df,
    ds,
    isUnitInWater,
    isValidSlardarEnemy,
    isValidSlardarUnit,
} from "./slardar_water";

const SCRIPT_PATH = "abilities/slardar/evo_slardar_t1";

LinkLuaModifier("modifier_evo_slardar_t1_innate_passive", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_slardar_t1_innate_buff", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_slardar_t1_q_buff", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_slardar_t1_w_slow", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_slardar_t1_e_passive", SCRIPT_PATH, LuaModifierMotionType.NONE);

@registerAbility("evo_slardar_innate")
export class evo_slardar_innate extends BaseAbility {
    GetIntrinsicModifierName(): string {
        return "modifier_evo_slardar_t1_innate_passive";
    }
}

@registerModifier("modifier_evo_slardar_t1_innate_passive")
export class modifier_evo_slardar_t1_innate_passive extends BaseModifier {
    IsHidden(): boolean {
        return true;
    }
    IsPurgable(): boolean {
        return false;
    }
    RemoveOnDeath(): boolean {
        return false;
    }
    OnCreated(): void {
        if (!IsServer()) return;
        this.StartIntervalThink(0.15);
        this.OnIntervalThink();
    }
    OnRefresh(): void {
        this.OnCreated();
    }
    OnIntervalThink(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const ab = this.GetAbility();
        if (!parent || parent.IsNull() || !IsValidEntity(parent)) return;
        if (!parent.IsAlive() || parent.PassivesDisabled() || !ab || ab.IsNull()) {
            parent.RemoveModifierByName("modifier_evo_slardar_t1_innate_buff");
            return;
        }
        if (isUnitInWater(parent)) {
            if (!parent.HasModifier("modifier_evo_slardar_t1_innate_buff")) {
                parent.AddNewModifier(parent, ab, "modifier_evo_slardar_t1_innate_buff", {});
            }
        } else {
            parent.RemoveModifierByName("modifier_evo_slardar_t1_innate_buff");
        }
    }
    OnDestroy(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (parent && !parent.IsNull() && IsValidEntity(parent)) {
            parent.RemoveModifierByName("modifier_evo_slardar_t1_innate_buff");
        }
    }
}

@registerModifier("modifier_evo_slardar_t1_innate_buff")
export class modifier_evo_slardar_t1_innate_buff extends BaseModifier {
    private bonusMsPct = 10;
    private hpRegen = 3;
    private bonusArmor = 2;

    IsHidden(): boolean {
        return false;
    }
    IsDebuff(): boolean {
        return false;
    }
    IsPurgable(): boolean {
        return false;
    }
    GetTexture(): string {
        return "slardar_seaborn_sentinel";
    }
    OnCreated(): void {
        this.bonusMsPct = 10;
        this.hpRegen = 3;
        this.bonusArmor = 2;
        const ab = this.GetAbility();
        if (ab && !ab.IsNull()) {
            const ms = ab.GetSpecialValueFor("bonus_ms_pct");
            const regen = ab.GetSpecialValueFor("hp_regen");
            const armor = ab.GetSpecialValueFor("bonus_armor");
            if (ms > 0) this.bonusMsPct = ms;
            if (regen > 0) this.hpRegen = regen;
            if (armor > 0) this.bonusArmor = armor;
        }
    }
    OnRefresh(): void {
        this.OnCreated();
    }
    DeclareFunctions(): ModifierFunction[] {
        return df([
            "MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE",
            "MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT",
            "MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS",
        ]);
    }
    GetModifierMoveSpeedBonus_Percentage(): number {
        return this.bonusMsPct ?? 10;
    }
    GetModifierConstantHealthRegen(): number {
        return this.hpRegen ?? 3;
    }
    GetModifierPhysicalArmorBonus(): number {
        return this.bonusArmor ?? 2;
    }
}

@registerAbility("evo_slardar_t1_q")
export class evo_slardar_t1_q extends BaseAbility {
    OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        if (!isValidSlardarUnit(caster)) return;
        const duration = this.GetSpecialValueFor("duration") || 4.0;
        caster.EmitSound("Hero_Slardar.Sprint");
        caster.AddNewModifier(caster, this, "modifier_evo_slardar_t1_q_buff", { duration });
    }
}

@registerModifier("modifier_evo_slardar_t1_q_buff")
export class modifier_evo_slardar_t1_q_buff extends BaseModifier {
    private bonusMsPct = 12;

    IsHidden(): boolean {
        return false;
    }
    IsDebuff(): boolean {
        return false;
    }
    IsPurgable(): boolean {
        return true;
    }
    GetTexture(): string {
        return "slardar_sprint";
    }
    GetEffectName(): string {
        return "particles/units/heroes/hero_slardar/slardar_sprint.vpcf";
    }
    GetEffectAttachType(): ParticleAttachment {
        return ParticleAttachment.ABSORIGIN_FOLLOW;
    }
    OnCreated(): void {
        this.bonusMsPct = 12;
        const ab = this.GetAbility();
        if (ab && !ab.IsNull()) {
            const v = ab.GetSpecialValueFor("bonus_ms_pct");
            if (v > 0) this.bonusMsPct = v;
        }
    }
    OnRefresh(): void {
        this.OnCreated();
    }
    CheckState(): Partial<Record<ModifierState, boolean>> {
        return ds(["MODIFIER_STATE_NO_UNIT_COLLISION"]);
    }
    DeclareFunctions(): ModifierFunction[] {
        return df(["MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE"]);
    }
    GetModifierMoveSpeedBonus_Percentage(): number {
        return this.bonusMsPct ?? 12;
    }
}

@registerAbility("evo_slardar_t1_w")
export class evo_slardar_t1_w extends BaseAbility {
    GetAOERadius(): number {
        return this.GetSpecialValueFor("radius") || 300;
    }
    OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        if (!isValidSlardarUnit(caster)) return;
        const pos = caster.GetAbsOrigin();
        const radius = this.GetSpecialValueFor("radius") || 300;
        const damage = this.GetSpecialValueFor("damage");
        const stunDuration = this.GetSpecialValueFor("stun_duration") || 0.65;
        const slowDuration = this.GetSpecialValueFor("slow_duration") || 1.5;

        caster.EmitSound("Hero_Slardar.Slithereen_Crush");
        const pfx = ParticleManager.CreateParticle(
            "particles/units/heroes/hero_slardar/slardar_crush.vpcf",
            ParticleAttachment.WORLDORIGIN,
            caster
        );
        ParticleManager.SetParticleControl(pfx, 0, pos);
        ParticleManager.SetParticleControl(pfx, 1, Vector(radius, radius, radius));
        ParticleManager.ReleaseParticleIndex(pfx);

        const enemies = FindUnitsInRadius(
            caster.GetTeamNumber(),
            pos,
            undefined,
            radius,
            UnitTargetTeam.ENEMY,
            UnitTargetType.HERO + UnitTargetType.BASIC,
            UnitTargetFlags.NONE,
            FindOrder.ANY,
            false
        );
        for (const enemy of enemies) {
            if (!isValidSlardarEnemy(caster, enemy)) continue;
            if (damage > 0) {
                ApplyDamage({
                    victim: enemy,
                    attacker: caster,
                    ability: this,
                    damage,
                    damage_type: DamageTypes.PHYSICAL,
                });
            }
            if (enemy.IsAlive()) {
                enemy.AddNewModifier(caster, this, "modifier_stunned", {
                    duration: stunDuration,
                });
                enemy.AddNewModifier(caster, this, "modifier_evo_slardar_t1_w_slow", {
                    duration: slowDuration,
                });
            }
        }
    }
}

@registerModifier("modifier_evo_slardar_t1_w_slow")
export class modifier_evo_slardar_t1_w_slow extends BaseModifier {
    private slowPct = 15;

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
        return "slardar_slithereen_crush";
    }
    OnCreated(): void {
        this.slowPct = 15;
        const ab = this.GetAbility();
        if (ab && !ab.IsNull()) {
            const v = ab.GetSpecialValueFor("slow_pct");
            if (v > 0) this.slowPct = v;
        }
    }
    OnRefresh(): void {
        this.OnCreated();
    }
    DeclareFunctions(): ModifierFunction[] {
        return df(["MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE"]);
    }
    GetModifierMoveSpeedBonus_Percentage(): number {
        return -(this.slowPct ?? 15);
    }
}

@registerAbility("evo_slardar_t1_e")
export class evo_slardar_t1_e extends BaseAbility {
    GetIntrinsicModifierName(): string {
        return "modifier_evo_slardar_t1_e_passive";
    }
}

@registerModifier("modifier_evo_slardar_t1_e_passive")
export class modifier_evo_slardar_t1_e_passive extends BaseModifier {
    private attackCount = 0;

    IsHidden(): boolean {
        return this.GetStackCount() <= 0;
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
        return "slardar_bash";
    }
    OnCreated(): void {
        this.attackCount = 0;
    }
    OnRefresh(): void {
        if (this.attackCount === undefined) {
            this.attackCount = 0;
        }
    }
    DeclareFunctions(): ModifierFunction[] {
        return df(["MODIFIER_EVENT_ON_ATTACK_LANDED"]);
    }
    OnAttackLanded(event: ModifierAttackEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const target = event.target;
        if (!isValidSlardarUnit(parent) || event.attacker !== parent) return;
        if (parent.PassivesDisabled()) return;
        if (!isValidSlardarEnemy(parent, target)) return;
        const ab = this.GetAbility();
        if (!ab || ab.IsNull() || ab.GetLevel() <= 0) return;

        this.attackCount = (this.attackCount ?? 0) + 1;
        const req = ab.GetSpecialValueFor("attacks_required") || 4;
        if (this.attackCount >= req) {
            this.attackCount = 0;
            this.SetStackCount(0);
            const stunDur = ab.GetSpecialValueFor("bash_duration") || 0.7;
            const bonusDmg = ab.GetSpecialValueFor("bonus_damage");
            target.EmitSound("Hero_Slardar.Bash");
            target.AddNewModifier(parent, ab, "modifier_stunned", { duration: stunDur });
            if (bonusDmg > 0) {
                ApplyDamage({
                    victim: target,
                    attacker: parent,
                    ability: ab,
                    damage: bonusDmg,
                    damage_type: DamageTypes.PHYSICAL,
                });
            }
        } else {
            this.SetStackCount(this.attackCount);
        }
    }
}

@registerAbility("evo_slardar_t1_d")
export class evo_slardar_t1_d extends BaseAbility {
    OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        const target = this.GetCursorTarget();
        if (!isValidSlardarEnemy(caster, target)) return;
        if (target.TriggerSpellAbsorb(this)) return;
        const duration = this.GetSpecialValueFor("duration") || 9.0;
        const armorReduction = this.GetSpecialValueFor("armor_reduction");
        target.EmitSound("Hero_Slardar.Amplify_Damage");
        applySlardarMark(caster, target, this, {
            duration,
            armorReduction,
            dmgAmpPct: 0,
            isSlime: false,
            texture: "slardar_amplify_damage",
        });
    }
}
