import { BaseAbility, BaseModifier, registerAbility, registerModifier } from "../../lib/dota_ts_adapter";
import {
    applySlardarMark,
    df,
    ds,
    isUnitInWater,
    isValidSlardarEnemy,
    isValidSlardarUnit,
} from "./slardar_water";

const SCRIPT_PATH = "abilities/slardar/evo_slardar_exec";

const EXEC_MODS: readonly string[] = [
    "modifier_evo_slardar_exec_innate_passive",
    "modifier_evo_slardar_exec_innate_buff",
    "modifier_evo_slardar_exec_q_buff",
    "modifier_evo_slardar_exec_w_slow",
    "modifier_evo_slardar_exec_w_buff",
    "modifier_evo_slardar_exec_e_passive",
    "modifier_evo_slardar_exec_e_slow",
    "modifier_evo_slardar_exec_r_buff",
];

for (const modName of EXEC_MODS) {
    LinkLuaModifier(modName, SCRIPT_PATH, LuaModifierMotionType.NONE);
}

function readPosSpecial(ab: CDOTABaseAbility | undefined, key: string, fallback: number): number {
    if (!ab || ab.IsNull()) return fallback;
    const v = ab.GetSpecialValueFor(key);
    return v > 0 ? v : fallback;
}

@registerAbility("evo_slardar_exec_innate")
export class evo_slardar_exec_innate extends BaseAbility {
    GetIntrinsicModifierName(): string { return "modifier_evo_slardar_exec_innate_passive"; }
}

@registerAbility("evo_slardar_exec_innate_t3")
export class evo_slardar_exec_innate_t3 extends evo_slardar_exec_innate {}

@registerModifier("modifier_evo_slardar_exec_innate_passive")
export class modifier_evo_slardar_exec_innate_passive extends BaseModifier {
    IsHidden(): boolean { return true; }
    IsPurgable(): boolean { return false; }
    RemoveOnDeath(): boolean { return false; }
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
            parent.RemoveModifierByName("modifier_evo_slardar_exec_innate_buff");
            return;
        }
        if (isUnitInWater(parent)) {
            const existing = parent.FindModifierByName("modifier_evo_slardar_exec_innate_buff");
            if (!existing || existing.IsNull() || existing.GetAbility() !== ab) {
                parent.AddNewModifier(parent, ab, "modifier_evo_slardar_exec_innate_buff", {});
            }
        } else {
            parent.RemoveModifierByName("modifier_evo_slardar_exec_innate_buff");
        }
    }
    OnDestroy(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (parent && !parent.IsNull() && IsValidEntity(parent)) {
            parent.RemoveModifierByName("modifier_evo_slardar_exec_innate_buff");
        }
    }
}

@registerModifier("modifier_evo_slardar_exec_innate_buff")
export class modifier_evo_slardar_exec_innate_buff extends BaseModifier {
    private bonusMsPct = 12;
    private manaRegen = 4;
    private spellAmp = 10;
    private intToAttackPct = 0;
    private cachedIntAttack = 0;

    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return false; }
    IsPurgable(): boolean { return false; }
    GetTexture(): string { return "slardar_seaborn_sentinel"; }
    OnCreated(): void {
        const ab = this.GetAbility();
        this.bonusMsPct = readPosSpecial(ab, "bonus_ms_pct", 12);
        this.manaRegen = readPosSpecial(ab, "mana_regen", 4);
        this.spellAmp = readPosSpecial(ab, "spell_amp", 10);
        this.intToAttackPct = readPosSpecial(ab, "int_to_attack_pct", 0);
        this.cachedIntAttack = 0;
        this.SetHasCustomTransmitterData(true);
        if (!IsServer()) return;
        this.StartIntervalThink(0.2);
        this.OnIntervalThink();
    }
    OnRefresh(): void { this.OnCreated(); }
    OnIntervalThink(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!isValidSlardarUnit(parent)) return;
        const intVal = parent.IsRealHero() ? (parent as CDOTA_BaseNPC_Hero).GetIntellect(false) : 0;
        const nextAtk = Math.floor(intVal * ((this.intToAttackPct ?? 0) / 100));
        if (nextAtk !== this.cachedIntAttack) {
            this.cachedIntAttack = nextAtk;
            this.SendBuffRefreshToClients();
        }
    }
    AddCustomTransmitterData(): { intAtk: number } { return { intAtk: this.cachedIntAttack ?? 0 }; }
    HandleCustomTransmitterData(data: { intAtk?: number }): void { this.cachedIntAttack = data.intAtk ?? 0; }
    DeclareFunctions(): ModifierFunction[] {
        return df([
            "MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE",
            "MODIFIER_PROPERTY_MANA_REGEN_CONSTANT",
            "MODIFIER_PROPERTY_SPELL_AMPLIFY_PERCENTAGE",
            "MODIFIER_PROPERTY_BASEATTACK_BONUSDAMAGE",
        ]);
    }
    GetModifierMoveSpeedBonus_Percentage(): number { return this.bonusMsPct ?? 12; }
    GetModifierConstantManaRegen(): number { return this.manaRegen ?? 4; }
    GetModifierSpellAmplify_Percentage(): number { return this.spellAmp ?? 10; }
    GetModifierBaseAttack_BonusDamage(): number { return this.cachedIntAttack ?? 0; }
}

