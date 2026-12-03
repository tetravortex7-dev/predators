import {
    tryCastDefensiveItem,
    tryCastFarmAbilities,
    tryCastHeroCombatKit,
    tryUseMobilityItem,
} from "./boss_abilities";
import { ensureBossTpScroll } from "./boss_itemizer";
import { consumeRuneForBoss, tryMaintainBossHealth } from "./boss_progression";
import { getBossBrain } from "./brains/boss_brain_registry";
import {
    computeLeadPosition,
    countLiveNeutralsNear,
    detectBossStuck,
    evaluateBossPlaystyle,
    gatherBossHeroCandidates,
    getPlaystyleRetreatThreshold,
    pickSmartWaypoint,
    pickVectorRetreatPosition,
    selectSmartHeroTarget,
} from "./boss_tactics";
import {
    ActiveBossRuntime,
    BOSS_FOW_CHASE_SECONDS,
    BOSS_TEAM,
    BossSpawnPoint,
    PatrolWaypoint,
    RECOVER_HP_THRESHOLD,
    distance2D,
    isCampUnlockedForBoss,
    isNearAnyFountain,
} from "./boss_types";

export function pickRandomBossSpawnOrigin(
    runtime: ActiveBossRuntime,
    bossSpawnPoints: readonly BossSpawnPoint[],
    fountainPositions: readonly Vector[]
): Vector {
    const now = GameRules.GetDOTATime(false, false);
    const timeAllowed = bossSpawnPoints.filter(
        (pt) => pt.campSize === undefined || isCampUnlockedForBoss(pt.campSize, now)
    );
    const unlockedPool = timeAllowed.length > 0 ? timeAllowed : bossSpawnPoints;
    const safePool = unlockedPool.filter((pt) => !isNearAnyFountain(pt.position, fountainPositions, 1600));
    const basePool = safePool.length > 0 ? safePool : unlockedPool;
    if (basePool.length === 0) {
        return Vector(0, 0, 128);
    }

    const nonRepeat = runtime.lastSpawnPosition
        ? basePool.filter((pt) => distance2D(pt.position, runtime.lastSpawnPosition!) > 400)
        : basePool;
    const candidates = nonRepeat.length > 0 ? nonRepeat : basePool;

    const awayFromHeroes = candidates.filter((pt) => {
        const nearby = FindUnitsInRadius(
            BOSS_TEAM,
            pt.position,
            undefined,
            1100,
            UnitTargetTeam.ENEMY,
            UnitTargetType.HERO,
            UnitTargetFlags.NONE,
            FindOrder.ANY,
            false
        );
        return nearby.length === 0;
    });

    const finalPool = awayFromHeroes.length > 0 ? awayFromHeroes : candidates;
    const chosen = finalPool[RandomInt(0, finalPool.length - 1)].position;
    runtime.lastSpawnPosition = chosen;
    return chosen;
}

function selectPriorityCreepTarget(origin: Vector, creeps: CDOTA_BaseNPC[]): CDOTA_BaseNPC | undefined {
    if (creeps.length === 0) return undefined;

    let best = creeps[0];
    let bestScore = -999999;
    for (const creep of creeps) {
        const dist = distance2D(origin, creep.GetAbsOrigin());
        const finishBonus = creep.GetHealthPercent() <= 35 ? 250 : 0;
        const score = finishBonus - dist;
        if (score > bestScore) {
            bestScore = score;
            best = creep;
        }
    }
    return best;
}

function findNearbyRune(origin: Vector, radius: number): CBaseEntity | undefined {
    const runes = Entities.FindAllByClassnameWithin("dota_item_rune", origin, radius) as CBaseEntity[];
    let closest: CBaseEntity | undefined;
    let closestDist = radius + 1;
    for (const ent of runes) {
        if (!ent || ent.IsNull() || !IsValidEntity(ent)) continue;
        const dist = distance2D(origin, ent.GetAbsOrigin());
        if (dist < closestDist) {
            closestDist = dist;
            closest = ent;
        }
    }
    return closest;
}

function issueMoveOrder(unit: CDOTA_BaseNPC, position: Vector): void {
    ExecuteOrderFromTable({
        UnitIndex: unit.entindex(),
        OrderType: UnitOrder.MOVE_TO_POSITION,
        Position: position,
        Queue: false,
    });
}

