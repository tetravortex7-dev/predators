import { BaseItem, BaseModifier, dotaModifierFunction, dotaModifierState, registerItem, registerModifier } from "../../lib/dota_ts_adapter";
import { applyBonusBarrierDamage, destroyTargetBarriers, isValidUnit, isWardOrBioTurret } from "../item_helpers";

const SCRIPT_PATH = "items/t5/evo_t5_signature_off_b";
const df = (names: string[]): ModifierFunction[] => names.map((n) => dotaModifierFunction(n));
const readSpecial = (ab: CDOTABaseAbility | undefined, key: string, fallback: number): number => (!ab || ab.IsNull() ? fallback : (ab.GetSpecialValueFor(key) !== 0 ? ab.GetSpecialValueFor(key) : fallback));

for (const modName of [
    "modifier_evo_thors_hammer_passive",
    "modifier_evo_thors_hammer_break",
    "modifier_evo_boomerang_of_luck_passive",
    "modifier_evo_boomerang_of_luck_speed",
    "modifier_evo_polar_spear_passive",
    "modifier_evo_polar_spear_speed",
]) LinkLuaModifier(modName, SCRIPT_PATH, LuaModifierMotionType.NONE);

function isPrimaryCopy(unit: CDOTA_BaseNPC, item: CDOTABaseAbility | undefined): boolean {
    if (!item || item.IsNull() || !IsValidEntity(item)) return false;
    const itemName = item.GetAbilityName();
    for (let slot = 0; slot <= 5; slot++) {
        const slotItem = unit.GetItemInSlot(slot);
        if (slotItem && !slotItem.IsNull() && IsValidEntity(slotItem) && slotItem.GetAbilityName() === itemName) return slotItem === item;
    }
    return false;
}

function isValidCombatTarget(parent: CDOTA_BaseNPC, target: CBaseEntity | undefined): target is CDOTA_BaseNPC {
    return isValidUnit(target) && target.IsAlive() && !target.IsBuilding() && !target.IsOther() && target.GetTeamNumber() !== parent.GetTeamNumber();
}

function tryApplyRangedKnockbackAndSpeed(
    parent: CDOTA_BaseNPC,
    target: CBaseEntity | undefined,
    ab: CDOTABaseAbility,
    targetIcd: Map<EntityIndex, number>,
    dist: number,
    msDur: number,
    icd: number,
    speedModName: string
): void {
    if (!isValidUnit(parent) || parent.IsIllusion() || isWardOrBioTurret(parent) || !parent.IsRangedAttacker()) return;
    if (!isValidUnit(target) || !target.IsAlive() || !target.IsRealHero() || target.GetTeamNumber() === parent.GetTeamNumber()) return;
    if (target.IsInvulnerable() || target.IsOutOfGame()) return;

    const now = GameRules.GetDOTATime(false, false);
    const tIdx = target.entindex();
    if (now - (targetIcd.get(tIdx) ?? -999) < icd) return;
    targetIcd.set(tIdx, now);

    const targetPos = target.GetAbsOrigin();
    const dir = (targetPos - parent.GetAbsOrigin()) as Vector;
    dir.z = 0;
    const norm = dir.Length2D() > 0.001 ? dir.Normalized() : parent.GetForwardVector();
    FindClearSpaceForUnit(target, Vector(targetPos.x + norm.x * dist, targetPos.y + norm.y * dist, targetPos.z), true);
    parent.AddNewModifier(parent, ab, speedModName, { duration: msDur });
}

@registerItem("item_evo_thors_hammer")
export class item_evo_thors_hammer extends BaseItem {
    public GetIntrinsicModifierName(): string { return "modifier_evo_thors_hammer_passive"; }

