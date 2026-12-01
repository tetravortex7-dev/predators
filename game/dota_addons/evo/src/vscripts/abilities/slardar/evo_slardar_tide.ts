import { BaseAbility, BaseModifier, registerAbility, registerModifier } from "../../lib/dota_ts_adapter";
import {
    applySlardarMark,
    df,
    ds,
    isUnitInWater,
    isValidSlardarEnemy,
    isValidSlardarUnit,
    spawnSlardarPuddle,
} from "./slardar_water";

const SCRIPT_PATH = "abilities/slardar/evo_slardar_tide";

const TIDE_MODS: readonly string[] = [
    "modifier_evo_slardar_tide_innate_passive",
    "modifier_evo_slardar_tide_innate_buff",
    "modifier_evo_slardar_tide_q_buff",
    "modifier_evo_slardar_tide_q_slow_immune",
    "modifier_evo_slardar_tide_e_passive",
    "modifier_evo_slardar_tide_r_buff",
    "modifier_evo_slardar_tide_r_phantom_strike",
];

for (const modName of TIDE_MODS) {
    LinkLuaModifier(modName, SCRIPT_PATH, LuaModifierMotionType.NONE);
}

function readPosSpecial(ab: CDOTABaseAbility | undefined, key: string, fallback: number): number {
    if (!ab || ab.IsNull()) return fallback;
    const v = ab.GetSpecialValueFor(key);
    return v > 0 ? v : fallback;
}

@registerAbility("evo_slardar_tide_innate")
export class evo_slardar_tide_innate extends BaseAbility {
    GetIntrinsicModifierName(): string { return "modifier_evo_slardar_tide_innate_passive"; }
}

@registerAbility("evo_slardar_tide_innate_t3")
export class evo_slardar_tide_innate_t3 extends evo_slardar_tide_innate {}

@registerModifier("modifier_evo_slardar_tide_innate_passive")
export class modifier_evo_slardar_tide_innate_passive extends BaseModifier {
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
            parent.RemoveModifierByName("modifier_evo_slardar_tide_innate_buff");
            return;
        }
        if (isUnitInWater(parent)) {
            const existing = parent.FindModifierByName("modifier_evo_slardar_tide_innate_buff");
            if (!existing || existing.IsNull() || existing.GetAbility() !== ab) {
                parent.AddNewModifier(parent, ab, "modifier_evo_slardar_tide_innate_buff", {});
            }
        } else {
            parent.RemoveModifierByName("modifier_evo_slardar_tide_innate_buff");
        }
    }
    OnDestroy(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (parent && !parent.IsNull() && IsValidEntity(parent)) {
            parent.RemoveModifierByName("modifier_evo_slardar_tide_innate_buff");
        }
    }
}

