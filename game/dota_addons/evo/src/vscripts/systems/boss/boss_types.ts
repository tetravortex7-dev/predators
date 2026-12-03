import { BossDefinition, BossItemStep, BossPlaystyle } from "../../data/bosses_catalog";
import { EVO_CONSTANTS, EVO_MAP_ENTITIES, EVO_PLAYABLE_TEAMS } from "../../data/game_constants";

export interface PatrolWaypoint {
    position: Vector;
    campSize: string;
    key: string;
}

export interface BossSpawnPoint {
    position: Vector;
    campSize?: string;
}

export interface BossThreatEntry {
    entIndex: EntityIndex;
    lastDamageTime: number;
    lastSeenTime: number;
    lastSeenPos: Vector;
    damageDealt: number;
}

export interface ActiveBossRuntime {
    definition: BossDefinition;
    unit?: CDOTA_BaseNPC;
    entIndex?: EntityIndex;
    level: number;
    xp: number;
    gold: number;
    itemBuild: readonly BossItemStep[];
    purchasedItems: string[];
    lockedT5Items: Set<string>;
    grantedMutations: string[];
    spentGold: number;
    lastCatchupTime: number;
    lastT5LockTime: number;
    healingAtFountain: boolean;
    nextItemIndex: number;
    lastHealBuyTime: number;
    spawnTime: number;
    respawnAtTime?: number;
    lastSpawnPosition?: Vector;
    inCourage: boolean;
    playstyle: BossPlaystyle;
    lastPlaystyleSwitchTime: number;
    pvpActivityTimestamps: number[];
    lastPvpRecordTime: number;
    retreating: boolean;
    retreatPosition?: Vector;
    retreatStartTime: number;
    corneredUntilTime: number;
    targetWaypoint?: PatrolWaypoint;
    lastMoveOrderTime: number;
    lastAttackTargetIndex?: EntityIndex;
    lastAttackOrderTime: number;
    lastKnownTargetPos?: Vector;
    lastKnownTargetTime: number;
    lastHeroDamageTime: number;
    lastMinimapRevealTime: number;
    lastStuckCheckPos?: Vector;
    lastStuckCheckTime: number;
    hotspotPos?: Vector;
    hotspotTime: number;
    threatTable: Map<EntityIndex, BossThreatEntry>;
    visitedWaypoints: Map<string, number>;
}

export const BOSS_TEAM = DotaTeam.CUSTOM_5;
export const BOSS_AI_TICK_SECONDS = 0.25;
export const BOSS_PASSIVE_XP_PER_SEC = 5;
export const BOSS_PASSIVE_GOLD_PER_SEC = 13;
export const BOSS_DEAD_PASSIVE_RATIO = 0.6;
export const BOSS_CREEP_XP_MULTIPLIER = 1.75;
export const BOSS_HERO_KILL_XP = 650;
export const BOSS_HERO_KILL_GOLD = 400;

export const DEFAULT_FARM_MANA_RESERVE = 0.45;
export const RETREAT_HP_THRESHOLD = 0.28;
export const RECOVER_HP_THRESHOLD = 0.62;
export const HEAL_POTION_HP_THRESHOLD = 0.65;
export const HEAL_POTION_COST = 100;
export const COMBINED_POTION_COST = 350;
export const HEAL_POTION_BUY_COOLDOWN = 14;

export const BOSS_HERO_AGGRO_RADIUS = 1100;
export const BOSS_THREAT_MEMORY_SECONDS = 7.0;
export const BOSS_FOW_CHASE_SECONDS = 4.5;
export const BOSS_HOTSPOT_MEMORY_SECONDS = 18.0;
export const BOSS_HOTSPOT_MAX_DIST = 3600;
export const BOSS_WAYPOINT_COOLDOWN_SECONDS = 40.0;
export const BOSS_MINIMAP_PULSE_INTERVAL = 8.0;
export const BOSS_MINIMAP_PULSE_DURATION = 2.0;
export const BOSS_PVP_WINDOW_SECONDS = 60.0;
export const BOSS_PLAYSTYLE_SWITCH_COOLDOWN = 50.0;

