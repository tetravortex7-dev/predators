import {
    BaseModifier,
    dotaModifierFunction,
    dotaModifierState,
    registerModifier,
} from "../../lib/dota_ts_adapter";

const SCRIPT_PATH = "abilities/slardar/slardar_water";

LinkLuaModifier("modifier_evo_slardar_mark", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_slardar_puddle_slow", SCRIPT_PATH, LuaModifierMotionType.NONE);

export const df = (names: string[]): ModifierFunction[] =>
    names.map((n) => dotaModifierFunction(n));

export const ds = (names: string[]): Record<ModifierState, boolean> => {
    const out = {} as Record<ModifierState, boolean>;
    for (const n of names) {
        out[dotaModifierState(n)] = true;
    }
    return out;
};

export function isValidSlardarUnit(entity: CBaseEntity | undefined): entity is CDOTA_BaseNPC {
    if (!entity || entity.IsNull() || !IsValidEntity(entity)) return false;
    if (!entity.IsBaseNPC()) return false;
    return (entity as CDOTA_BaseNPC).IsAlive();
}

export function isValidSlardarEnemy(
    caster: CDOTA_BaseNPC,
    target: CBaseEntity | undefined
): target is CDOTA_BaseNPC {
    if (!isValidSlardarUnit(caster) || !isValidSlardarUnit(target)) return false;
    if (target.GetTeamNumber() === caster.GetTeamNumber()) return false;
    if (target.IsBuilding() || target.IsOther() || target.IsOutOfGame()) return false;
    return true;
}

interface WaterZone {
    x: number;
    y: number;
    radiusSq: number;
    expiresAt: number;
}

const waterZones: WaterZone[] = [];

function pruneExpiredWaterZones(now: number): void {
    for (let i = waterZones.length - 1; i >= 0; i--) {
        if (waterZones[i].expiresAt <= now) {
            waterZones.splice(i, 1);
        }
    }
}

export function registerWaterZone(pos: Vector, radius: number, duration: number): void {
    if (radius <= 0 || duration <= 0) return;
    const now = GameRules.GetGameTime();
    pruneExpiredWaterZones(now);
    waterZones.push({
        x: pos.x,
        y: pos.y,
        radiusSq: radius * radius,
        expiresAt: now + duration,
    });
}

export function isUnitInWater(unit: CDOTA_BaseNPC): boolean {
    if (!isValidSlardarUnit(unit)) return false;
    if (
        unit.HasModifier("modifier_evo_slardar_tide_r_buff") ||
        unit.HasModifier("modifier_evo_slardar_exec_r_buff") ||
        unit.HasModifier("modifier_evo_slardar_paragon_r_buff")
    ) {
        return true;
    }
    const pos = unit.GetAbsOrigin();
    if (pos.z <= 20) return true;
    const now = GameRules.GetGameTime();
    for (let i = waterZones.length - 1; i >= 0; i--) {
        const z = waterZones[i];
        if (z.expiresAt <= now) {
            waterZones.splice(i, 1);
            continue;
        }
        const dx = pos.x - z.x;
        const dy = pos.y - z.y;
        if (dx * dx + dy * dy <= z.radiusSq) {
            return true;
        }
    }
    return false;
}

export function getSlardarPhysAbilityAmp(caster: CDOTA_BaseNPC): number {
    if (!isValidSlardarUnit(caster)) return 1;
    const rMod = caster.FindModifierByName("modifier_evo_slardar_slug_r_passive");
    if (!rMod || rMod.IsNull()) return 1;
    const rAb = rMod.GetAbility();
    if (!rAb || rAb.IsNull() || rAb.GetLevel() < 1) return 1;
    const ampPct = rAb.GetSpecialValueFor("phys_ability_amp_pct");
    return ampPct > 0 ? 1 + ampPct / 100 : 1;
}

export interface SlardarMarkOptions {
    duration: number;
    armorReduction: number;
    dmgAmpPct: number;
    isSlime: boolean;
    texture: string;
}

export function applySlardarMark(
    caster: CDOTA_BaseNPC,
    target: CDOTA_BaseNPC,
    ability: CDOTABaseAbility,
    opts: SlardarMarkOptions
): void {
    if (!IsServer()) return;
    if (!isValidSlardarEnemy(caster, target)) return;
    if (!ability || ability.IsNull()) return;
    target.AddNewModifier(caster, ability, "modifier_evo_slardar_mark", {
        duration: opts.duration,
        armor_reduction: opts.armorReduction,
        dmg_amp_pct: opts.dmgAmpPct,
        is_slime: opts.isSlime ? 1 : 0,
    });
}

export interface SlardarPuddleOptions {
    radius: number;
    duration: number;
    slowPct: number;
    pullDelay: number;
    pullDuration: number;
    pullSpeed: number;
    isSlime: boolean;
}

export function spawnSlardarPuddle(
    caster: CDOTA_BaseNPC,
    ability: CDOTABaseAbility,
    pos: Vector,
    opts: SlardarPuddleOptions
): void {
    if (!IsServer()) return;
    if (!caster || caster.IsNull() || !IsValidEntity(caster)) return;
    if (!ability || ability.IsNull()) return;
    const groundPos = GetGroundPosition(pos, caster);
    registerWaterZone(groundPos, opts.radius, opts.duration);

    const pfx = ParticleManager.CreateParticle(
        "particles/units/heroes/hero_slardar/slardar_water_puddle.vpcf",
        ParticleAttachment.WORLDORIGIN,
        caster
    );
    ParticleManager.SetParticleControl(pfx, 0, groundPos);
    ParticleManager.SetParticleControl(pfx, 1, Vector(opts.radius, opts.duration, 1));
    ParticleManager.SetParticleControl(pfx, 2, Vector(opts.duration, 0, 0));

    const startTime = GameRules.GetGameTime();
    const dt = 0.05;
    GameRules.GetGameModeEntity().SetContextThink(
        DoUniqueString("evo_slardar_puddle"),
        () => {
            if (!caster || caster.IsNull() || !IsValidEntity(caster)) {
                ParticleManager.DestroyParticle(pfx, false);
                ParticleManager.ReleaseParticleIndex(pfx);
                return undefined;
            }
            const elapsed = GameRules.GetGameTime() - startTime;
            if (elapsed >= opts.duration) {
                ParticleManager.DestroyParticle(pfx, false);
                ParticleManager.ReleaseParticleIndex(pfx);
                return undefined;
            }
            const units = FindUnitsInRadius(
                caster.GetTeamNumber(),
                groundPos,
                undefined,
                opts.radius,
                UnitTargetTeam.ENEMY,
                UnitTargetType.HERO + UnitTargetType.BASIC,
                UnitTargetFlags.NONE,
                FindOrder.ANY,
                false
            );
            const inPullWindow =
                opts.pullSpeed > 0 &&
                elapsed >= opts.pullDelay &&
                elapsed <= opts.pullDelay + opts.pullDuration;
            for (const enemy of units) {
                if (!isValidSlardarEnemy(caster, enemy)) continue;
                if (ability && !ability.IsNull()) {
                    enemy.AddNewModifier(caster, ability, "modifier_evo_slardar_puddle_slow", {
                        duration: 0.2,
                        slow_pct: opts.slowPct,
                        is_slime: opts.isSlime ? 1 : 0,
                    });
                }
                if (inPullWindow) {
                    const ePos = enemy.GetAbsOrigin();
                    const diff = groundPos.__sub(ePos);
                    diff.z = 0;
                    const dist = diff.Length2D();
                    if (dist > 40 && dist <= opts.radius) {
                        const step = Math.min(opts.pullSpeed * dt, dist - 32);
                        const nextRaw = ePos.__add(diff.Normalized().__mul(step));
                        const nextGround = GetGroundPosition(nextRaw, enemy);
                        if (GridNav.IsTraversable(nextGround) && !GridNav.IsBlocked(nextGround)) {
                            enemy.SetAbsOrigin(nextGround);
                        }
                    }
                }
            }
            return dt;
        },
        0
    );
}

@registerModifier("modifier_evo_slardar_mark")
export class modifier_evo_slardar_mark extends BaseModifier {
    private armorReduction = 0;
    private dmgAmpPct = 0;
    private isSlime = false;
    private lastDropPos: Vector | undefined = undefined;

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
        return this.isSlime ? "tidehunter_gush" : "slardar_amplify_damage";
    }
    GetEffectName(): string {
        return "particles/units/heroes/hero_slardar/slardar_amp_damage.vpcf";
    }
    GetEffectAttachType(): ParticleAttachment {
        return ParticleAttachment.OVERHEAD_FOLLOW;
    }
    OnCreated(params: {
        armor_reduction?: number;
        dmg_amp_pct?: number;
        is_slime?: number;
    }): void {
        this.armorReduction = 0;
        this.dmgAmpPct = 0;
        this.isSlime = false;
        this.lastDropPos = undefined;

        const ab = this.GetAbility();
        if (params && params.armor_reduction !== undefined) {
            this.armorReduction = params.armor_reduction;
        } else if (ab && !ab.IsNull()) {
            this.armorReduction = ab.GetSpecialValueFor("armor_reduction");
        }
        if (params && params.dmg_amp_pct !== undefined) {
            this.dmgAmpPct = params.dmg_amp_pct;
        } else if (ab && !ab.IsNull()) {
            this.dmgAmpPct = ab.GetSpecialValueFor("dmg_amp_pct");
        }
        if (params && params.is_slime !== undefined) {
            this.isSlime = params.is_slime === 1;
        } else if (ab && !ab.IsNull()) {
            this.isSlime = ab.GetAbilityName().indexOf("slug") >= 0;
        }

        if (!IsServer()) return;
        this.StartIntervalThink(0.25);
        this.OnIntervalThink();
    }
    OnRefresh(params: {
        armor_reduction?: number;
        dmg_amp_pct?: number;
        is_slime?: number;
    }): void {
        this.OnCreated(params);
    }
    OnIntervalThink(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const caster = this.GetCaster();
        const ab = this.GetAbility();
        if (!isValidSlardarUnit(parent)) return;
        if (!caster || caster.IsNull() || !IsValidEntity(caster)) return;
        const pos = parent.GetAbsOrigin();
        AddFOWViewer(caster.GetTeamNumber(), pos, 260, 0.35, false);
        if (ab && !ab.IsNull()) {
            parent.AddNewModifier(caster, ab, "modifier_truesight", { duration: 0.35 });
        }
        if (!this.lastDropPos || pos.__sub(this.lastDropPos).Length2D() >= 85) {
            registerWaterZone(pos, 220, 3.5);
            this.lastDropPos = pos;
        }
    }
    OnDestroy(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const ab = this.GetAbility();
        if (!parent || parent.IsNull() || !IsValidEntity(parent)) return;
        const ts = parent.FindModifierByName("modifier_truesight");
        if (ts && !ts.IsNull() && ab && !ab.IsNull() && ts.GetAbility() === ab) {
            ts.Destroy();
        }
    }
    DeclareFunctions(): ModifierFunction[] {
        return df([
            "MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS",
            "MODIFIER_PROPERTY_INCOMING_DAMAGE_PERCENTAGE",
            "MODIFIER_PROPERTY_PROVIDES_FOW_POSITION",
        ]);
    }
    GetModifierPhysicalArmorBonus(): number {
        return -(this.armorReduction ?? 0);
    }
    GetModifierIncomingDamage_Percentage(): number {
        return this.dmgAmpPct ?? 0;
    }
    GetModifierProvidesFOWVision(): 0 | 1 {
        return 1;
    }
}