@registerModifier("modifier_evo_slardar_tide_innate_buff")
export class modifier_evo_slardar_tide_innate_buff extends BaseModifier {
    private maxWaterMs = 650;
    private bonusMsPct = 12;
    private hpRegen = 4;
    private bonusArmor = 3;
    private msToAsPct = 18;
    private waterEvasion = 12;
    private cachedBonusAs = 0;
    private evasionActive = true;
    private lastPos: Vector | undefined = undefined;

    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return false; }
    IsPurgable(): boolean { return false; }
    GetTexture(): string { return "slardar_seaborn_sentinel"; }
    OnCreated(): void {
        const ab = this.GetAbility();
        this.maxWaterMs = readPosSpecial(ab, "max_water_ms", 650);
        this.bonusMsPct = readPosSpecial(ab, "bonus_ms_pct", 12);
        this.hpRegen = readPosSpecial(ab, "hp_regen", 4);
        this.bonusArmor = readPosSpecial(ab, "bonus_armor", 3);
        this.msToAsPct = readPosSpecial(ab, "ms_to_as_pct", 18);
        this.waterEvasion = readPosSpecial(ab, "water_evasion", 12);
        this.cachedBonusAs = 0;
        this.evasionActive = true;
        this.lastPos = undefined;
        this.SetHasCustomTransmitterData(true);
        if (!IsServer()) return;
        this.StartIntervalThink(0.15);
        this.OnIntervalThink();
    }
    OnRefresh(): void { this.OnCreated(); }
    OnIntervalThink(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!isValidSlardarUnit(parent)) return;
        const pos = parent.GetAbsOrigin();
        const moved = this.lastPos ? pos.__sub(this.lastPos).Length2D() > 3 : false;
        this.lastPos = pos;
        const nextEvasion = isUnitInWater(parent) || moved;
        const nextAs = Math.floor(parent.GetIdealSpeed() * ((this.msToAsPct ?? 18) / 100));
        if (nextAs !== this.cachedBonusAs || nextEvasion !== this.evasionActive) {
            this.cachedBonusAs = nextAs;
            this.evasionActive = nextEvasion;
            this.SendBuffRefreshToClients();
        }
    }
    AddCustomTransmitterData(): { bonusAs: number; evasion: number } {
        return { bonusAs: this.cachedBonusAs ?? 0, evasion: this.evasionActive ? 1 : 0 };
    }
    HandleCustomTransmitterData(data: { bonusAs?: number; evasion?: number }): void {
        this.cachedBonusAs = data.bonusAs ?? 0;
        this.evasionActive = (data.evasion ?? 1) === 1;
    }
    DeclareFunctions(): ModifierFunction[] {
        return df([
            "MODIFIER_PROPERTY_MOVESPEED_LIMIT",
            "MODIFIER_PROPERTY_IGNORE_MOVESPEED_LIMIT",
            "MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE",
            "MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT",
            "MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS",
            "MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT",
            "MODIFIER_PROPERTY_EVASION_CONSTANT",
        ]);
    }
    GetModifierMoveSpeed_Limit(): number { return this.maxWaterMs ?? 650; }
    GetModifierIgnoreMovespeedLimit(): 0 | 1 { return 1; }
    GetModifierMoveSpeedBonus_Percentage(): number { return this.bonusMsPct ?? 12; }
    GetModifierConstantHealthRegen(): number { return this.hpRegen ?? 4; }
    GetModifierPhysicalArmorBonus(): number { return this.bonusArmor ?? 3; }
    GetModifierAttackSpeedBonus_Constant(): number { return this.cachedBonusAs ?? 0; }
    GetModifierEvasion_Constant(): number { return this.evasionActive ? (this.waterEvasion ?? 12) : 0; }
}

@registerAbility("evo_slardar_tide_q")
export class evo_slardar_tide_q extends BaseAbility {
    OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        if (!isValidSlardarUnit(caster)) return;
        const duration = this.GetSpecialValueFor("duration") || 4.0;
        const slowImmuneDur = this.GetSpecialValueFor("slow_immune_duration") || 2.5;
        caster.EmitSound("Hero_Slardar.Sprint");
        caster.AddNewModifier(caster, this, "modifier_evo_slardar_tide_q_buff", { duration });
        caster.AddNewModifier(caster, this, "modifier_evo_slardar_tide_q_slow_immune", { duration: slowImmuneDur });
    }
}

@registerAbility("evo_slardar_tide_q_t3")
export class evo_slardar_tide_q_t3 extends evo_slardar_tide_q {}

@registerModifier("modifier_evo_slardar_tide_q_buff")
export class modifier_evo_slardar_tide_q_buff extends BaseModifier {
    private bonusMsPct = 15;
    private inWater = false;

    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return false; }
    IsPurgable(): boolean { return true; }
    GetTexture(): string { return "slardar_sprint"; }
    GetEffectName(): string { return "particles/units/heroes/hero_slardar/slardar_sprint.vpcf"; }
    GetEffectAttachType(): ParticleAttachment { return ParticleAttachment.ABSORIGIN_FOLLOW; }
    OnCreated(): void {
        this.bonusMsPct = readPosSpecial(this.GetAbility(), "bonus_ms_pct", 15);
        this.inWater = false;
        this.SetHasCustomTransmitterData(true);
        if (!IsServer()) return;
        this.StartIntervalThink(0.15);
        this.OnIntervalThink();
    }
    OnRefresh(): void { this.OnCreated(); }
    OnIntervalThink(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!isValidSlardarUnit(parent)) return;
        const wet = isUnitInWater(parent);
        if (wet !== this.inWater) {
            this.inWater = wet;
            this.SendBuffRefreshToClients();
        }
    }
    AddCustomTransmitterData(): { wet: number } { return { wet: this.inWater ? 1 : 0 }; }
    HandleCustomTransmitterData(data: { wet?: number }): void { this.inWater = (data.wet ?? 0) === 1; }
    CheckState(): Partial<Record<ModifierState, boolean>> { return ds(["MODIFIER_STATE_NO_UNIT_COLLISION"]); }
    DeclareFunctions(): ModifierFunction[] { return df(["MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE"]); }
    GetModifierMoveSpeedBonus_Percentage(): number {
        const base = this.bonusMsPct ?? 15;
        return this.inWater ? base * 2 : base;
    }
}