export const IGNORED_BOSS_ABILITIES: ReadonlySet<string> = new Set([
    "generic_hidden",
    "ability_capture",
    "ability_lamp_use",
    "twin_gate_portal_warp",
    "abyssal_underlord_portal_warp",
    "ability_pluck_famango",
]);

export function createBossRuntime(def: BossDefinition, now: number): ActiveBossRuntime {
    const builds = def.itemBuilds;
    const chosenBuild = builds.length > 0 ? builds[RandomInt(0, builds.length - 1)] : [];
    return {
        definition: def,
        level: 1,
        xp: 0,
        gold: 0,
        itemBuild: chosenBuild,
        purchasedItems: [],
        lockedT5Items: new Set(),
        grantedMutations: [],
        spentGold: 0,
        lastCatchupTime: -999,
        lastT5LockTime: 0,
        healingAtFountain: false,
        nextItemIndex: 0,
        lastHealBuyTime: -999,
        spawnTime: now,
        inCourage: false,
        playstyle: "FARMER",
        lastPlaystyleSwitchTime: -999,
        pvpActivityTimestamps: [],
        lastPvpRecordTime: -999,
        retreating: false,
        retreatStartTime: -999,
        corneredUntilTime: -999,
        lastMoveOrderTime: -999,
        lastAttackOrderTime: -999,
        lastKnownTargetTime: -999,
        lastHeroDamageTime: -999,
        lastMinimapRevealTime: -999,
        lastStuckCheckTime: -999,
        hotspotTime: -999,
        threatTable: new Map(),
        visitedWaypoints: new Map(),
    };
}

export function resetBossCombatState(runtime: ActiveBossRuntime, origin?: Vector, now?: number): void {
    runtime.retreating = false;
    runtime.healingAtFountain = false;
    runtime.retreatPosition = undefined;
    runtime.retreatStartTime = -999;
    runtime.corneredUntilTime = -999;
    runtime.lastMoveOrderTime = -999;
    runtime.lastAttackTargetIndex = undefined;
    runtime.lastAttackOrderTime = -999;
    runtime.lastKnownTargetPos = undefined;
    runtime.lastKnownTargetTime = -999;
    runtime.lastHeroDamageTime = -999;
    runtime.lastStuckCheckPos = origin;
    runtime.lastStuckCheckTime = now ?? -999;
    runtime.threatTable.clear();
}

export function distance2D(a: Vector, b: Vector): number {
    const dx = a.x - b.x;
    const dy = a.y - b.y;
    return Math.sqrt(dx * dx + dy * dy);
}

export function computeBossScale(def: BossDefinition, level: number): number {
    const denom = Math.max(1, EVO_CONSTANTS.BOSS_MAX_LEVEL - 1);
    const t = Math.min(1, Math.max(0, (level - 1) / denom));
    return def.modelScaleMin + (def.modelScaleMax - def.modelScaleMin) * t;
}

export function getBossRequiredXp(level: number): number {
    if (level <= 1) return 0;
    const n = level - 1;
    return Math.floor(n * 280 + n * n * 4.5);
}

export function isCampUnlockedForBoss(campSize: string, elapsedTimeSeconds: number): boolean {
    if (campSize === "small") {
        return true;
    }
    if (campSize === "medium") {
        return elapsedTimeSeconds >= EVO_CONSTANTS.CAMP_TIER_MEDIUM_UNLOCK_SECONDS;
    }
    if (campSize === "hard") {
        return elapsedTimeSeconds >= EVO_CONSTANTS.CAMP_HARD_SPAWN_UNLOCK_SECONDS;
    }
    return elapsedTimeSeconds >= EVO_CONSTANTS.CAMP_TIER_STRONG_UNLOCK_SECONDS;
}

export function isNearAnyFountain(
    pos: Vector,
    fountainPositions: readonly Vector[],
    radius: number = 1600
): boolean {
    for (const fPos of fountainPositions) {
        if (distance2D(pos, fPos) <= radius) {
            return true;
        }
    }
    return false;
}

export function isHeroProtectedByFountain(
    hero: CDOTA_BaseNPC,
    fountainPositions: readonly Vector[]
): boolean {
    if (hero.HasModifier("modifier_fountain_buff_lua") || hero.HasModifier("modifier_fountain_aura_buff")) {
        return true;
    }
    return isNearAnyFountain(hero.GetAbsOrigin(), fountainPositions, 1600);
}