    public OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        const target = this.GetCursorTarget();
        if (!isValidUnit(caster) || !isValidUnit(target) || !target.IsAlive()) return;
        caster.EmitSound("DOTA_Item.HavocHammer.Cast");
        ProjectileManager.CreateTrackingProjectile({
            Target: target,
            Source: caster,
            Ability: this,
            EffectName: "particles/items2_fx/khanda_break_projectileshot_projectile.vpcf",
            iMoveSpeed: readSpecial(this, "projectile_speed", 1600),
            bDodgeable: true,
            bProvidesVision: false,
        });
    }

    public OnProjectileHit(target: CDOTA_BaseNPC | undefined, _location: Vector): boolean {
        if (!IsServer()) return true;
        const caster = this.GetCaster();
        if (!isValidUnit(caster) || !isValidUnit(target) || !target.IsAlive() || target.TriggerSpellAbsorb(this)) return true;
        target.EmitSound("DOTA_Item.SilverEdge.Target");
        const pfx = ParticleManager.CreateParticle("particles/items5_fx/havoc_hammer.vpcf", ParticleAttachment.ABSORIGIN_FOLLOW, target);
        ParticleManager.SetParticleControl(pfx, 1, Vector(250, 250, 250));
        ParticleManager.ReleaseParticleIndex(pfx);

        destroyTargetBarriers(target, readSpecial(this, "active_barrier_destroy", 500));
        target.AddNewModifier(caster, this, "modifier_evo_thors_hammer_break", { duration: readSpecial(this, "break_duration", 3) });

        const str = caster.IsHero() ? caster.GetStrength() : 0;
        const dmg = readSpecial(this, "active_base_damage", 120) + str * (readSpecial(this, "active_str_pct", 100) / 100);
        ApplyDamage({ victim: target, attacker: caster, ability: this, damage: dmg, damage_type: DamageTypes.PHYSICAL });
        return true;
    }
}

@registerModifier("modifier_evo_thors_hammer_passive")
export class modifier_evo_thors_hammer_passive extends BaseModifier {
    private bonusDamage!: number; private bonusStrength!: number;
    private shatterMeleePct!: number; private shatterRangedPct!: number;
    private shatterCreepCap!: number; private barrierBonusPct!: number;
    public IsHidden(): boolean { return true; }
    public IsPurgable(): boolean { return false; }
    public RemoveOnDeath(): boolean { return false; }
    public GetAttributes(): ModifierAttribute { return ModifierAttribute.MULTIPLE; }
    public OnCreated(): void {
        const ab = this.GetAbility();
        this.bonusDamage = readSpecial(ab, "bonus_damage", 55); this.bonusStrength = readSpecial(ab, "bonus_strength", 24);
        this.shatterMeleePct = readSpecial(ab, "shatter_melee_pct", 5); this.shatterRangedPct = readSpecial(ab, "shatter_ranged_pct", 3);
        this.shatterCreepCap = readSpecial(ab, "shatter_creep_cap", 80); this.barrierBonusPct = readSpecial(ab, "barrier_bonus_pct", 80);
    }
    public OnRefresh(): void { this.OnCreated(); }
    public DeclareFunctions(): ModifierFunction[] {
        return df(["MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE", "MODIFIER_PROPERTY_STATS_STRENGTH_BONUS", "MODIFIER_EVENT_ON_ATTACK_LANDED"]);
    }
    public GetModifierPreAttack_BonusDamage(): number { return this.bonusDamage ?? 55; }
    public GetModifierBonusStats_Strength(): number { return this.bonusStrength ?? 24; }
    public OnAttackLanded(event: ModifierAttackEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent(); const ab = this.GetAbility();
        if (!isValidUnit(parent) || parent.IsIllusion() || isWardOrBioTurret(parent)) return;
        if (!ab || ab.IsNull() || !isPrimaryCopy(parent, ab) || event.attacker !== parent || !isValidCombatTarget(parent, event.target)) return;
        const pct = parent.IsRangedAttacker() ? (this.shatterRangedPct ?? 3) : (this.shatterMeleePct ?? 5);
        let shatterDmg = event.target.GetHealth() * (pct / 100);
        if (!event.target.IsRealHero()) shatterDmg = Math.min(shatterDmg, this.shatterCreepCap ?? 80);
        const totalDmg = (event.damage > 0 ? event.damage : (event.original_damage ?? 0)) + Math.max(0, shatterDmg);
        if (totalDmg > 0) applyBonusBarrierDamage(event.target, totalDmg * ((this.barrierBonusPct ?? 80) / 100), "any");
        if (shatterDmg > 0) ApplyDamage({ victim: event.target, attacker: parent, ability: ab, damage: shatterDmg, damage_type: DamageTypes.PHYSICAL });
    }
}

@registerModifier("modifier_evo_thors_hammer_break")
export class modifier_evo_thors_hammer_break extends BaseModifier {
    public IsHidden(): boolean { return false; }
    public IsDebuff(): boolean { return true; }
    public IsPurgable(): boolean { return false; }
    public IsPurgeException(): boolean { return false; }
    public GetTexture(): string { return "item_thors_hammer"; }
    public CheckState(): Partial<Record<ModifierState, boolean>> { return { [dotaModifierState("MODIFIER_STATE_PASSIVES_DISABLED")]: true }; }
}