@registerModifier("modifier_evo_slardar_tide_q_slow_immune")
export class modifier_evo_slardar_tide_q_slow_immune extends BaseModifier {
    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return false; }
    IsPurgable(): boolean { return true; }
    GetTexture(): string { return "slardar_sprint"; }
    CheckState(): Partial<Record<ModifierState, boolean>> { return ds(["MODIFIER_STATE_UNSLOWABLE"]); }
    DeclareFunctions(): ModifierFunction[] { return df(["MODIFIER_PROPERTY_SLOW_RESISTANCE_STACKING"]); }
    GetModifierSlowResistance_Stacking(): number { return 100; }
}

@registerAbility("evo_slardar_tide_w")
export class evo_slardar_tide_w extends BaseAbility {
    GetAOERadius(): number { return this.GetSpecialValueFor("radius") || 325; }
    OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        if (!isValidSlardarUnit(caster)) return;

        const pos = caster.GetAbsOrigin();
        const radius = this.GetSpecialValueFor("radius") || 325;
        const baseDmg = this.GetSpecialValueFor("base_damage");
        const msPct = this.GetSpecialValueFor("ms_damage_pct") / 100;
        const creepMult = this.GetSpecialValueFor("creep_mult") || 1.5;
        const stunDur = this.GetSpecialValueFor("stun_duration") || 0.85;
        const puddleRadius = this.GetSpecialValueFor("puddle_radius") || 400;
        const puddleDur = this.GetSpecialValueFor("puddle_duration") || 5.5;
        const rawDmg = baseDmg + caster.GetIdealSpeed() * msPct;

        caster.EmitSound("Hero_Slardar.Slithereen_Crush");
        const pfx = ParticleManager.CreateParticle(
            "particles/units/heroes/hero_slardar/slardar_crush.vpcf",
            ParticleAttachment.WORLDORIGIN,
            caster
        );
        ParticleManager.SetParticleControl(pfx, 0, pos);
        ParticleManager.SetParticleControl(pfx, 1, Vector(radius, radius, radius));
        ParticleManager.ReleaseParticleIndex(pfx);

        spawnSlardarPuddle(caster, this, pos, {
            radius: puddleRadius,
            duration: puddleDur,
            slowPct: 0,
            pullDelay: 0,
            pullDuration: 0,
            pullSpeed: 0,
            isSlime: false,
        });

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
            const dmg = !enemy.IsHero() ? rawDmg * creepMult : rawDmg;
            if (dmg > 0) {
                ApplyDamage({ victim: enemy, attacker: caster, ability: this, damage: dmg, damage_type: DamageTypes.PHYSICAL });
            }
            if (enemy.IsAlive()) {
                enemy.AddNewModifier(caster, this, "modifier_stunned", { duration: stunDur });
            }
        }
    }
}

@registerAbility("evo_slardar_tide_w_t3")
export class evo_slardar_tide_w_t3 extends evo_slardar_tide_w {}

@registerAbility("evo_slardar_tide_e")
export class evo_slardar_tide_e extends BaseAbility {
    GetIntrinsicModifierName(): string { return "modifier_evo_slardar_tide_e_passive"; }
}

@registerAbility("evo_slardar_tide_e_t3")
export class evo_slardar_tide_e_t3 extends evo_slardar_tide_e {}

@registerModifier("modifier_evo_slardar_tide_e_passive")
export class modifier_evo_slardar_tide_e_passive extends BaseModifier {
    private attackCount = 0;