@registerModifier("modifier_evo_slardar_puddle_slow")
export class modifier_evo_slardar_puddle_slow extends BaseModifier {
    private slowPct = 12;
    private isSlime = false;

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
        return this.isSlime ? "venomancer_venomous_gale" : "slardar_slithereen_crush";
    }
    OnCreated(params: { slow_pct?: number; is_slime?: number }): void {
        this.slowPct = 12;
        this.isSlime = false;
        const ab = this.GetAbility();
        if (params && params.slow_pct !== undefined) {
            this.slowPct = params.slow_pct;
        } else if (ab && !ab.IsNull()) {
            const v = ab.GetSpecialValueFor("puddle_slow_pct");
            if (v > 0) this.slowPct = v;
        }
        if (params && params.is_slime !== undefined) {
            this.isSlime = params.is_slime === 1;
        } else if (ab && !ab.IsNull()) {
            this.isSlime = ab.GetAbilityName().indexOf("slug") >= 0;
        }
    }
    OnRefresh(params: { slow_pct?: number; is_slime?: number }): void {
        this.OnCreated(params);
    }
    DeclareFunctions(): ModifierFunction[] {
        return df(["MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE"]);
    }
    GetModifierMoveSpeedBonus_Percentage(): number {
        return -(this.slowPct ?? 12);
    }
}
