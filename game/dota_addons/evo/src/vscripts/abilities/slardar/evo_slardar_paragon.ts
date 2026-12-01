import { BaseAbility, BaseModifier, dotaModifierState, registerAbility, registerModifier } from "../../lib/dota_ts_adapter";
import { applySlardarMark, df, isUnitInWater, isValidSlardarEnemy, isValidSlardarUnit } from "./slardar_water";

const SCRIPT_PATH = "abilities/slardar/evo_slardar_paragon";

for (const modName of [
    "modifier_evo_slardar_paragon_innate_passive", "modifier_evo_slardar_paragon_innate_buff",
    "modifier_evo_slardar_paragon_q_buff", "modifier_evo_slardar_paragon_stat_steal_self",
    "modifier_evo_slardar_paragon_stat_steal_enemy", "modifier_evo_slardar_paragon_e_passive",
    "modifier_evo_slardar_paragon_d_passive", "modifier_evo_slardar_paragon_r_buff",
    "modifier_evo_slardar_paragon_r_slow",
]) {
    LinkLuaModifier(modName, SCRIPT_PATH, LuaModifierMotionType.NONE);
}

function kv(ab: CDOTABaseAbility | undefined, key: string, fallback: number): number {
    if (!ab || ab.IsNull()) return fallback;
    const val = ab.GetSpecialValueFor(key);
    return val > 0 ? val : fallback;
}

function isT3Ab(ab: CDOTABaseAbility | undefined): boolean {
    return ab !== undefined && !ab.IsNull() && ab.GetAbilityName().indexOf("_t3") >= 0;
}

function getAllStatsSum(unit: CDOTA_BaseNPC): number {
    if (!unit || unit.IsNull() || !unit.IsHero()) return 0;
    const hero = unit as CDOTA_BaseNPC_Hero;
    return hero.GetStrength() + hero.GetAgility() + hero.GetIntellect(false);
}

function findParagonD(caster: CDOTA_BaseNPC): CDOTABaseAbility | undefined {
    if (!caster || caster.IsNull()) return undefined;
    for (const name of ["evo_slardar_paragon_d_t3", "evo_slardar_paragon_d"]) {
        const ab = caster.FindAbilityByName(name);
        if (ab && !ab.IsNull() && ab.GetLevel() >= 1) return ab;
    }
    return undefined;
}

function getParagonMarkParams(caster: CDOTA_BaseNPC): { armorReduction: number; duration: number } {
    const dAb = findParagonD(caster);
    if (dAb) {
        const kvArmor = dAb.GetSpecialValueFor("armor_reduction");
        const kvDur = dAb.GetSpecialValueFor("mark_duration");
        const duration = kvDur > 0 ? kvDur : kv(dAb, "duration", 9.0);
        if (kvArmor > 0) return { armorReduction: kvArmor, duration };
        const fallback = [4, 6, 8, 10, 12];
        return { armorReduction: fallback[Math.min(fallback.length - 1, Math.max(0, dAb.GetLevel() - 1))], duration };
    }
    return { armorReduction: 4, duration: 9.0 };
}

function applyParagonMark(caster: CDOTA_BaseNPC, target: CDOTA_BaseNPC, sourceAb: CDOTABaseAbility, dAb: CDOTABaseAbility | undefined): void {
    const mp = getParagonMarkParams(caster);
    applySlardarMark(caster, target, sourceAb, {
        duration: mp.duration,
        armorReduction: mp.armorReduction,
        dmgAmpPct: kv(dAb, "dmg_amp_pct", 0),
        isSlime: false,
        texture: "slardar_amplify_damage",
    });
}

function dealHybridSplit(attacker: CDOTA_BaseNPC, victim: CDOTA_BaseNPC, ability: CDOTABaseAbility, total: number): void {
    if (total <= 0) return;
    const half = total * 0.5;
    ApplyDamage({ victim, attacker, ability, damage: half, damage_type: DamageTypes.PHYSICAL });
    if (victim.IsAlive()) ApplyDamage({ victim, attacker, ability, damage: half, damage_type: DamageTypes.MAGICAL });
}