@registerAbility("evo_slardar_exec_q")
export class evo_slardar_exec_q extends BaseAbility {
    OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        if (!isValidSlardarUnit(caster)) return;
        const duration = this.GetSpecialValueFor("duration") || 9.0;
        caster.EmitSound("Hero_Slardar.Sprint");
        caster.AddNewModifier(caster, this, "modifier_evo_slardar_exec_q_buff", { duration });
    }
}

@registerAbility("evo_slardar_exec_q_t3")
export class evo_slardar_exec_q_t3 extends evo_slardar_exec_q {}

@registerModifier("modifier_evo_slardar_exec_q_buff")
export class modifier_evo_slardar_exec_q_buff extends BaseModifier {
    private bonusMsPct = 14;
    private bonusAs = 13;
    private peakDuration = 2.5;
    private endStatusResist = 12;
    private totalDuration = 9.0;
    private currentStatusResist = 100;

    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return false; }
    IsPurgable(): boolean { return true; }
    GetTexture(): string { return "slardar_sprint"; }
    GetEffectName(): string { return "particles/units/heroes/hero_slardar/slardar_sprint.vpcf"; }
    GetEffectAttachType(): ParticleAttachment { return ParticleAttachment.ABSORIGIN_FOLLOW; }
    OnCreated(): void {
        const ab = this.GetAbility();
        this.bonusMsPct = readPosSpecial(ab, "bonus_ms_pct", 14);
        this.bonusAs = readPosSpecial(ab, "bonus_attack_speed", 13);
        this.peakDuration = readPosSpecial(ab, "peak_duration", 2.5);
        this.endStatusResist = readPosSpecial(ab, "end_status_resist", 12);
        this.totalDuration = 9.0;
        this.currentStatusResist = 100;
        this.SetHasCustomTransmitterData(true);
        if (!IsServer()) return;
        this.totalDuration = Math.max(this.peakDuration + 0.1, this.GetDuration() || 9.0);
        this.StartIntervalThink(0.1);
        this.OnIntervalThink();
    }
    OnRefresh(): void { this.OnCreated(); }
    OnIntervalThink(): void {
        if (!IsServer()) return;
        const elapsed = this.GetElapsedTime();
        let nextSr = 100;
        if (elapsed > this.peakDuration) {
            const span = Math.max(0.1, this.totalDuration - this.peakDuration);
            const t = Math.min(1, (elapsed - this.peakDuration) / span);
            nextSr = 100 - (100 - this.endStatusResist) * t;
        }
        if (Math.abs(nextSr - this.currentStatusResist) >= 0.5) {
            this.currentStatusResist = nextSr;
            this.SendBuffRefreshToClients();
        }
    }
    AddCustomTransmitterData(): { sr: number } { return { sr: Math.round((this.currentStatusResist ?? 100) * 10) / 10 }; }
    HandleCustomTransmitterData(data: { sr?: number }): void { this.currentStatusResist = data.sr ?? 100; }
    CheckState(): Partial<Record<ModifierState, boolean>> { return ds(["MODIFIER_STATE_NO_UNIT_COLLISION"]); }
    DeclareFunctions(): ModifierFunction[] {
        return df([
            "MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE",
            "MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT",
            "MODIFIER_PROPERTY_STATUS_RESISTANCE_STACKING",
        ]);
    }
    GetModifierMoveSpeedBonus_Percentage(): number { return this.bonusMsPct ?? 14; }
    GetModifierAttackSpeedBonus_Constant(): number { return this.bonusAs ?? 13; }
    GetModifierStatusResistanceStacking(): number { return this.currentStatusResist ?? 100; }
}

