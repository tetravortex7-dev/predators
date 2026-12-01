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
    getSlardarPhysAbilityAmp,
    isUnitInWater,
    isValidSlardarEnemy,
    isValidSlardarUnit,
    spawnSlardarPuddle,
} from "./slardar_water";

const SCRIPT_PATH = "abilities/slardar/evo_slardar_slug";

LinkLuaModifier("modifier_evo_slardar_slug_innate_passive", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_slardar_slug_innate_buff", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_slardar_slug_q_buff", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_slardar_slug_e_passive", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_slardar_slug_e_debuff", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_slardar_slug_r_passive", SCRIPT_PATH, LuaModifierMotionType.NONE);

@registerAbility("evo_slardar_slug_innate")
export class evo_slardar_slug_innate extends BaseAbility {
    GetIntrinsicModifierName(): string { return "modifier_evo_slardar_slug_innate_passive"; }
}

@registerAbility("evo_slardar_slug_innate_t3")
export class evo_slardar_slug_innate_t3 extends evo_slardar_slug_innate {}

@registerModifier("modifier_evo_slardar_slug_innate_passive")
export class modifier_evo_slardar_slug_innate_passive extends BaseModifier {
    IsHidden(): boolean { return true; }
    IsPurgable(): boolean { return false; }
    RemoveOnDeath(): boolean { return false; }
    GetStatusEffectName(): string { return "particles/status_fx/status_effect_invis.vpcf"; }
    StatusEffectPriority(): number { return 5; }
    OnCreated(): void {
        if (!IsServer()) return;
        this.StartIntervalThink(0.15);
        this.OnIntervalThink();
    }
    OnRefresh(): void { this.OnCreated(); }
    OnIntervalThink(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const ab = this.GetAbility();
        if (!parent || parent.IsNull() || !IsValidEntity(parent)) return;
        if (!parent.IsAlive() || parent.PassivesDisabled() || !ab || ab.IsNull()) {
            parent.RemoveModifierByName("modifier_evo_slardar_slug_innate_buff");
            return;
        }
        if (isUnitInWater(parent)) {
            if (!parent.HasModifier("modifier_evo_slardar_slug_innate_buff")) {
                parent.AddNewModifier(parent, ab, "modifier_evo_slardar_slug_innate_buff", {});
            }
        } else {
            parent.RemoveModifierByName("modifier_evo_slardar_slug_innate_buff");
        }
    }
    OnDestroy(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (parent && !parent.IsNull() && IsValidEntity(parent)) {
            parent.RemoveModifierByName("modifier_evo_slardar_slug_innate_buff");
        }
    }
}

@registerModifier("modifier_evo_slardar_slug_innate_buff")
export class modifier_evo_slardar_slug_innate_buff extends BaseModifier {
    private hpRegenPct = 2.0;
    private bonusMsPct = 10;
    private bonusArmor = 2;
    private statusResist = 15;

    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return false; }
    IsPurgable(): boolean { return false; }
    GetTexture(): string { return "slardar_seaborn_sentinel"; }
    OnCreated(): void {
        const ab = this.GetAbility();
        const isT3 = ab !== undefined && !ab.IsNull() && ab.GetAbilityName().indexOf("_t3") >= 0;
        this.hpRegenPct = isT3 ? 3.0 : 2.0;
        this.bonusMsPct = isT3 ? 12 : 10;
        this.bonusArmor = isT3 ? 4 : 2;
        this.statusResist = isT3 ? 20 : 15;
        if (ab && !ab.IsNull()) {
            const regen = ab.GetSpecialValueFor("hp_regen_pct");
            const ms = ab.GetSpecialValueFor("bonus_ms_pct");
            const armor = ab.GetSpecialValueFor("bonus_armor");
            const sr = ab.GetSpecialValueFor("status_resist");
            if (regen > 0) this.hpRegenPct = regen;
            if (ms > 0) this.bonusMsPct = ms;
            if (armor > 0) this.bonusArmor = armor;
            if (sr > 0) this.statusResist = sr;
        }
    }
    OnRefresh(): void { this.OnCreated(); }
    DeclareFunctions(): ModifierFunction[] {
        return df([
            "MODIFIER_PROPERTY_HEALTH_REGEN_PERCENTAGE",
            "MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE",
            "MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS",
            "MODIFIER_PROPERTY_STATUS_RESISTANCE_STACKING",
        ]);
    }
    GetModifierHealthRegenPercentage(): number { return this.hpRegenPct ?? 2.0; }
    GetModifierMoveSpeedBonus_Percentage(): number { return this.bonusMsPct ?? 10; }
    GetModifierPhysicalArmorBonus(): number { return this.bonusArmor ?? 2; }
    GetModifierStatusResistanceStacking(): number {
        let bonus = 0;
        const parent = this.GetParent();
        if (parent && !parent.IsNull()) {
            const rMod = parent.FindModifierByName("modifier_evo_slardar_slug_r_passive");
            if (rMod && !rMod.IsNull()) {
                const rAb = rMod.GetAbility();
                if (rAb && !rAb.IsNull() && rAb.GetLevel() >= 1) {
                    const v = rAb.GetSpecialValueFor("bonus_status_resist");
                    if (v > 0) bonus = v;
                }
            }
        }
        return (this.statusResist ?? 15) + bonus;
    }
}