function spawnCrushFx(caster: CDOTA_BaseNPC, origin: Vector, radius: number): void {
    const pfx = ParticleManager.CreateParticle("particles/units/heroes/hero_slardar/slardar_crush.vpcf", ParticleAttachment.WORLDORIGIN, caster);
    ParticleManager.SetParticleControl(pfx, 0, origin);
    ParticleManager.SetParticleControl(pfx, 1, Vector(radius, radius, radius));
    ParticleManager.ReleaseParticleIndex(pfx);
}

function findParagonEnemies(caster: CDOTA_BaseNPC, origin: Vector, radius: number): CDOTA_BaseNPC[] {
    return FindUnitsInRadius(
        caster.GetTeamNumber(), origin, undefined, radius,
        UnitTargetTeam.ENEMY, UnitTargetType.HERO + UnitTargetType.BASIC,
        UnitTargetFlags.NONE, FindOrder.ANY, false
    );
}

class ParagonPassiveBase extends BaseModifier {
    IsPurgable(): boolean { return false; }
    RemoveOnDeath(): boolean { return false; }
}

@registerAbility("evo_slardar_paragon_innate")
export class evo_slardar_paragon_innate extends BaseAbility {
    GetIntrinsicModifierName(): string { return "modifier_evo_slardar_paragon_innate_passive"; }
}

@registerAbility("evo_slardar_paragon_innate_t3")
export class evo_slardar_paragon_innate_t3 extends evo_slardar_paragon_innate {}

@registerModifier("modifier_evo_slardar_paragon_innate_passive")
export class modifier_evo_slardar_paragon_innate_passive extends ParagonPassiveBase {
    private resistPct = 50;

    IsHidden(): boolean { return true; }
    OnCreated(): void {
        this.resistPct = kv(this.GetAbility(), "slow_knockback_resist", 50);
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
            parent.RemoveModifierByName("modifier_evo_slardar_paragon_innate_buff");
            return;
        }
        if (isUnitInWater(parent)) {
            const existing = parent.FindModifierByName("modifier_evo_slardar_paragon_innate_buff");
            if (!existing || existing.IsNull() || existing.GetAbility() !== ab) {
                parent.RemoveModifierByName("modifier_evo_slardar_paragon_innate_buff");
                parent.AddNewModifier(parent, ab, "modifier_evo_slardar_paragon_innate_buff", {});
            }
        } else {
            parent.RemoveModifierByName("modifier_evo_slardar_paragon_innate_buff");
        }
    }
    OnDestroy(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (parent && !parent.IsNull() && IsValidEntity(parent)) parent.RemoveModifierByName("modifier_evo_slardar_paragon_innate_buff");
    }
    CheckState(): Partial<Record<ModifierState, boolean>> {
        const parent = this.GetParent();
        if (!parent || parent.IsNull() || parent.PassivesDisabled()) return {};
        return parent.HasModifier("modifier_evo_slardar_paragon_r_buff") ? { [dotaModifierState("MODIFIER_STATE_CANNOT_BE_MOTION_CONTROLLED")]: true } : {};
    }
    DeclareFunctions(): ModifierFunction[] {
        return df(["MODIFIER_PROPERTY_SLOW_RESISTANCE_STACKING", "MODIFIER_PROPERTY_KNOCKBACK_AMPLIFICATION_PERCENTAGE"]);
    }
    GetModifierSlowResistance_Stacking(): number {
        const parent = this.GetParent();
        if (!parent || parent.IsNull() || parent.PassivesDisabled()) return 0;
        return parent.HasModifier("modifier_evo_slardar_paragon_r_buff") ? 100 : this.resistPct ?? 50;
    }
    GetModifierKnockbackAmplification_Percentage(): number {
        const parent = this.GetParent();
        if (!parent || parent.IsNull() || parent.PassivesDisabled()) return 0;
        return parent.HasModifier("modifier_evo_slardar_paragon_r_buff") ? -100 : -(this.resistPct ?? 50);
    }
}