class EvoSpeedBuffBase extends BaseModifier {
    protected msPct!: number;
    protected getDefaultMs(): number { return 6; }
    public IsHidden(): boolean { return false; }
    public IsDebuff(): boolean { return false; }
    public IsPurgable(): boolean { return true; }
    public OnCreated(): void { this.msPct = readSpecial(this.GetAbility(), "ms_buff_pct", this.getDefaultMs()); }
    public OnRefresh(): void { this.OnCreated(); }
    public DeclareFunctions(): ModifierFunction[] { return df(["MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE"]); }
    public GetModifierMoveSpeedBonus_Percentage(): number { return this.msPct ?? this.getDefaultMs(); }
}

@registerItem("item_evo_boomerang_of_luck")
export class item_evo_boomerang_of_luck extends BaseItem {
    public GetIntrinsicModifierName(): string { return "modifier_evo_boomerang_of_luck_passive"; }
}

@registerModifier("modifier_evo_boomerang_of_luck_passive")
export class modifier_evo_boomerang_of_luck_passive extends BaseModifier {
    private bonusAgility!: number; private bonusDamage!: number; private bonusAttackSpeed!: number;
    private bonusMoveSpeedPct!: number; private knockbackDist!: number; private msBuffDuration!: number;
    private knockbackIcd!: number; private targetIcd!: Map<EntityIndex, number>;
    public IsHidden(): boolean { return true; }
    public IsPurgable(): boolean { return false; }
    public RemoveOnDeath(): boolean { return false; }
    public GetAttributes(): ModifierAttribute { return ModifierAttribute.MULTIPLE; }
    public OnCreated(): void { this.initValues(); this.targetIcd = new Map(); }
    public OnRefresh(): void { this.initValues(); this.targetIcd = this.targetIcd ?? new Map(); }
    private initValues(): void {
        const ab = this.GetAbility();
        this.bonusAgility = readSpecial(ab, "bonus_agility", 16); this.bonusDamage = readSpecial(ab, "bonus_damage", 15);
        this.bonusAttackSpeed = readSpecial(ab, "bonus_attack_speed", 30); this.bonusMoveSpeedPct = readSpecial(ab, "bonus_move_speed_pct", 10);
        this.knockbackDist = readSpecial(ab, "knockback_distance", 50); this.msBuffDuration = readSpecial(ab, "ms_buff_duration", 2);
        this.knockbackIcd = readSpecial(ab, "knockback_icd", 2.5);
    }
    public DeclareFunctions(): ModifierFunction[] {
        return df(["MODIFIER_PROPERTY_STATS_AGILITY_BONUS", "MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE", "MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT", "MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE", "MODIFIER_EVENT_ON_ATTACK_LANDED"]);
    }
    public GetModifierBonusStats_Agility(): number { return this.bonusAgility ?? 16; }
    public GetModifierPreAttack_BonusDamage(): number { return this.bonusDamage ?? 15; }
    public GetModifierAttackSpeedBonus_Constant(): number { return this.bonusAttackSpeed ?? 30; }
    public GetModifierMoveSpeedBonus_Percentage(): number { return this.bonusMoveSpeedPct ?? 10; }
    public OnAttackLanded(event: ModifierAttackEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent(); const ab = this.GetAbility();
        if (!isValidUnit(parent) || !ab || ab.IsNull() || event.attacker !== parent || !isPrimaryCopy(parent, ab)) return;
        if (parent.HasItemInInventory("item_evo_polar_spear")) return;
        tryApplyRangedKnockbackAndSpeed(parent, event.target, ab, this.targetIcd, this.knockbackDist ?? 50, this.msBuffDuration ?? 2, this.knockbackIcd ?? 2.5, "modifier_evo_boomerang_of_luck_speed");
    }
}

@registerModifier("modifier_evo_boomerang_of_luck_speed")
export class modifier_evo_boomerang_of_luck_speed extends EvoSpeedBuffBase {
    protected getDefaultMs(): number { return 6; }
    public GetTexture(): string { return "item_boomerang_of_luck"; }
}

@registerItem("item_evo_polar_spear")
export class item_evo_polar_spear extends BaseItem {
    public GetIntrinsicModifierName(): string { return "modifier_evo_polar_spear_passive"; }