@registerAbility("evo_slardar_slug_q")
export class evo_slardar_slug_q extends BaseAbility {
    OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        if (!isValidSlardarUnit(caster)) return;
        const duration = this.GetSpecialValueFor("duration") || 3.5;
        caster.EmitSound("Hero_Slardar.Sprint");
        caster.AddNewModifier(caster, this, "modifier_evo_slardar_slug_q_buff", { duration });
    }
}

@registerAbility("evo_slardar_slug_q_t3")
export class evo_slardar_slug_q_t3 extends evo_slardar_slug_q {}

@registerModifier("modifier_evo_slardar_slug_q_buff")
export class modifier_evo_slardar_slug_q_buff extends BaseModifier {
    private bonusMsPct = 16;
    private bonusAs = 6;
    private waterMsPct = 5;

    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return false; }
    IsPurgable(): boolean { return true; }
    GetTexture(): string { return "slardar_sprint"; }
    GetEffectName(): string { return "particles/units/heroes/hero_slardar/slardar_sprint.vpcf"; }
    GetEffectAttachType(): ParticleAttachment { return ParticleAttachment.ABSORIGIN_FOLLOW; }
    OnCreated(): void {
        const ab = this.GetAbility();
        const isT3 = ab !== undefined && !ab.IsNull() && ab.GetAbilityName().indexOf("_t3") >= 0;
        this.bonusMsPct = isT3 ? 17 : 16;
        this.bonusAs = isT3 ? 7 : 6;
        this.waterMsPct = 5;
        if (ab && !ab.IsNull()) {
            const ms = ab.GetSpecialValueFor("bonus_ms_pct");
            const as = ab.GetSpecialValueFor("bonus_attack_speed");
            const wms = ab.GetSpecialValueFor("water_ms_pct");
            if (ms > 0) this.bonusMsPct = ms;
            if (as > 0) this.bonusAs = as;
            if (wms > 0) this.waterMsPct = wms;
        }
    }
    OnRefresh(): void { this.OnCreated(); }
    CheckState(): Partial<Record<ModifierState, boolean>> {
        return ds(["MODIFIER_STATE_NO_UNIT_COLLISION"]);
    }
    DeclareFunctions(): ModifierFunction[] {
        return df([
            "MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE",
            "MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT",
        ]);
    }
    GetModifierMoveSpeedBonus_Percentage(): number {
        const parent = this.GetParent();
        const inWater =
            parent &&
            !parent.IsNull() &&
            (isUnitInWater(parent) || parent.HasModifier("modifier_evo_slardar_slug_innate_buff"));
        return (this.bonusMsPct ?? 16) + (inWater ? this.waterMsPct ?? 5 : 0);
    }
    GetModifierAttackSpeedBonus_Constant(): number { return this.bonusAs ?? 6; }
}

@registerAbility("evo_slardar_slug_w")
export class evo_slardar_slug_w extends BaseAbility {
    GetAOERadius(): number { return this.GetSpecialValueFor("radius") || 300; }
    OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        if (!isValidSlardarUnit(caster)) return;
        const pos = caster.GetAbsOrigin();
        const isT3 = this.GetAbilityName().indexOf("_t3") >= 0;
        const radius = this.GetSpecialValueFor("radius") || 300;
        const dmg = this.GetSpecialValueFor("damage") * getSlardarPhysAbilityAmp(caster);
        const stunDur = this.GetSpecialValueFor("stun_duration") || (isT3 ? 1.1 : 0.95);