@registerModifier("modifier_evo_slardar_paragon_innate_buff")
export class modifier_evo_slardar_paragon_innate_buff extends BaseModifier {
    private bonusMsPct = 12;
    private hpRegen = 5;
    private bonusArmor = 3;

    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return false; }
    IsPurgable(): boolean { return false; }
    GetTexture(): string { return "slardar_seaborn_sentinel"; }
    OnCreated(): void {
        const ab = this.GetAbility();
        const isT3 = isT3Ab(ab);
        this.bonusMsPct = kv(ab, "bonus_ms_pct", isT3 ? 15 : 12);
        this.hpRegen = kv(ab, "hp_regen", isT3 ? 8 : 5);
        this.bonusArmor = kv(ab, "bonus_armor", isT3 ? 5 : 3);
    }
    OnRefresh(): void { this.OnCreated(); }
    DeclareFunctions(): ModifierFunction[] {
        return df(["MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE", "MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT", "MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS"]);
    }
    GetModifierMoveSpeedBonus_Percentage(): number { return this.bonusMsPct ?? 12; }
    GetModifierConstantHealthRegen(): number { return this.hpRegen ?? 5; }
    GetModifierPhysicalArmorBonus(): number { return this.bonusArmor ?? 3; }
}

@registerAbility("evo_slardar_paragon_q")
export class evo_slardar_paragon_q extends BaseAbility {
    OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        if (!isValidSlardarUnit(caster)) return;
        caster.EmitSound("Hero_Slardar.Sprint");
        caster.AddNewModifier(caster, this, "modifier_evo_slardar_paragon_q_buff", { duration: kv(this, "duration", 4.0) });
    }
}

@registerAbility("evo_slardar_paragon_q_t3")
export class evo_slardar_paragon_q_t3 extends evo_slardar_paragon_q {}

@registerModifier("modifier_evo_slardar_paragon_q_buff")
export class modifier_evo_slardar_paragon_q_buff extends BaseModifier {
    private bonusMsPct = 13;
    private onHitPct = 10;
    private stealDur = 10.0;

    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return false; }
    IsPurgable(): boolean { return true; }
    GetTexture(): string { return "slardar_sprint"; }
    GetEffectName(): string { return "particles/units/heroes/hero_slardar/slardar_sprint.vpcf"; }
    GetEffectAttachType(): ParticleAttachment { return ParticleAttachment.ABSORIGIN_FOLLOW; }
    OnCreated(): void {
        const ab = this.GetAbility();
        const isT3 = isT3Ab(ab);
        const lvl = ab && !ab.IsNull() ? Math.max(1, ab.GetLevel()) : 1;
        this.bonusMsPct = kv(ab, "bonus_ms_pct", (isT3 ? 13 : 10) + lvl * 3);
        this.onHitPct = kv(ab, "all_stats_onhit_pct", isT3 ? 14 : 10);
        this.stealDur = kv(ab, "steal_duration", 10.0);
    }
    OnRefresh(): void { this.OnCreated(); }
    CheckState(): Partial<Record<ModifierState, boolean>> { return { [dotaModifierState("MODIFIER_STATE_NO_UNIT_COLLISION")]: true }; }
    DeclareFunctions(): ModifierFunction[] { return df(["MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE", "MODIFIER_EVENT_ON_ATTACK_LANDED"]); }
    GetModifierMoveSpeedBonus_Percentage(): number { return this.bonusMsPct ?? 13; }
    OnAttackLanded(event: ModifierAttackEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const ab = this.GetAbility();
        if (!isValidSlardarUnit(parent) || !ab || ab.IsNull() || event.attacker !== parent) return;
        const target = event.target;
        if (!isValidSlardarEnemy(parent, target)) return;

        const targetMarked = target.HasModifier("modifier_evo_slardar_mark");
        dealHybridSplit(parent, target, ab, getAllStatsSum(parent) * ((this.onHitPct ?? 10) / 100));
        if (targetMarked) {
            const dur = this.stealDur ?? 10.0;
            this.addStealStack(parent, parent, ab, "modifier_evo_slardar_paragon_stat_steal_self", dur);
            if (target.IsAlive()) this.addStealStack(parent, target, ab, "modifier_evo_slardar_paragon_stat_steal_enemy", dur);
        }
    }
    private addStealStack(caster: CDOTA_BaseNPC, target: CDOTA_BaseNPC, ab: CDOTABaseAbility, modName: string, duration: number): void {
        const cur = target.FindModifierByName(modName);
        const next = (cur && !cur.IsNull() ? cur.GetStackCount() : 0) + 1;
        const mod = target.AddNewModifier(caster, ab, modName, { duration });
        if (mod && !mod.IsNull()) mod.SetStackCount(next);
    }
}