@registerAbility("evo_slardar_exec_w")
export class evo_slardar_exec_w extends BaseAbility {
    GetAOERadius(): number { return this.GetSpecialValueFor("radius") || 325; }
    OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        if (!isValidSlardarUnit(caster)) return;

        const pos = caster.GetAbsOrigin();
        const radius = this.GetSpecialValueFor("radius") || 325;
        const intVal = caster.IsRealHero() ? (caster as CDOTA_BaseNPC_Hero).GetIntellect(false) : 0;
        const dmg = this.GetSpecialValueFor("base_damage") + intVal * (this.GetSpecialValueFor("int_damage_pct") / 100);
        const creepMult = this.GetSpecialValueFor("creep_mult");
        const stunDur = this.GetSpecialValueFor("stun_duration") || 0.95;
        const slowPct = this.GetSpecialValueFor("slow_pct") || 20;
        const slowDur = this.GetSpecialValueFor("slow_duration") || 1.5;
        const buffDur = this.GetSpecialValueFor("buff_duration") || 4.5;

        caster.EmitSound("Hero_Slardar.Slithereen_Crush");
        const pfx = ParticleManager.CreateParticle(
            "particles/units/heroes/hero_slardar/slardar_crush.vpcf",
            ParticleAttachment.WORLDORIGIN,
            caster
        );
        ParticleManager.SetParticleControl(pfx, 0, pos);
        ParticleManager.SetParticleControl(pfx, 1, Vector(radius, radius, radius));
        ParticleManager.ReleaseParticleIndex(pfx);

        caster.AddNewModifier(caster, this, "modifier_evo_slardar_exec_w_buff", { duration: buffDur });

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
            const finalDmg = creepMult > 0 && !enemy.IsHero() ? dmg * creepMult : dmg;
            if (finalDmg > 0) {
                ApplyDamage({ victim: enemy, attacker: caster, ability: this, damage: finalDmg, damage_type: DamageTypes.MAGICAL });
            }
            if (enemy.IsAlive()) {
                enemy.AddNewModifier(caster, this, "modifier_stunned", { duration: stunDur });
                enemy.AddNewModifier(caster, this, "modifier_evo_slardar_exec_w_slow", { duration: slowDur, slow_pct: slowPct });
            }
        }
    }
}

@registerAbility("evo_slardar_exec_w_t3")
export class evo_slardar_exec_w_t3 extends evo_slardar_exec_w {}

@registerModifier("modifier_evo_slardar_exec_w_slow")
export class modifier_evo_slardar_exec_w_slow extends BaseModifier {
    private slowPct = 20;

    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return true; }
    IsPurgable(): boolean { return true; }
    GetTexture(): string { return "slardar_slithereen_crush"; }
    OnCreated(params: { slow_pct?: number }): void {
        this.slowPct = params && params.slow_pct !== undefined ? params.slow_pct : readPosSpecial(this.GetAbility(), "slow_pct", 20);
    }
    OnRefresh(params: { slow_pct?: number }): void { this.OnCreated(params); }
    DeclareFunctions(): ModifierFunction[] { return df(["MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE"]); }
    GetModifierMoveSpeedBonus_Percentage(): number { return -(this.slowPct ?? 20); }
}

@registerModifier("modifier_evo_slardar_exec_w_buff")
export class modifier_evo_slardar_exec_w_buff extends BaseModifier {
    private bonusArmor = 4;
    private onhitIntPct = 25;

    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return false; }
    IsPurgable(): boolean { return true; }
    GetTexture(): string { return "slardar_slithereen_crush"; }
    OnCreated(): void {
        const ab = this.GetAbility();
        this.bonusArmor = readPosSpecial(ab, "bonus_armor", 4);
        this.onhitIntPct = readPosSpecial(ab, "onhit_int_pct", 25);
    }
    OnRefresh(): void { this.OnCreated(); }
    DeclareFunctions(): ModifierFunction[] { return df(["MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS", "MODIFIER_EVENT_ON_ATTACK_LANDED"]); }
    GetModifierPhysicalArmorBonus(): number { return this.bonusArmor ?? 4; }
    OnAttackLanded(event: ModifierAttackEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!isValidSlardarUnit(parent) || event.attacker !== parent || !isValidSlardarEnemy(parent, event.target)) return;
        const intVal = parent.IsRealHero() ? (parent as CDOTA_BaseNPC_Hero).GetIntellect(false) : 0;
        const dmg = intVal * ((this.onhitIntPct ?? 25) / 100);
        if (dmg > 0) {
            ApplyDamage({ victim: event.target, attacker: parent, ability: this.GetAbility(), damage: dmg, damage_type: DamageTypes.MAGICAL });
        }
    }
}