    public OnProjectileHit_ExtraData(target: CDOTA_BaseNPC | undefined, _location: Vector, extraData: { dmg?: number }): boolean {
        if (!IsServer()) return true;
        const caster = this.GetCaster();
        if (!isValidUnit(caster) || !caster.IsRangedAttacker() || !isValidCombatTarget(caster, target)) return true;
        const dmg = extraData.dmg ?? 30;
        if (dmg > 0) ApplyDamage({ victim: target, attacker: caster, ability: this, damage: dmg, damage_type: DamageTypes.PHYSICAL });
        if (caster.IsAlive() && target.IsAlive() && target.IsRealHero()) {
            const passive = caster.FindModifierByName("modifier_evo_polar_spear_passive") as modifier_evo_polar_spear_passive | undefined;
            if (passive && !passive.IsNull()) passive.applyKnockbackAndSpeed(target);
        }
        return true;
    }
}

@registerModifier("modifier_evo_polar_spear_passive")
export class modifier_evo_polar_spear_passive extends BaseModifier {
    private bonusAgility!: number; private bonusDamage!: number; private bonusAttackSpeed!: number;
    private bonusMoveSpeedPct!: number; private rangedAttackRange!: number; private volleyChance!: number;
    private volleyCount!: number; private volleyRangeBonus!: number; private volleyAngle!: number;
    private volleyBonusDamage!: number; private volleyDamagePct!: number; private knockbackDist!: number;
    private msBuffDuration!: number; private knockbackIcd!: number;
    private targetIcd!: Map<EntityIndex, number>; private proccedRecords!: Set<number>;

    public IsHidden(): boolean { return true; }
    public IsPurgable(): boolean { return false; }
    public RemoveOnDeath(): boolean { return false; }
    public GetAttributes(): ModifierAttribute { return ModifierAttribute.MULTIPLE; }
    public OnCreated(): void { this.initValues(); this.targetIcd = new Map(); this.proccedRecords = new Set(); }
    public OnRefresh(): void { this.initValues(); this.targetIcd = this.targetIcd ?? new Map(); this.proccedRecords = this.proccedRecords ?? new Set(); }

    private initValues(): void {
        const ab = this.GetAbility();
        this.bonusAgility = readSpecial(ab, "bonus_agility", 32); this.bonusDamage = readSpecial(ab, "bonus_damage", 40);
        this.bonusAttackSpeed = readSpecial(ab, "bonus_attack_speed", 35); this.bonusMoveSpeedPct = readSpecial(ab, "bonus_move_speed_pct", 10);
        this.rangedAttackRange = readSpecial(ab, "ranged_attack_range", 100); this.volleyChance = readSpecial(ab, "volley_chance", 35);
        this.volleyCount = readSpecial(ab, "volley_count", 2); this.volleyRangeBonus = readSpecial(ab, "volley_range_bonus", 150);
        this.volleyAngle = readSpecial(ab, "volley_angle", 120); this.volleyBonusDamage = readSpecial(ab, "volley_bonus_damage", 30);
        this.volleyDamagePct = readSpecial(ab, "volley_damage_pct", 80); this.knockbackDist = readSpecial(ab, "knockback_distance", 65);
        this.msBuffDuration = readSpecial(ab, "ms_buff_duration", 2); this.knockbackIcd = readSpecial(ab, "knockback_icd", 2.2);
    }

    public applyKnockbackAndSpeed(target: CBaseEntity | undefined): void {
        const parent = this.GetParent(); const ab = this.GetAbility();
        if (!isValidUnit(parent) || !ab || ab.IsNull()) return;
        tryApplyRangedKnockbackAndSpeed(parent, target, ab, this.targetIcd, this.knockbackDist ?? 65, this.msBuffDuration ?? 2, this.knockbackIcd ?? 2.2, "modifier_evo_polar_spear_speed");
    }

    public DeclareFunctions(): ModifierFunction[] {
        return df([
            "MODIFIER_PROPERTY_STATS_AGILITY_BONUS", "MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE", "MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT",
            "MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE", "MODIFIER_PROPERTY_ATTACK_RANGE_BONUS", "MODIFIER_PROPERTY_PROCATTACK_BONUS_DAMAGE_PHYSICAL",
            "MODIFIER_EVENT_ON_ATTACK", "MODIFIER_EVENT_ON_ATTACK_LANDED", "MODIFIER_EVENT_ON_ATTACK_RECORD_DESTROY",
        ]);
    }