class ParagonStatStealBase extends BaseModifier {
    protected sign = 1;

    DeclareFunctions(): ModifierFunction[] {
        return df(["MODIFIER_PROPERTY_STATS_STRENGTH_BONUS", "MODIFIER_PROPERTY_STATS_AGILITY_BONUS", "MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"]);
    }
    GetModifierBonusStats_Strength(): number { return this.sign * this.GetStackCount(); }
    GetModifierBonusStats_Agility(): number { return this.sign * this.GetStackCount(); }
    GetModifierBonusStats_Intellect(): number { return this.sign * this.GetStackCount(); }
}

@registerModifier("modifier_evo_slardar_paragon_stat_steal_self")
export class modifier_evo_slardar_paragon_stat_steal_self extends ParagonStatStealBase {
    OnCreated(): void { this.sign = 1; }
    OnRefresh(): void { this.sign = 1; }
    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return false; }
    IsPurgable(): boolean { return false; }
    GetTexture(): string { return "slardar_sprint"; }
}

@registerModifier("modifier_evo_slardar_paragon_stat_steal_enemy")
export class modifier_evo_slardar_paragon_stat_steal_enemy extends ParagonStatStealBase {
    OnCreated(): void { this.sign = -1; }
    OnRefresh(): void { this.sign = -1; }
    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return true; }
    IsPurgable(): boolean { return false; }
    GetTexture(): string { return "slardar_amplify_damage"; }
}

@registerAbility("evo_slardar_paragon_w")
export class evo_slardar_paragon_w extends BaseAbility {
    GetAOERadius(): number { return kv(this, "radius", 340); }
    OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        if (!isValidSlardarUnit(caster)) return;

        const isT3 = isT3Ab(this);
        const radius = kv(this, "radius", 340);
        const physDmg = this.GetSpecialValueFor("phys_damage");
        const magicDmg = getAllStatsSum(caster) * (kv(this, "all_stats_magic_pct", isT3 ? 35 : 25) / 100);
        const stunDur = kv(this, "stun_duration", isT3 ? 1.1 : 0.95);
        const origin = caster.GetAbsOrigin();

        caster.EmitSound("Hero_Slardar.Slithereen_Crush");
        spawnCrushFx(caster, origin, radius);

        const dAb = findParagonD(caster);
        for (const enemy of findParagonEnemies(caster, origin, radius)) {
            if (!isValidSlardarEnemy(caster, enemy)) continue;
            if (physDmg > 0) ApplyDamage({ victim: enemy, attacker: caster, ability: this, damage: physDmg, damage_type: DamageTypes.PHYSICAL });
            if (magicDmg > 0 && enemy.IsAlive()) ApplyDamage({ victim: enemy, attacker: caster, ability: this, damage: magicDmg, damage_type: DamageTypes.MAGICAL });
            if (enemy.IsAlive()) {
                enemy.AddNewModifier(caster, this, "modifier_stunned", { duration: stunDur });
                if (dAb) applyParagonMark(caster, enemy, dAb, dAb);
            }
        }
    }
}

@registerAbility("evo_slardar_paragon_w_t3")
export class evo_slardar_paragon_w_t3 extends evo_slardar_paragon_w {}