@registerAbility("evo_slardar_exec_e")
export class evo_slardar_exec_e extends BaseAbility {
    GetIntrinsicModifierName(): string { return "modifier_evo_slardar_exec_e_passive"; }
    OnProjectileHit(target: CDOTA_BaseNPC | undefined, _location: Vector): boolean | void {
        if (!IsServer()) return true;
        const caster = this.GetCaster();
        if (!isValidSlardarUnit(caster) || !isValidSlardarEnemy(caster, target)) return true;
        const intVal = caster.IsRealHero() ? (caster as CDOTA_BaseNPC_Hero).GetIntellect(false) : 0;
        const dmg = this.GetSpecialValueFor("base_damage") + intVal * (this.GetSpecialValueFor("int_damage_pct") / 100);
        const slowPct = this.GetSpecialValueFor("slow_pct") || 15;
        const slowDur = this.GetSpecialValueFor("slow_duration") || 1.0;

        target.AddNewModifier(caster, this, "modifier_evo_slardar_exec_e_slow", { duration: slowDur, slow_pct: slowPct });
        if (dmg > 0) {
            ApplyDamage({ victim: target, attacker: caster, ability: this, damage: dmg, damage_type: DamageTypes.MAGICAL });
        }
        return true;
    }
}

@registerAbility("evo_slardar_exec_e_t3")
export class evo_slardar_exec_e_t3 extends evo_slardar_exec_e {}

@registerModifier("modifier_evo_slardar_exec_e_passive")
export class modifier_evo_slardar_exec_e_passive extends BaseModifier {
    IsHidden(): boolean { return true; }
    IsPurgable(): boolean { return false; }
    RemoveOnDeath(): boolean { return false; }
    OnCreated(): void {
        if (!IsServer()) return;
        this.StartIntervalThink(0.5);
    }
    OnRefresh(): void {
        if (!IsServer()) return;
        this.StartIntervalThink(0.5);
    }
    OnIntervalThink(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const ab = this.GetAbility();
        if (!isValidSlardarUnit(parent) || parent.PassivesDisabled()) return;
        if (!ab || ab.IsNull() || ab.GetLevel() <= 0) return;

        const hasR = parent.HasModifier("modifier_evo_slardar_exec_r_buff");
        const radius = hasR ? ab.GetSpecialValueFor("r_radius") || 425 : ab.GetSpecialValueFor("radius") || 350;
        const maxTargets = hasR ? ab.GetSpecialValueFor("r_targets") || 2 : 1;
        const projSpeed = ab.GetSpecialValueFor("projectile_speed") || 950;

        const enemies = FindUnitsInRadius(
            parent.GetTeamNumber(),
            parent.GetAbsOrigin(),
            undefined,
            radius,
            UnitTargetTeam.ENEMY,
            UnitTargetType.HERO + UnitTargetType.BASIC,
            UnitTargetFlags.NONE,
            FindOrder.CLOSEST,
            false
        );
        const heroes: CDOTA_BaseNPC[] = [];
        const creeps: CDOTA_BaseNPC[] = [];
        for (const e of enemies) {
            if (!isValidSlardarEnemy(parent, e)) continue;
            if (e.IsHero()) { heroes.push(e); } else { creeps.push(e); }
        }
        const ordered = [...heroes, ...creeps];
        const count = Math.min(maxTargets, ordered.length);
        for (let i = 0; i < count; i++) {
            ProjectileManager.CreateTrackingProjectile({
                Target: ordered[i],
                Source: parent,
                Ability: ab,
                EffectName: "particles/units/heroes/hero_morphling/morphling_base_attack.vpcf",
                iMoveSpeed: projSpeed,
                bDodgeable: true,
                bProvidesVision: false,
                iSourceAttachment: ProjectileAttachment.ATTACK_1,
            });
        }
    }
}