    public GetModifierBonusStats_Agility(): number { return this.bonusAgility ?? 32; }
    public GetModifierPreAttack_BonusDamage(): number { return this.bonusDamage ?? 40; }
    public GetModifierAttackSpeedBonus_Constant(): number { return this.bonusAttackSpeed ?? 35; }
    public GetModifierMoveSpeedBonus_Percentage(): number { return this.bonusMoveSpeedPct ?? 10; }
    public GetModifierAttackRangeBonus(): number {
        const parent = this.GetParent();
        if (!isValidUnit(parent) || !parent.IsRangedAttacker() || !isPrimaryCopy(parent, this.GetAbility())) return 0;
        return this.rangedAttackRange ?? 100;
    }
    public GetModifierProcAttack_BonusDamage_Physical(event: ModifierAttackEvent): number {
        if (!IsServer()) return 0;
        const parent = this.GetParent();
        if (!isValidUnit(parent) || parent.IsIllusion() || !parent.IsRangedAttacker() || event.attacker !== parent) return 0;
        return this.proccedRecords?.has(event.record) ? (this.volleyBonusDamage ?? 30) : 0;
    }

    public OnAttack(event: ModifierAttackEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent(); const ab = this.GetAbility();
        if (!isValidUnit(parent) || parent.IsIllusion() || isWardOrBioTurret(parent) || !parent.IsRangedAttacker()) return;
        if (!ab || ab.IsNull() || !isPrimaryCopy(parent, ab) || event.attacker !== parent) return;
        if (!isValidCombatTarget(parent, event.target) || !RollPercentage(this.volleyChance ?? 35)) return;

        this.proccedRecords.add(event.record);
        const origin = parent.GetAbsOrigin();
        const mainDir = (event.target.GetAbsOrigin() - origin) as Vector;
        mainDir.z = 0;
        const fwd = mainDir.Length2D() > 0.001 ? mainDir.Normalized() : parent.GetForwardVector();
        const halfCos = Math.cos((((this.volleyAngle ?? 120) * 0.5) * Math.PI) / 180);
        const searchRadius = parent.Script_GetAttackRange() + (this.volleyRangeBonus ?? 150);

        const candidates = FindUnitsInRadius(
            parent.GetTeamNumber(), origin, undefined, searchRadius,
            UnitTargetTeam.ENEMY, UnitTargetType.HERO | UnitTargetType.BASIC,
            UnitTargetFlags.FOW_VISIBLE | UnitTargetFlags.NO_INVIS | UnitTargetFlags.MAGIC_IMMUNE_ENEMIES, FindOrder.CLOSEST, false
        );

        const rawFx = parent.GetRangedProjectileName();
        const projFx = rawFx && rawFx.length > 0 ? rawFx : "particles/base_attacks/ranged_goodguy.vpcf";
        const speed = Math.max(900, parent.GetProjectileSpeed());
        const maxExtra = this.volleyCount ?? 2;
        let launched = 0;

        for (const unit of candidates) {
            if (launched >= maxExtra) break;
            if (unit === event.target || !isValidCombatTarget(parent, unit) || unit.IsAttackImmune() || unit.IsInvulnerable()) continue;
            const delta = (unit.GetAbsOrigin() - origin) as Vector;
            delta.z = 0;
            if (delta.Length2D() > 0.001) {
                const dir = delta.Normalized();
                if (fwd.x * dir.x + fwd.y * dir.y < halfCos) continue;
            }
            const dmg = (this.volleyBonusDamage ?? 30) + parent.GetAverageTrueAttackDamage(unit) * ((this.volleyDamagePct ?? 80) / 100);
            ProjectileManager.CreateTrackingProjectile({
                Target: unit, Source: parent, Ability: ab, EffectName: projFx,
                iMoveSpeed: speed, bDodgeable: true, bProvidesVision: false, ExtraData: { dmg },
            });
            launched += 1;
        }
    }

    public OnAttackLanded(event: ModifierAttackEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent(); const ab = this.GetAbility();
        if (!isValidUnit(parent) || !ab || ab.IsNull() || event.attacker !== parent || !isPrimaryCopy(parent, ab)) return;
        this.applyKnockbackAndSpeed(event.target);
    }

    public OnAttackRecordDestroy(event: ModifierAttackEvent): void {
        if (IsServer()) this.proccedRecords?.delete(event.record);
    }
}

@registerModifier("modifier_evo_polar_spear_speed")
export class modifier_evo_polar_spear_speed extends EvoSpeedBuffBase {
    protected getDefaultMs(): number { return 8; }
    public GetTexture(): string { return "item_polar_spear"; }
}