@registerAbility("evo_slardar_paragon_e")
export class evo_slardar_paragon_e extends BaseAbility {
    GetIntrinsicModifierName(): string { return "modifier_evo_slardar_paragon_e_passive"; }
}

@registerAbility("evo_slardar_paragon_e_t3")
export class evo_slardar_paragon_e_t3 extends evo_slardar_paragon_e {}

@registerModifier("modifier_evo_slardar_paragon_e_passive")
export class modifier_evo_slardar_paragon_e_passive extends ParagonPassiveBase {
    private attackCount = 0;

    IsHidden(): boolean { return true; }
    OnCreated(): void { this.attackCount = 0; }
    OnRefresh(): void { if (this.attackCount === undefined) this.attackCount = 0; }
    DeclareFunctions(): ModifierFunction[] { return df(["MODIFIER_EVENT_ON_ATTACK_LANDED"]); }
    OnAttackLanded(event: ModifierAttackEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const ab = this.GetAbility();
        if (!isValidSlardarUnit(parent) || !ab || ab.IsNull() || ab.GetLevel() < 1) return;
        if (event.attacker !== parent || parent.PassivesDisabled()) return;
        const target = event.target;
        if (!isValidSlardarEnemy(parent, target)) return;

        this.attackCount = (this.attackCount ?? 0) + 1;
        if (this.attackCount < kv(ab, "attacks_required", 4)) return;
        this.attackCount = 0;

        const isT3 = isT3Ab(ab);
        const stunDur = kv(ab, "stun_duration", 0.7);
        const dmgPct = kv(ab, "all_stats_dmg_pct", isT3 ? 32 : 22) / 100;
        const pulseRadius = kv(ab, "pulse_radius", 300);
        const healPct = kv(ab, "heal_all_stats_pct", 10) / 100;
        const allStats = getAllStatsSum(parent);
        const bonusDmg = ab.GetSpecialValueFor("base_damage") + allStats * dmgPct;
        const targetPos = target.GetAbsOrigin();

        target.EmitSound("Hero_Slardar.Bash");
        if (bonusDmg > 0) {
            if (parent.HasModifier("modifier_evo_slardar_paragon_r_buff")) {
                ApplyDamage({ victim: target, attacker: parent, ability: ab, damage: bonusDmg, damage_type: DamageTypes.PURE });
            } else {
                dealHybridSplit(parent, target, ab, bonusDmg);
            }
        }
        if (target.IsAlive()) target.AddNewModifier(parent, ab, "modifier_stunned", { duration: stunDur });
        spawnCrushFx(parent, targetPos, pulseRadius);

        const dAb = findParagonD(parent);
        const markSource = dAb ?? ab;
        if (isValidSlardarEnemy(parent, target)) applyParagonMark(parent, target, markSource, dAb);

        let markedHeroes = 0;
        for (const enemy of findParagonEnemies(parent, targetPos, pulseRadius)) {
            if (!isValidSlardarEnemy(parent, enemy)) continue;
            applyParagonMark(parent, enemy, markSource, dAb);
            if (enemy.IsHero() && enemy.HasModifier("modifier_evo_slardar_mark")) markedHeroes += 1;
        }
        if (markedHeroes > 0) {
            const healAmt = allStats * healPct * markedHeroes;
            if (healAmt > 0) parent.Heal(healAmt, ab);
        }
    }
}

@registerAbility("evo_slardar_paragon_d")
export class evo_slardar_paragon_d extends BaseAbility {
    GetIntrinsicModifierName(): string { return "modifier_evo_slardar_paragon_d_passive"; }
}

@registerAbility("evo_slardar_paragon_d_t3")
export class evo_slardar_paragon_d_t3 extends evo_slardar_paragon_d {}

@registerModifier("modifier_evo_slardar_paragon_d_passive")
export class modifier_evo_slardar_paragon_d_passive extends ParagonPassiveBase {
    private cachedBonus = 0;

