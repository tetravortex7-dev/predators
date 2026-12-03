import { BossPlaystyle } from "../../data/bosses_catalog";
import { EVO_PLAYABLE_TEAMS } from "../../data/game_constants";
import { HeroAppearance } from "../../lib/HeroAppearance";
import { getBossBrain } from "./brains/boss_brain_registry";
import {
    ActiveBossRuntime,
    BOSS_HERO_AGGRO_RADIUS,
    BOSS_HOTSPOT_MAX_DIST,
    BOSS_HOTSPOT_MEMORY_SECONDS,
    BOSS_PLAYSTYLE_SWITCH_COOLDOWN,
    BOSS_PVP_WINDOW_SECONDS,
    BOSS_TEAM,
    BOSS_THREAT_MEMORY_SECONDS,
    BOSS_WAYPOINT_COOLDOWN_SECONDS,
    BossSpawnPoint,
    PatrolWaypoint,
    RETREAT_HP_THRESHOLD,
    computeBossScale,
    distance2D,
    isCampUnlockedForBoss,
    isHeroProtectedByFountain,
    isNearAnyFountain,
} from "./boss_types";

export function recordBossIncomingThreat(
    runtime: ActiveBossRuntime,
    attacker: CDOTA_BaseNPC,
    damage: number,
    now: number
): void {
    if (!attacker || attacker.IsNull() || !IsValidEntity(attacker) || !attacker.IsRealHero()) return;
    if (attacker.GetTeamNumber() === BOSS_TEAM) return;

    runtime.lastHeroDamageTime = now;
    const idx = attacker.entindex();
    const existing = runtime.threatTable.get(idx);
    const pos = attacker.GetAbsOrigin();

    if (existing) {
        const decayed = now - existing.lastDamageTime > 4.0 ? existing.damageDealt * 0.4 : existing.damageDealt;
        existing.damageDealt = decayed + Math.max(1, damage);
        existing.lastDamageTime = now;
        existing.lastSeenTime = now;
        existing.lastSeenPos = pos;
    } else {
        runtime.threatTable.set(idx, {
            entIndex: idx,
            lastDamageTime: now,
            lastSeenTime: now,
            lastSeenPos: pos,
            damageDealt: Math.max(1, damage),
        });
    }
}

export function recordBossMapHotspot(runtime: ActiveBossRuntime, pos: Vector, now: number, weight: number = 1): void {
    runtime.hotspotPos = pos;
    runtime.hotspotTime = now;
    if (weight === 1 && now - runtime.lastPvpRecordTime < 1.5) return;
    runtime.lastPvpRecordTime = now;
    for (let i = 0; i < weight; i++) {
        runtime.pvpActivityTimestamps.push(now);
    }
}

export function applyBossPlaystyleAppearance(runtime: ActiveBossRuntime, unit: CDOTA_BaseNPC): void {
    const presets = runtime.definition.styleAppearances?.[runtime.playstyle];
    if (!presets || presets.length === 0) return;
    const chosen = presets[RandomInt(0, presets.length - 1)];
    const scale = computeBossScale(runtime.definition, runtime.level);
    HeroAppearance.applyPreset(unit, { ...chosen, scale });
}

export function evaluateBossPlaystyle(runtime: ActiveBossRuntime, unit: CDOTA_BaseNPC, now: number): void {
    while (
        runtime.pvpActivityTimestamps.length > 0 &&
        now - runtime.pvpActivityTimestamps[0] > BOSS_PVP_WINDOW_SECONDS
    ) {
        runtime.pvpActivityTimestamps.shift();
    }

    if (runtime.inCourage) {
        if (runtime.playstyle !== "BRUISER") {
            runtime.playstyle = "BRUISER";
            runtime.lastPlaystyleSwitchTime = now;
            applyBossPlaystyleAppearance(runtime, unit);
        }
        return;
    }

    if (now - runtime.lastPlaystyleSwitchTime < BOSS_PLAYSTYLE_SWITCH_COOLDOWN) {
        return;
    }

    const pvpCount = runtime.pvpActivityTimestamps.length;
    const hpRatio = unit.GetHealthPercent() / 100;
    let nextStyle: BossPlaystyle = "BRUISER";

    if (pvpCount <= 2 && now - runtime.spawnTime >= 35) {
        nextStyle = "GANKER";
    } else if (pvpCount >= 7 || (hpRatio < 0.55 && runtime.nextItemIndex < 3)) {
        nextStyle = "FARMER";
    } else if (runtime.nextItemIndex >= 3 && hpRatio >= 0.7) {
        nextStyle = "BRUISER";
    }

    const brain = getBossBrain(runtime.definition.id);
    if (brain?.resolvePlaystyle !== undefined) {
        nextStyle = brain.resolvePlaystyle(runtime, unit, now, nextStyle);
    }

    if (nextStyle !== runtime.playstyle) {
        runtime.playstyle = nextStyle;
        runtime.lastPlaystyleSwitchTime = now;
        applyBossPlaystyleAppearance(runtime, unit);
        if (IsInToolsMode()) {
            GameRules.SendCustomMessage(
                `[Evo] ${runtime.definition.id} switched playstyle -> ${nextStyle} (PvP=${pvpCount})`,
                0,
                0
            );
        }
    }
}