        let puddleRadius = this.GetSpecialValueFor("puddle_radius") || (isT3 ? 375 : 350);
        let puddleDuration = this.GetSpecialValueFor("puddle_duration") || 6.0;
        const rAb = caster.FindAbilityByName("evo_slardar_slug_r");
        if (rAb && !rAb.IsNull() && rAb.GetLevel() >= 1) {
            const rRad = rAb.GetSpecialValueFor("puddle_radius_override");
            const rDur = rAb.GetSpecialValueFor("puddle_duration_override");
            puddleRadius = rRad > 0 ? rRad : 475;
            puddleDuration = rDur > 0 ? rDur : 8.0;
        }
        const slowPct = this.GetSpecialValueFor("puddle_slow_pct") || 12;
        const pullDur = this.GetSpecialValueFor("pull_duration") || 1.1;
        const pullSpeed = this.GetSpecialValueFor("pull_speed") || 100;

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
            if (dmg > 0) {
                ApplyDamage({
                    victim: enemy,
                    attacker: caster,
                    ability: this,
                    damage: dmg,
                    damage_type: DamageTypes.PHYSICAL,
                });
            }
            if (enemy.IsAlive()) {
                enemy.AddNewModifier(caster, this, "modifier_stunned", { duration: stunDur });
            }
        }

        spawnSlardarPuddle(caster, this, pos, {
            radius: puddleRadius,
            duration: puddleDuration,
            slowPct,
            pullDelay: stunDur,
            pullDuration: pullDur,
            pullSpeed,
            isSlime: true,
        });
    }
}

@registerAbility("evo_slardar_slug_w_t3")
export class evo_slardar_slug_w_t3 extends evo_slardar_slug_w {}

@registerAbility("evo_slardar_slug_e")
export class evo_slardar_slug_e extends BaseAbility {
    GetIntrinsicModifierName(): string { return "modifier_evo_slardar_slug_e_passive"; }
}

@registerAbility("evo_slardar_slug_e_t3")
export class evo_slardar_slug_e_t3 extends evo_slardar_slug_e {}

@registerModifier("modifier_evo_slardar_slug_e_passive")
export class modifier_evo_slardar_slug_e_passive extends BaseModifier {
    private attackCount = 0;

    IsHidden(): boolean { return this.GetStackCount() <= 0; }
    IsDebuff(): boolean { return false; }
    IsPurgable(): boolean { return false; }
    RemoveOnDeath(): boolean { return false; }
    GetTexture(): string { return "slardar_bash"; }
    OnCreated(): void { this.attackCount = 0; }
    OnRefresh(): void {
        if (this.attackCount === undefined) this.attackCount = 0;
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
            const dur = ab.GetSpecialValueFor("debuff_duration") || 2.5;
            target.EmitSound("Hero_Slardar.Bash");
            target.AddNewModifier(parent, ab, "modifier_evo_slardar_slug_e_debuff", {
                duration: dur,
            });
        } else {
            this.SetStackCount(this.attackCount);
        }
    }
}