    IsHidden(): boolean { return true; }
    OnCreated(): void {
        this.cachedBonus = 0;
        if (!IsServer()) return;
        this.OnIntervalThink();
        this.StartIntervalThink(0.2);
    }
    OnRefresh(): void { if (IsServer()) this.OnIntervalThink(); }
    OnIntervalThink(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const ab = this.GetAbility();
        if (!parent || parent.IsNull() || !IsValidEntity(parent) || parent.PassivesDisabled() || !ab || ab.IsNull() || ab.GetLevel() < 1) {
            this.cachedBonus = 0;
            this.SetStackCount(0);
            return;
        }
        const bonus = (kv(ab, "all_stats_resist_pct", 11) / 100) * getAllStatsSum(parent);
        this.cachedBonus = bonus;
        this.SetStackCount(Math.round(bonus * 100));
    }
    private getCachedResist(): number {
        const parent = this.GetParent();
        if (!parent || parent.IsNull() || parent.PassivesDisabled()) return 0;
        return IsServer() ? this.cachedBonus ?? 0 : this.GetStackCount() / 100;
    }
    DeclareFunctions(): ModifierFunction[] {
        return df(["MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS", "MODIFIER_PROPERTY_MAGICAL_RESISTANCE_BONUS"]);
    }
    GetModifierPhysicalArmorBonus(): number { return this.getCachedResist(); }
    GetModifierMagicalResistanceBonus(): number { return this.getCachedResist(); }
}

@registerAbility("evo_slardar_paragon_r")
export class evo_slardar_paragon_r extends BaseAbility {
    OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        if (!isValidSlardarUnit(caster)) return;
        caster.EmitSound("Hero_Slardar.Amplify_Damage");
        caster.AddNewModifier(caster, this, "modifier_evo_slardar_paragon_r_buff", { duration: kv(this, "duration", 25.0) });
    }
}

@registerModifier("modifier_evo_slardar_paragon_r_buff")
export class modifier_evo_slardar_paragon_r_buff extends BaseModifier {
    private bonusAs = 45;
    private slowPct = 45;
    private slowDur = 2.0;

    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return false; }
    IsPurgable(): boolean { return false; }
    GetTexture(): string { return "tidehunter_ravage"; }
    OnCreated(): void {
        const ab = this.GetAbility();
        this.bonusAs = kv(ab, "bonus_attack_speed", 45);
        this.slowPct = kv(ab, "slow_pct", 45);
        this.slowDur = kv(ab, "slow_duration", 2.0);
    }
    OnRefresh(): void { this.OnCreated(); }
    DeclareFunctions(): ModifierFunction[] { return df(["MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT", "MODIFIER_EVENT_ON_ATTACK_LANDED"]); }
    GetModifierAttackSpeedBonus_Constant(): number { return this.bonusAs ?? 45; }
    OnAttackLanded(event: ModifierAttackEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const ab = this.GetAbility();
        if (!isValidSlardarUnit(parent) || !ab || ab.IsNull() || event.attacker !== parent) return;
        const target = event.target;
        if (!isValidSlardarEnemy(parent, target)) return;
        target.AddNewModifier(parent, ab, "modifier_evo_slardar_paragon_r_slow", { duration: this.slowDur ?? 2.0, slow_pct: this.slowPct ?? 45 });
    }
}

@registerModifier("modifier_evo_slardar_paragon_r_slow")
export class modifier_evo_slardar_paragon_r_slow extends BaseModifier {
    private slowPct = 45;

    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return true; }
    IsPurgable(): boolean { return true; }
    GetTexture(): string { return "tidehunter_gush"; }
    OnCreated(params: { slow_pct?: number }): void {
        this.slowPct = params && params.slow_pct !== undefined ? params.slow_pct : kv(this.GetAbility(), "slow_pct", 45);
    }
    OnRefresh(params: { slow_pct?: number }): void { this.OnCreated(params); }
    DeclareFunctions(): ModifierFunction[] { return df(["MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE"]); }
    GetModifierMoveSpeedBonus_Percentage(): number { return -(this.slowPct ?? 45); }
}