    IsHidden(): boolean { return this.GetStackCount() <= 0; }
    IsDebuff(): boolean { return false; }
    IsPurgable(): boolean { return false; }
    RemoveOnDeath(): boolean { return false; }
    GetTexture(): string { return "slardar_bash"; }
    OnCreated(): void { this.attackCount = 0; }
    OnRefresh(): void { this.attackCount = this.attackCount ?? 0; }
    DeclareFunctions(): ModifierFunction[] { return df(["MODIFIER_EVENT_ON_ATTACK_LANDED"]); }
    OnAttackLanded(event: ModifierAttackEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!isValidSlardarUnit(parent) || event.attacker !== parent || parent.PassivesDisabled()) return;
        if (!isValidSlardarEnemy(parent, event.target)) return;
        this.recordAttackHit(event.target);
    }
    recordAttackHit(target: CDOTA_BaseNPC): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const ab = this.GetAbility();
        if (!isValidSlardarUnit(parent) || parent.PassivesDisabled() || !isValidSlardarEnemy(parent, target)) return;
        if (!ab || ab.IsNull() || ab.GetLevel() <= 0) return;

        const req = ab.GetSpecialValueFor("attacks_required") || 4;
        this.attackCount = (this.attackCount ?? 0) + 1;
        if (this.attackCount < req) {
            this.SetStackCount(this.attackCount);
            return;
        }
        this.attackCount = 0;
        this.SetStackCount(0);

        const agi = parent.IsRealHero() ? (parent as CDOTA_BaseNPC_Hero).GetAgility() : 0;
        const ms = parent.GetIdealSpeed();
        const bonusDmg =
            ab.GetSpecialValueFor("base_damage") +
            agi * (ab.GetSpecialValueFor("agi_damage_pct") / 100) +
            ms * (ab.GetSpecialValueFor("ms_damage_pct") / 100);
        const creepMult = ab.GetSpecialValueFor("creep_mult") || 1.5;
        const stunDur = ab.GetSpecialValueFor("bash_duration") || 0.7;
        const waveRadius = ab.GetSpecialValueFor("wave_radius") || 275;
        const waveBackDist = ab.GetSpecialValueFor("wave_back_distance") || 350;

        const targetPos = target.GetAbsOrigin();
        target.EmitSound("Hero_Slardar.Bash");
        const pfx = ParticleManager.CreateParticle(
            "particles/units/heroes/hero_slardar/slardar_crush.vpcf",
            ParticleAttachment.WORLDORIGIN,
            parent
        );
        ParticleManager.SetParticleControl(pfx, 0, targetPos);
        ParticleManager.SetParticleControl(pfx, 1, Vector(waveRadius, waveRadius, waveRadius));
        ParticleManager.ReleaseParticleIndex(pfx);

        target.AddNewModifier(parent, ab, "modifier_stunned", { duration: stunDur });
        const mainDmg = !target.IsHero() ? bonusDmg * creepMult : bonusDmg;
        if (mainDmg > 0) {
            ApplyDamage({ victim: target, attacker: parent, ability: ab, damage: mainDmg, damage_type: DamageTypes.PHYSICAL });
        }

        const dirRaw = targetPos.__sub(parent.GetAbsOrigin());
        dirRaw.z = 0;
        const dir = dirRaw.Length2D() > 1 ? dirRaw.Normalized() : parent.GetForwardVector();
        const candidates = FindUnitsInRadius(
            parent.GetTeamNumber(),
            targetPos,
            undefined,
            waveRadius + waveBackDist,
            UnitTargetTeam.ENEMY,
            UnitTargetType.HERO + UnitTargetType.BASIC,
            UnitTargetFlags.NONE,
            FindOrder.ANY,
            false
        );
        for (const enemy of candidates) {
            if (enemy === target || !isValidSlardarEnemy(parent, enemy)) continue;
            const rel = enemy.GetAbsOrigin().__sub(targetPos);
            rel.z = 0;
            const dist = rel.Length2D();
            const proj = rel.x * dir.x + rel.y * dir.y;
            const perp = Math.abs(rel.x * -dir.y + rel.y * dir.x);
            if (dist > waveRadius && !(proj >= 0 && proj <= waveBackDist && perp <= waveRadius * 0.65)) continue;
            const waveDmg = !enemy.IsHero() ? bonusDmg * creepMult : bonusDmg;
            if (waveDmg > 0) {
                ApplyDamage({ victim: enemy, attacker: parent, ability: ab, damage: waveDmg, damage_type: DamageTypes.PHYSICAL });
            }
        }
    }
}