@registerModifier("modifier_evo_slardar_exec_e_slow")
export class modifier_evo_slardar_exec_e_slow extends BaseModifier {
    private slowPct = 15;

    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return true; }
    IsPurgable(): boolean { return true; }
    GetTexture(): string { return "morphling_adaptive_strike_agi"; }
    OnCreated(params: { slow_pct?: number }): void {
        this.slowPct = params && params.slow_pct !== undefined ? params.slow_pct : readPosSpecial(this.GetAbility(), "slow_pct", 15);
    }
    OnRefresh(params: { slow_pct?: number }): void { this.OnCreated(params); }
    DeclareFunctions(): ModifierFunction[] { return df(["MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE"]); }
    GetModifierMoveSpeedBonus_Percentage(): number { return -(this.slowPct ?? 15); }
}

@registerAbility("evo_slardar_exec_d")
export class evo_slardar_exec_d extends BaseAbility {
    GetAOERadius(): number { return this.GetSpecialValueFor("radius") || 275; }
    OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        if (!isValidSlardarUnit(caster)) return;
        const point = this.GetCursorPosition();
        const radius = this.GetSpecialValueFor("radius") || 275;
        const duration = this.GetSpecialValueFor("duration") || 10.0;
        const dmgAmpPct = this.GetSpecialValueFor("incoming_dmg_amp");

        EmitSoundOnLocationWithCaster(point, "Hero_Slardar.Amplify_Damage", caster);
        const enemies = FindUnitsInRadius(
            caster.GetTeamNumber(),
            point,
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
            applySlardarMark(caster, enemy, this, {
                duration,
                armorReduction: 0,
                dmgAmpPct,
                isSlime: false,
                texture: "slardar_amplify_damage",
            });
        }
    }
}

@registerAbility("evo_slardar_exec_d_t3")
export class evo_slardar_exec_d_t3 extends evo_slardar_exec_d {}

@registerAbility("evo_slardar_exec_d_t4")
export class evo_slardar_exec_d_t4 extends evo_slardar_exec_d {}

@registerAbility("evo_slardar_exec_r")
export class evo_slardar_exec_r extends BaseAbility {
    OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        if (!isValidSlardarUnit(caster)) return;
        const duration = this.GetSpecialValueFor("duration") || 18.0;
        caster.EmitSound("Hero_Slardar.Sprint");
        caster.AddNewModifier(caster, this, "modifier_evo_slardar_exec_r_buff", { duration });
    }
}

@registerModifier("modifier_evo_slardar_exec_r_buff")
export class modifier_evo_slardar_exec_r_buff extends BaseModifier {
    private bonusInt = 25;
    private spellLifesteal = 15;

    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return false; }
    IsPurgable(): boolean { return false; }
    GetTexture(): string { return "ancient_apparition_chilling_touch"; }
    OnCreated(): void {
        const ab = this.GetAbility();
        this.bonusInt = readPosSpecial(ab, "bonus_int", 25);
        this.spellLifesteal = readPosSpecial(ab, "spell_lifesteal", 15);
    }
    OnRefresh(): void { this.OnCreated(); }
    DeclareFunctions(): ModifierFunction[] {
        return df(["MODIFIER_PROPERTY_STATS_INTELLECT_BONUS", "MODIFIER_EVENT_ON_TAKEDAMAGE"]);
    }
    GetModifierBonusStats_Intellect(): number { return this.bonusInt ?? 25; }
    OnTakeDamage(event: ModifierInstanceEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!isValidSlardarUnit(parent) || event.attacker !== parent || event.damage <= 0) return;
        if ((event.damage_flags & (DamageFlag.REFLECTION | DamageFlag.NO_SPELL_LIFESTEAL)) !== 0) return;
        if (!event.inflictor || event.inflictor.IsNull() || !isValidSlardarEnemy(parent, event.unit)) return;
        const heal = event.damage * ((this.spellLifesteal ?? 15) / 100);
        if (heal > 0) {
            parent.Heal(heal, this.GetAbility());
            const pfx = ParticleManager.CreateParticle(
                "particles/generic_gameplay/generic_lifesteal.vpcf",
                ParticleAttachment.ABSORIGIN_FOLLOW,
                parent
            );
            ParticleManager.ReleaseParticleIndex(pfx);
        }
    }
}