export function getPlaystyleAggroRadius(runtime: ActiveBossRuntime): number {
    if (runtime.inCourage) return FIND_UNITS_EVERYWHERE;
    if (runtime.playstyle === "GANKER") return 1700;
    if (runtime.playstyle === "FARMER") return 750;
    return Math.max(BOSS_HERO_AGGRO_RADIUS, 1250);
}

export function getPlaystyleRetreatThreshold(runtime: ActiveBossRuntime): number {
    if (runtime.playstyle === "GANKER") return 0.22;
    if (runtime.playstyle === "FARMER") return 0.34;
    return RETREAT_HP_THRESHOLD;
}

export function pruneBossThreats(runtime: ActiveBossRuntime, now: number): void {
    for (const [idx, entry] of runtime.threatTable.entries()) {
        if (
            now - entry.lastDamageTime > BOSS_THREAT_MEMORY_SECONDS &&
            now - entry.lastSeenTime > BOSS_THREAT_MEMORY_SECONDS
        ) {
            runtime.threatTable.delete(idx);
            continue;
        }
        const ent = EntIndexToHScript(idx);
        if (!ent || ent.IsNull() || !IsValidEntity(ent) || !ent.IsBaseNPC() || !ent.IsAlive()) {
            runtime.threatTable.delete(idx);
        }
    }
}

export function gatherBossHeroCandidates(
    runtime: ActiveBossRuntime,
    unit: CDOTA_BaseNPC,
    origin: Vector,
    now: number,
    fountainPositions: readonly Vector[]
): CDOTA_BaseNPC[] {
    pruneBossThreats(runtime, now);

    const searchRadius = getPlaystyleAggroRadius(runtime);
    const found = FindUnitsInRadius(
        BOSS_TEAM,
        origin,
        undefined,
        searchRadius,
        UnitTargetTeam.ENEMY,
        UnitTargetType.HERO,
        UnitTargetFlags.NO_INVIS,
        FindOrder.CLOSEST,
        false
    );

    const byIndex: Map<EntityIndex, CDOTA_BaseNPC> = new Map();
    for (const h of found) {
        if (!h || h.IsNull() || !IsValidEntity(h) || !h.IsAlive()) continue;
        if (h.IsInvulnerable() || h.IsOutOfGame()) continue;
        if (isHeroProtectedByFountain(h, fountainPositions)) continue;
        byIndex.set(h.entindex(), h);
    }

    for (const [idx, entry] of runtime.threatTable.entries()) {
        if (byIndex.has(idx)) {
            const h = byIndex.get(idx)!;
            if (unit.CanEntityBeSeenByMyTeam(h)) {
                entry.lastSeenPos = h.GetAbsOrigin();
                entry.lastSeenTime = now;
            }
            continue;
        }
        if (now - entry.lastDamageTime > BOSS_THREAT_MEMORY_SECONDS) continue;
        const ent = EntIndexToHScript(idx);
        if (!ent || ent.IsNull() || !IsValidEntity(ent) || !ent.IsBaseNPC() || !ent.IsAlive()) continue;
        if (ent.IsInvulnerable() || ent.IsOutOfGame()) continue;
        if (isHeroProtectedByFountain(ent, fountainPositions)) continue;
        if (distance2D(origin, ent.GetAbsOrigin()) > 2400 && !runtime.inCourage) continue;
        byIndex.set(idx, ent);
    }

    return Array.from(byIndex.values());
}