@registerAbility("evo_slardar_tide_d")
export class evo_slardar_tide_d extends BaseAbility {
    OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        const target = this.GetCursorTarget();
        if (!isValidSlardarEnemy(caster, target) || target.TriggerSpellAbsorb(this)) return;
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

@registerAbility("evo_slardar_tide_d_t3")
export class evo_slardar_tide_d_t3 extends evo_slardar_tide_d {}

@registerAbility("evo_slardar_tide_r")
export class evo_slardar_tide_r extends BaseAbility {
    OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        if (!isValidSlardarUnit(caster)) return;
        const duration = this.GetSpecialValueFor("duration") || 25.0;
        caster.EmitSound("Hero_Slardar.Sprint");
        caster.AddNewModifier(caster, this, "modifier_evo_slardar_tide_r_buff", { duration });
    }
}

@registerModifier("modifier_evo_slardar_tide_r_buff")
export class modifier_evo_slardar_tide_r_buff extends BaseModifier {
    private bonusAs = 20;
    private phantomInterval = 3;
    private phantomDamagePct = 60;
    private attackCounter = 0;
    private isPhantomAttacking = false;

    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return false; }
    IsPurgable(): boolean { return false; }
    GetTexture(): string { return "naga_siren_rip_tide"; }
    OnCreated(): void {
        const ab = this.GetAbility();
        this.bonusAs = readPosSpecial(ab, "bonus_attack_speed", 20);
        this.phantomInterval = readPosSpecial(ab, "phantom_interval", 3);
        this.phantomDamagePct = readPosSpecial(ab, "phantom_damage_pct", 60);
        this.attackCounter = 0;
        this.isPhantomAttacking = false;
    }
    OnRefresh(): void {
        const prev = this.attackCounter ?? 0;
        this.OnCreated();
        this.attackCounter = prev;
    }
    DeclareFunctions(): ModifierFunction[] {
        return df(["MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT", "MODIFIER_EVENT_ON_ATTACK_LANDED"]);
    }
    GetModifierAttackSpeedBonus_Constant(): number { return this.bonusAs ?? 20; }
    OnAttackLanded(event: ModifierAttackEvent): void {
        if (!IsServer() || this.isPhantomAttacking) return;
        const parent = this.GetParent();
        if (!isValidSlardarUnit(parent) || event.attacker !== parent) return;
        const target = event.target;
        if (!isValidSlardarEnemy(parent, target)) return;

        this.attackCounter = (this.attackCounter ?? 0) + 1;
        if (this.attackCounter < (this.phantomInterval ?? 3)) return;
        this.attackCounter = 0;

        const ab = this.GetAbility();
        const pct = this.phantomDamagePct ?? 60;
        GameRules.GetGameModeEntity().SetContextThink(
            DoUniqueString("evo_slardar_tide_phantom"),
            () => {
                if (this.IsNull() || !isValidSlardarUnit(parent) || !isValidSlardarEnemy(parent, target)) {
                    return undefined;
                }
                this.isPhantomAttacking = true;
                parent.AddNewModifier(parent, ab, "modifier_evo_slardar_tide_r_phantom_strike", {
                    duration: 0.1,
                    phantom_damage_pct: pct,
                });
                parent.PerformAttack(target, true, true, true, true, false, false, true);
                parent.RemoveModifierByName("modifier_evo_slardar_tide_r_phantom_strike");
                this.isPhantomAttacking = false;
                return undefined;
            },
            0.12
        );
    }
}

@registerModifier("modifier_evo_slardar_tide_r_phantom_strike")
export class modifier_evo_slardar_tide_r_phantom_strike extends BaseModifier {
    private phantomDamagePct = 60;

    IsHidden(): boolean { return true; }
    IsPurgable(): boolean { return false; }
    OnCreated(params: { phantom_damage_pct?: number }): void {
        this.phantomDamagePct = params && params.phantom_damage_pct !== undefined ? params.phantom_damage_pct : 60;
    }
    OnRefresh(params: { phantom_damage_pct?: number }): void { this.OnCreated(params); }
    DeclareFunctions(): ModifierFunction[] { return df(["MODIFIER_PROPERTY_DAMAGEOUTGOING_PERCENTAGE"]); }
    GetModifierDamageOutgoing_Percentage(): number { return (this.phantomDamagePct ?? 60) - 100; }
}