@registerModifier("modifier_evo_slardar_slug_e_debuff")
export class modifier_evo_slardar_slug_e_debuff extends BaseModifier {
    private appliedAt = 0;
    private heavyWindow = 0.5;
    private heavyMs = 95;
    private heavyAs = 95;
    private lightMs = 35;
    private lightAs = 20;
    private dps = 18;
    private strDpsPct = 0;

    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return true; }
    IsPurgable(): boolean { return true; }
    GetTexture(): string { return "venomancer_poison_sting"; }
    OnCreated(): void {
        this.appliedAt = GameRules.GetGameTime();
        this.heavyWindow = 0.5;
        this.heavyMs = 95;
        this.heavyAs = 95;
        this.lightMs = 35;
        this.lightAs = 20;
        const ab = this.GetAbility();
        const isT3 = ab !== undefined && !ab.IsNull() && ab.GetAbilityName().indexOf("_t3") >= 0;
        this.dps = isT3 ? 28 : 18;
        this.strDpsPct = isT3 ? 15 : 0;
        if (ab && !ab.IsNull()) {
            const d = ab.GetSpecialValueFor("dps");
            const s = ab.GetSpecialValueFor("str_dps_pct");
            const hw = ab.GetSpecialValueFor("heavy_duration");
            const hm = ab.GetSpecialValueFor("heavy_slow_ms");
            const ha = ab.GetSpecialValueFor("heavy_slow_as");
            const lm = ab.GetSpecialValueFor("light_slow_ms");
            const la = ab.GetSpecialValueFor("light_slow_as");
            if (d > 0) this.dps = d;
            if (s > 0) this.strDpsPct = s;
            if (hw > 0) this.heavyWindow = hw;
            if (hm > 0) this.heavyMs = hm;
            if (ha > 0) this.heavyAs = ha;
            if (lm > 0) this.lightMs = lm;
            if (la > 0) this.lightAs = la;
        }
        if (!IsServer()) return;
        this.StartIntervalThink(0.5);
    }
    OnRefresh(): void { this.OnCreated(); }
    OnIntervalThink(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const caster = this.GetCaster();
        const ab = this.GetAbility();
        if (!isValidSlardarUnit(parent)) return;
        if (!caster || caster.IsNull() || !IsValidEntity(caster)) return;
        if (!ab || ab.IsNull()) return;
        let strBonus = 0;
        if ((this.strDpsPct ?? 0) > 0 && caster.IsHero()) {
            strBonus = ((caster as CDOTA_BaseNPC_Hero).GetStrength() * this.strDpsPct) / 100;
        }
        const tickDmg = ((this.dps ?? 18) + strBonus) * 0.5 * getSlardarPhysAbilityAmp(caster);
        if (tickDmg > 0) {
            ApplyDamage({
                victim: parent,
                attacker: caster,
                ability: ab,
                damage: tickDmg,
                damage_type: DamageTypes.PHYSICAL,
            });
        }
    }
    DeclareFunctions(): ModifierFunction[] {
        return df([
            "MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE",
            "MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT",
        ]);
    }
    GetModifierMoveSpeedBonus_Percentage(): number {
        const elapsed = GameRules.GetGameTime() - (this.appliedAt ?? GameRules.GetGameTime());
        return elapsed <= (this.heavyWindow ?? 0.5) ? -(this.heavyMs ?? 95) : -(this.lightMs ?? 35);
    }
    GetModifierAttackSpeedBonus_Constant(): number {
        const elapsed = GameRules.GetGameTime() - (this.appliedAt ?? GameRules.GetGameTime());
        return elapsed <= (this.heavyWindow ?? 0.5) ? -(this.heavyAs ?? 95) : -(this.lightAs ?? 20);
    }
}

@registerAbility("evo_slardar_slug_d")
export class evo_slardar_slug_d extends BaseAbility {
    OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        const target = this.GetCursorTarget();
        if (!isValidSlardarEnemy(caster, target)) return;
        if (target.TriggerSpellAbsorb(this)) return;
        const duration = this.GetSpecialValueFor("duration") || 9.0;
        const armorReduction = this.GetSpecialValueFor("armor_reduction") || 5;
        target.EmitSound("Hero_Slardar.Amplify_Damage");
        applySlardarMark(caster, target, this, {
            duration,
            armorReduction,
            dmgAmpPct: 0,
            isSlime: true,
            texture: "tidehunter_gush",
        });
    }
}

@registerAbility("evo_slardar_slug_r")
export class evo_slardar_slug_r extends BaseAbility {
    GetIntrinsicModifierName(): string { return "modifier_evo_slardar_slug_r_passive"; }
}

@registerModifier("modifier_evo_slardar_slug_r_passive")
export class modifier_evo_slardar_slug_r_passive extends BaseModifier {
    private puddleRadiusOverride = 475;
    private puddleDurationOverride = 8.0;
    private bonusStatusResist = 7;
    private physAbilityAmpPct = 15;

    IsHidden(): boolean { return true; }
    IsDebuff(): boolean { return false; }
    IsPurgable(): boolean { return false; }
    RemoveOnDeath(): boolean { return false; }
    GetTexture(): string { return "slardar_slithereen_crush"; }
    OnCreated(): void {
        this.puddleRadiusOverride = 475;
        this.puddleDurationOverride = 8.0;
        this.bonusStatusResist = 7;
        this.physAbilityAmpPct = 15;
        const ab = this.GetAbility();
        if (ab && !ab.IsNull()) {
            const pr = ab.GetSpecialValueFor("puddle_radius_override");
            const pd = ab.GetSpecialValueFor("puddle_duration_override");
            const sr = ab.GetSpecialValueFor("bonus_status_resist");
            const pa = ab.GetSpecialValueFor("phys_ability_amp_pct");
            if (pr > 0) this.puddleRadiusOverride = pr;
            if (pd > 0) this.puddleDurationOverride = pd;
            if (sr > 0) this.bonusStatusResist = sr;
            if (pa > 0) this.physAbilityAmpPct = pa;
        }
    }
    OnRefresh(): void { this.OnCreated(); }
}