function issueAttackTargetOrder(unit: CDOTA_BaseNPC, target: CDOTA_BaseNPC): void {
    ExecuteOrderFromTable({
        UnitIndex: unit.entindex(),
        OrderType: UnitOrder.ATTACK_TARGET,
        TargetIndex: target.entindex(),
        Queue: false,
    });
}

function issueAttackMoveOrder(unit: CDOTA_BaseNPC, position: Vector): void {
    ExecuteOrderFromTable({
        UnitIndex: unit.entindex(),
        OrderType: UnitOrder.ATTACK_MOVE,
        Position: position,
        Queue: false,
    });
}

export function tickBossRoamingAI(
    runtime: ActiveBossRuntime,
    unit: CDOTA_BaseNPC,
    now: number,
    fountainPositions: readonly Vector[],
    bossSpawnPoints: readonly BossSpawnPoint[],
    patrolWaypoints: readonly PatrolWaypoint[]
): void {
    if (unit.IsChanneling() || unit.IsStunned() || unit.IsHexed()) return;

    const activeAbility = unit.GetCurrentActiveAbility();
    if (activeAbility && !activeAbility.IsNull() && activeAbility.IsInAbilityPhase()) {
        return;
    }

    evaluateBossPlaystyle(runtime, unit, now);

    const origin = unit.GetAbsOrigin();
    const hpRatio = unit.GetHealthPercent() / 100;
    const maxMana = Math.max(1, unit.GetMaxMana());
    const manaRatio = unit.GetMana() / maxMana;
    const attackRange = unit.Script_GetAttackRange();

    if (isNearAnyFountain(origin, fountainPositions, 950) && runtime.healingAtFountain) {
        if (hpRatio < 0.92 || manaRatio < 0.85) {
            return;
        }
        runtime.healingAtFountain = false;
        runtime.retreating = false;
        runtime.retreatPosition = undefined;
        if (GameRules.EvoAddon?.fountainManager.teleportNonPlayerFromFountain(unit)) {
            return;
        }
    }

    tryMaintainBossHealth(runtime, unit, hpRatio, now);

    if (isNearAnyFountain(origin, fountainPositions, 1450)) {
        const safeWaypoint = pickSmartWaypoint(runtime, origin, now, patrolWaypoints, fountainPositions);
        runtime.targetWaypoint = safeWaypoint;
        if (!unit.IsMoving() || now - runtime.lastMoveOrderTime >= 0.8) {
            runtime.lastMoveOrderTime = now;
            issueMoveOrder(unit, safeWaypoint.position);
        }
        return;
    }

    const nearbyHeroes = gatherBossHeroCandidates(runtime, unit, origin, now, fountainPositions);
    const targetHero = selectSmartHeroTarget(runtime, origin, unit, nearbyHeroes, now);
    const brain = getBossBrain(runtime.definition.id);

    if (brain?.onPostTick !== undefined) {
        brain.onPostTick({
            runtime,
            unit,
            origin,
            now,
            hpRatio,
            manaRatio,
            nearbyHeroes,
            targetHero,
            fountainPositions,
            patrolWaypoints,
        });
    }

    const isCornered = now < runtime.corneredUntilTime;
    const targetKillable =
        targetHero !== undefined &&
        targetHero.GetHealthPercent() <= 22 &&
        distance2D(origin, targetHero.GetAbsOrigin()) <= 550;
    const retreatThreshold = getPlaystyleRetreatThreshold(runtime);

    if (!runtime.inCourage && !isCornered) {
        if (!runtime.retreating && hpRatio <= retreatThreshold && !targetKillable) {
            runtime.retreating = true;
            runtime.retreatStartTime = now;
            runtime.retreatPosition = pickVectorRetreatPosition(
                origin,
                nearbyHeroes,
                now,
                fountainPositions,
                bossSpawnPoints,
                patrolWaypoints
            );
            runtime.lastMoveOrderTime = -999;
        } else if (runtime.retreating && (hpRatio >= RECOVER_HP_THRESHOLD || targetKillable)) {
            runtime.retreating = false;
            runtime.retreatPosition = undefined;
            runtime.lastMoveOrderTime = -999;
        }
    }

    if (runtime.retreating) {
        const closestThreat = nearbyHeroes[0];
        const threatDist = closestThreat !== undefined ? distance2D(origin, closestThreat.GetAbsOrigin()) : 9999;

        if (
            now - runtime.retreatStartTime >= 3.5 &&
            now - runtime.lastHeroDamageTime <= 1.2 &&
            threatDist <= 500
        ) {
            runtime.retreating = false;
            runtime.retreatPosition = undefined;
            runtime.corneredUntilTime = now + 6.0;
        } else {
            if (
                fountainPositions.length > 0 &&
                hpRatio <= 0.42 &&
                (now - runtime.lastHeroDamageTime >= 2.5 || threatDist >= 750)
            ) {
                const tpScroll = ensureBossTpScroll(runtime, unit);
                if (tpScroll && tpScroll.IsFullyCastable()) {
                    let bestFountain = fountainPositions[0];
                    let bestDist = distance2D(origin, bestFountain);
                    for (const fp of fountainPositions) {
                        const d = distance2D(origin, fp);
                        if (d < bestDist) {
                            bestDist = d;
                            bestFountain = fp;
                        }
                    }
                    runtime.healingAtFountain = true;
                    ExecuteOrderFromTable({
                        UnitIndex: unit.entindex(),
                        OrderType: UnitOrder.CAST_POSITION,
                        Position: bestFountain,
                        AbilityIndex: tpScroll.entindex(),
                        Queue: false,
                    });
                    return;
                }
            }
            if (
                closestThreat !== undefined &&
                unit.CanEntityBeSeenByMyTeam(closestThreat) &&
                !unit.IsSilenced() &&
                threatDist <= 750
            ) {
                if (tryCastDefensiveItem(unit, nearbyHeroes.length, threatDist, runtime.lastHeroDamageTime, now, true)) {
                    return;
                }
            }

            if (
                !runtime.retreatPosition ||
                distance2D(origin, runtime.retreatPosition) <= 240 ||
                detectBossStuck(runtime, origin, now)
            ) {
                runtime.retreatPosition = pickVectorRetreatPosition(
                    origin,
                    nearbyHeroes,
                    now,
                    fountainPositions,
                    bossSpawnPoints,
                    patrolWaypoints
                );
                runtime.lastMoveOrderTime = -999;
            }

            if (!unit.IsMoving() || now - runtime.lastMoveOrderTime >= 0.75) {
                runtime.lastMoveOrderTime = now;
                runtime.lastAttackTargetIndex = undefined;
                tryUseMobilityItem(unit, runtime.retreatPosition, true);
                issueMoveOrder(unit, runtime.retreatPosition);
            }
            return;
        }
    }

    if (targetHero) {
        const canSee = unit.CanEntityBeSeenByMyTeam(targetHero);
        const heroPos = targetHero.GetAbsOrigin();
        const dist = distance2D(origin, heroPos);
        const targetIdx = targetHero.entindex();

        const prevTargetIdx = runtime.lastAttackTargetIndex;
        runtime.lastAttackTargetIndex = targetIdx;
        if (canSee) {
            runtime.lastKnownTargetPos = heroPos;
            runtime.lastKnownTargetTime = now;

            if (!unit.IsSilenced() && dist <= 950) {
                if (
                    tryCastHeroCombatKit(
                        unit,
                        runtime.definition,
                        targetHero,
                        nearbyHeroes,
                        runtime.inCourage,
                        runtime.lastHeroDamageTime,
                        now
                    )
                ) {
                    runtime.lastMoveOrderTime = now;
                    return;
                }
            }

            const preferredRange = brain?.getPreferredEngageRange?.(runtime, unit) ?? attackRange;
            if (dist > Math.max(attackRange + 80, preferredRange + 80)) {
                tryUseMobilityItem(unit, heroPos, false);
            }

            if (dist > attackRange + 140 && targetHero.IsMoving()) {
                if (now - runtime.lastMoveOrderTime >= 0.4 || !unit.IsMoving()) {
                    runtime.lastMoveOrderTime = now;
                    issueMoveOrder(unit, computeLeadPosition(origin, targetHero, dist));
                }
            } else if (
                !unit.IsAttacking() ||
                now - runtime.lastAttackOrderTime >= 0.75 ||
                prevTargetIdx !== targetIdx
            ) {
                runtime.lastAttackOrderTime = now;
                issueAttackTargetOrder(unit, targetHero);
            }
            return;
        }

        if (!unit.IsMoving() || now - runtime.lastMoveOrderTime >= 0.65) {
            runtime.lastMoveOrderTime = now;
            tryUseMobilityItem(unit, heroPos, false);
            issueMoveOrder(unit, heroPos);
        }
        return;
    }

    if (
        runtime.lastKnownTargetPos &&
        now - runtime.lastKnownTargetTime <= BOSS_FOW_CHASE_SECONDS &&
        !isNearAnyFountain(runtime.lastKnownTargetPos, fountainPositions, 1550)
    ) {
        const chaseDist = distance2D(origin, runtime.lastKnownTargetPos);
        if (chaseDist > 160) {
            if (!unit.IsMoving() || now - runtime.lastMoveOrderTime >= 0.7) {
                runtime.lastMoveOrderTime = now;
                tryUseMobilityItem(unit, runtime.lastKnownTargetPos, false);
                issueMoveOrder(unit, runtime.lastKnownTargetPos);
            }
            return;
        }
        runtime.lastKnownTargetPos = undefined;
    }
    runtime.lastAttackTargetIndex = undefined;

    const runeRadius = runtime.playstyle === "BRUISER" ? 1050 : 950;
    const nearbyRune = findNearbyRune(origin, runeRadius);
    if (nearbyRune) {
        const runeDist = distance2D(origin, nearbyRune.GetAbsOrigin());
        if (runeDist <= 150) {
            consumeRuneForBoss(runtime, unit, nearbyRune);
            return;
        }
        if (!unit.IsMoving() || now - runtime.lastMoveOrderTime >= 0.8) {
            runtime.lastMoveOrderTime = now;
            ExecuteOrderFromTable({
                UnitIndex: unit.entindex(),
                OrderType: UnitOrder.PICKUP_RUNE,
                TargetIndex: nearbyRune.entindex(),
                Queue: false,
            });
        }
        return;
    }

    const skipCreepsForGank =
        runtime.playstyle === "GANKER" &&
        runtime.targetWaypoint?.campSize === "gank" &&
        distance2D(origin, runtime.targetWaypoint.position) <= 2800;

    if (!skipCreepsForGank) {
        const nearbyCreeps = FindUnitsInRadius(
            BOSS_TEAM,
            origin,
            undefined,
            750,
            UnitTargetTeam.ENEMY,
            UnitTargetType.BASIC,
            UnitTargetFlags.FOW_VISIBLE,
            FindOrder.CLOSEST,
            false
        ).filter((c) => c && !c.IsNull() && IsValidEntity(c) && c.IsAlive());

        const targetCreep = selectPriorityCreepTarget(origin, nearbyCreeps);
        if (targetCreep) {
            const creepPos = targetCreep.GetAbsOrigin();
            const dist = distance2D(origin, creepPos);
            if (!unit.IsSilenced() && !unit.IsAttacking() && dist <= 420) {
                if (tryCastFarmAbilities(unit, runtime.definition, targetCreep, nearbyCreeps)) {
                    runtime.lastMoveOrderTime = now;
                    return;
                }
            }
            if (!unit.IsAttacking() && !unit.IsMoving()) {
                runtime.lastMoveOrderTime = now;
                issueAttackMoveOrder(unit, creepPos);
            }
            return;
        }
    }

    const stuck = detectBossStuck(runtime, origin, now);
    const shouldRefreshGank = runtime.playstyle === "GANKER" && now - runtime.lastMoveOrderTime >= 3.0;
    const isCampWaypoint =
        runtime.targetWaypoint !== undefined &&
        runtime.targetWaypoint.campSize !== "gank" &&
        runtime.targetWaypoint.campSize !== "hotspot";
    const campClearedMidRoute =
        isCampWaypoint &&
        runtime.targetWaypoint !== undefined &&
        countLiveNeutralsNear(runtime.targetWaypoint.position, 600) === 0;
    if (
        !runtime.targetWaypoint ||
        distance2D(origin, runtime.targetWaypoint.position) <= 280 ||
        stuck ||
        shouldRefreshGank ||
        campClearedMidRoute
    ) {
        if (runtime.targetWaypoint && !stuck && isCampWaypoint) {
            runtime.visitedWaypoints.set(runtime.targetWaypoint.key, now);
        }
        runtime.targetWaypoint = pickSmartWaypoint(runtime, origin, now, patrolWaypoints, fountainPositions);
        runtime.lastMoveOrderTime = -999;
    }

    if (!unit.IsAttacking() && (!unit.IsMoving() || now - runtime.lastMoveOrderTime >= 1.5)) {
        runtime.lastMoveOrderTime = now;
        tryUseMobilityItem(unit, runtime.targetWaypoint.position, false);
        if (skipCreepsForGank) {
            issueMoveOrder(unit, runtime.targetWaypoint.position);
        } else {
            issueAttackMoveOrder(unit, runtime.targetWaypoint.position);
        }
    }
}