export function selectSmartHeroTarget(
    runtime: ActiveBossRuntime,
    origin: Vector,
    unit: CDOTA_BaseNPC,
    heroes: CDOTA_BaseNPC[],
    now: number
): CDOTA_BaseNPC | undefined {
    if (heroes.length === 0) return undefined;

    let best: CDOTA_BaseNPC | undefined;
    let bestScore = -999999;

    for (const hero of heroes) {
        const idx = hero.entindex();
        const dist = distance2D(origin, hero.GetAbsOrigin());
        const hpPct = hero.GetHealthPercent();
        const canSee = unit.CanEntityBeSeenByMyTeam(hero);
        const threat = runtime.threatTable.get(idx);

        let score = 0;
        score += canSee ? 420 : 0;
        score += (100 - hpPct) * 8;
        if (hpPct <= 30) {
            score += 480;
        } else if (hpPct <= 50) {
            score += 180;
        }
        if (runtime.lastAttackTargetIndex === idx) {
            score += 320;
        }
        if (threat && now - threat.lastDamageTime <= 5.0) {
            score += Math.min(450, threat.damageDealt * 0.45);
        }
        if (hero.IsIllusion()) {
            score -= 900;
        }
        if (hero.IsAttackImmune()) {
            score -= 550;
        }
        const brain = getBossBrain(runtime.definition.id);
        if (brain?.scoreHeroTarget !== undefined) {
            score += brain.scoreHeroTarget(runtime, unit, hero, dist);
        }
        score -= dist * 0.45;

        if (score > bestScore) {
            bestScore = score;
            best = hero;
        }
    }

    return best;
}

export function pickGankTargetPosition(
    origin: Vector,
    fountainPositions: readonly Vector[]
): Vector | undefined {
    let bestPos: Vector | undefined;
    let bestScore = -999999;

    for (let i = 0; i < DOTA_MAX_TEAM_PLAYERS; i++) {
        const pid = i as PlayerID;
        if (!PlayerResource.IsValidPlayerID(pid)) continue;
        if (!EVO_PLAYABLE_TEAMS.includes(PlayerResource.GetTeam(pid))) continue;
        const hero = PlayerResource.GetSelectedHeroEntity(pid);
        if (!hero || hero.IsNull() || !IsValidEntity(hero) || !hero.IsAlive()) continue;
        if (isHeroProtectedByFountain(hero, fountainPositions)) continue;

        const pos = hero.GetAbsOrigin();
        const dist = distance2D(origin, pos);
        const score = (100 - hero.GetHealthPercent()) * 5 - dist * 0.35;
        if (score > bestScore) {
            bestScore = score;
            bestPos = pos;
        }
    }

    return bestPos;
}

export function computeLeadPosition(origin: Vector, target: CDOTA_BaseNPC, dist: number): Vector {
    const targetPos = target.GetAbsOrigin();
    if (!target.IsMoving() || dist < 180) {
        return targetPos;
    }
    const fwd = target.GetForwardVector();
    const leadDist = Math.min(260, Math.max(80, dist * 0.3));
    return Vector(targetPos.x + fwd.x * leadDist, targetPos.y + fwd.y * leadDist, targetPos.z);
}