export function updateBossMinimapVision(runtime: ActiveBossRuntime, origin: Vector, now: number): void {
    const inCombat = now - runtime.lastHeroDamageTime <= 4.0;
    if (runtime.inCourage || inCombat) {
        for (const team of EVO_PLAYABLE_TEAMS) {
            AddFOWViewer(team, origin, 260, BOSS_AI_TICK_SECONDS + 0.2, false);
        }
        runtime.lastMinimapRevealTime = now;
        return;
    }
    if (now - runtime.lastMinimapRevealTime >= BOSS_MINIMAP_PULSE_INTERVAL) {
        runtime.lastMinimapRevealTime = now;
        for (const team of EVO_PLAYABLE_TEAMS) {
            AddFOWViewer(team, origin, 220, BOSS_MINIMAP_PULSE_DURATION, false);
        }
    }
}

export function discoverBossMapPositions(): {
    fountainPositions: Vector[];
    bossSpawnPoints: BossSpawnPoint[];
    patrolWaypoints: PatrolWaypoint[];
} {
    const fountainPositions: Vector[] = [];
    const bossSpawnPoints: BossSpawnPoint[] = [];
    const patrolWaypoints: PatrolWaypoint[] = [];

    for (const fountain of Entities.FindAllByClassname("ent_dota_fountain")) {
        if (fountain && !fountain.IsNull() && IsValidEntity(fountain)) {
            fountainPositions.push(fountain.GetAbsOrigin());
        }
    }

    for (const ent of Entities.FindAllByName(`${EVO_MAP_ENTITIES.BOSS_SPAWN_PREFIX}*`)) {
        if (ent && !ent.IsNull() && IsValidEntity(ent)) {
            bossSpawnPoints.push({ position: ent.GetAbsOrigin() });
        }
    }

    for (const trigger of Entities.FindAllByClassname("trigger_multiple")) {
        if (!trigger || trigger.IsNull() || !IsValidEntity(trigger)) continue;
        const name = trigger.GetName();
        if (name.startsWith("neutralcamp_")) {
            const parts = name.split("_");
            const campSize = parts[1] ?? "small";
            const pos = trigger.GetAbsOrigin();
            patrolWaypoints.push({
                position: pos,
                campSize,
                key: `${name}_${Math.floor(pos.x)}_${Math.floor(pos.y)}`,
            });
        }
    }

    if (patrolWaypoints.length === 0) {
        patrolWaypoints.push(
            { position: Vector(-2500, 2500, 128), campSize: "small", key: "fallback_nw" },
            { position: Vector(2500, 2500, 128), campSize: "small", key: "fallback_ne" },
            { position: Vector(-2500, -2500, 128), campSize: "medium", key: "fallback_sw" },
            { position: Vector(2500, -2500, 128), campSize: "medium", key: "fallback_se" }
        );
    }

    if (bossSpawnPoints.length < 4) {
        for (const wp of patrolWaypoints) {
            if (!isNearAnyFountain(wp.position, fountainPositions, 1600)) {
                bossSpawnPoints.push({ position: wp.position, campSize: wp.campSize });
            }
        }
    }
    if (bossSpawnPoints.length === 0) {
        bossSpawnPoints.push({ position: Vector(-1800, 1800, 128) }, { position: Vector(1800, -1800, 128) });
    }

    return { fountainPositions, bossSpawnPoints, patrolWaypoints };
}

export function countLiveNeutralsNear(pos: Vector, radius: number = 600): number {
    const units = FindUnitsInRadius(
        BOSS_TEAM,
        pos,
        undefined,
        radius,
        UnitTargetTeam.ENEMY,
        UnitTargetType.BASIC,
        UnitTargetFlags.NONE,
        FindOrder.ANY,
        false
    );
    let count = 0;
    for (const u of units) {
        if (!u || u.IsNull() || !IsValidEntity(u) || !u.IsAlive()) continue;
        if (u.GetTeamNumber() !== DotaTeam.NEUTRALS) continue;
        if (u.IsInvulnerable() || u.IsOutOfGame()) continue;
        count += 1;
    }
    return count;
}