export function pickVectorRetreatPosition(
    origin: Vector,
    threats: readonly CDOTA_BaseNPC[],
    matchTime: number,
    fountainPositions: readonly Vector[],
    bossSpawnPoints: readonly BossSpawnPoint[],
    patrolWaypoints: readonly PatrolWaypoint[]
): Vector {
    let threatX = 0;
    let threatY = 0;
    let threatCount = 0;
    for (const t of threats) {
        if (!t || t.IsNull() || !IsValidEntity(t) || !t.IsAlive()) continue;
        const p = t.GetAbsOrigin();
        threatX += p.x;
        threatY += p.y;
        threatCount += 1;
    }

    let awayX = 0;
    let awayY = 0;
    if (threatCount > 0) {
        const dx = origin.x - threatX / threatCount;
        const dy = origin.y - threatY / threatCount;
        const len = Math.sqrt(dx * dx + dy * dy);
        if (len > 1) {
            awayX = dx / len;
            awayY = dy / len;
        }
    }

    const candidates: Vector[] = [];
    for (const wp of patrolWaypoints) {
        if (isCampUnlockedForBoss(wp.campSize, matchTime) && !isNearAnyFountain(wp.position, fountainPositions, 1600)) {
            candidates.push(wp.position);
        }
    }
    for (const sp of bossSpawnPoints) {
        if (!isNearAnyFountain(sp.position, fountainPositions, 1600)) {
            candidates.push(sp.position);
        }
    }

    let bestPos: Vector | undefined;
    let bestScore = -999999;

    for (const pos of candidates) {
        const dist = distance2D(origin, pos);
        if (dist < 900 || dist > 3200) continue;

        let score = 0;
        if (threatCount > 0 && (awayX !== 0 || awayY !== 0)) {
            const dot = ((pos.x - origin.x) / dist) * awayX + ((pos.y - origin.y) / dist) * awayY;
            score += dot * 1200;
        }
        let minThreatDist = 99999;
        for (const t of threats) {
            if (!t || t.IsNull() || !IsValidEntity(t) || !t.IsAlive()) continue;
            const td = distance2D(pos, t.GetAbsOrigin());
            if (td < minThreatDist) minThreatDist = td;
        }
        score += Math.min(2200, minThreatDist) * 0.5 - Math.abs(dist - 1800) * 0.15;

        if (score > bestScore) {
            bestScore = score;
            bestPos = pos;
        }
    }

    if (bestPos) return bestPos;
    if (awayX !== 0 || awayY !== 0) {
        return Vector(origin.x + awayX * 1400, origin.y + awayY * 1400, origin.z);
    }
    return bossSpawnPoints[0]?.position ?? Vector(0, 0, 128);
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

export function pickSmartWaypoint(
    runtime: ActiveBossRuntime,
    currentPos: Vector,
    matchTime: number,
    patrolWaypoints: readonly PatrolWaypoint[],
    fountainPositions: readonly Vector[]
): PatrolWaypoint {
    const unlocked = patrolWaypoints.filter(
        (w) => isCampUnlockedForBoss(w.campSize, matchTime) && !isNearAnyFountain(w.position, fountainPositions, 1550)
    );
    const pool = unlocked.length > 0 ? unlocked : patrolWaypoints;

    if (runtime.playstyle === "GANKER") {
        const gankPos = pickGankTargetPosition(currentPos, fountainPositions);
        if (gankPos) {
            return {
                position: gankPos,
                campSize: "gank",
                key: `gank_${Math.floor(matchTime)}`,
            };
        }
    }

    if (
        runtime.playstyle !== "FARMER" &&
        runtime.hotspotPos &&
        matchTime - runtime.hotspotTime <= BOSS_HOTSPOT_MEMORY_SECONDS &&
        !isNearAnyFountain(runtime.hotspotPos, fountainPositions, 1650)
    ) {
        const hotspotDist = distance2D(currentPos, runtime.hotspotPos);
        if (hotspotDist >= 500 && hotspotDist <= BOSS_HOTSPOT_MAX_DIST) {
            return {
                position: runtime.hotspotPos,
                campSize: "hotspot",
                key: `hotspot_${Math.floor(runtime.hotspotTime)}`,
            };
        }
    }

    if (pool.length === 1) {
        return pool[0];
    }

    const populated: { wp: PatrolWaypoint; count: number }[] = [];
    for (const wp of pool) {
        const count = countLiveNeutralsNear(wp.position, 600);
        if (count > 0) {
            populated.push({ wp, count });
        }
    }

    const candidates = populated.length > 0 ? populated : pool.map((wp) => ({ wp, count: 0 }));
    let best = candidates[0].wp;
    let bestScore = -999999;

    for (const { wp, count } of candidates) {
        const dist = distance2D(currentPos, wp.position);
        const lastVisited = runtime.visitedWaypoints.get(wp.key);
        const recentlyVisited = lastVisited !== undefined && matchTime - lastVisited < BOSS_WAYPOINT_COOLDOWN_SECONDS;

        let score = RandomFloat(0, 180) + count * 70;
        if (count > 0) {
            score -= dist * 0.22;
        } else {
            if (recentlyVisited) score -= 1200;
            if (dist < 600) {
                score -= 900;
            } else if (dist <= 3000) {
                score += 450 - Math.abs(dist - 1600) * 0.12;
            } else {
                score -= (dist - 3000) * 0.2;
            }
        }

        const farmBonus = runtime.playstyle === "FARMER" ? 1.5 : 1.0;
        if (wp.campSize === "strong") score += 260 * farmBonus;
        else if (wp.campSize === "hard") score += 200 * farmBonus;
        else if (wp.campSize === "medium") score += 120 * farmBonus;

        if (score > bestScore) {
            bestScore = score;
            best = wp;
        }
    }

    return best;
}

export function detectBossStuck(runtime: ActiveBossRuntime, origin: Vector, now: number): boolean {
    if (!runtime.lastStuckCheckPos) {
        runtime.lastStuckCheckPos = origin;
        runtime.lastStuckCheckTime = now;
        return false;
    }
    if (now - runtime.lastStuckCheckTime < 2.5) {
        return false;
    }
    const moved = distance2D(origin, runtime.lastStuckCheckPos);
    runtime.lastStuckCheckPos = origin;
    runtime.lastStuckCheckTime = now;
    return moved < 85;
}
