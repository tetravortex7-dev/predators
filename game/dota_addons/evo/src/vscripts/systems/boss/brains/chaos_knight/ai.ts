import { BossPlaystyle } from "../../../../data/bosses_catalog";
import {
    ActiveBossRuntime,
    BOSS_TEAM,
    PatrolWaypoint,
    countLiveNeutralsNear,
    distance2D,
    isCampUnlockedForBoss,
    isHeroProtectedByFountain,
    isNearAnyFountain,
} from "../../boss_types";
import { analyzeEnemyThreatProfile } from "../../boss_itemizer";
import { BossBrain, BossBrainContext } from "../boss_brain_types";
import { useChaosKnightCombatAbilities, useChaosKnightFarmAbilities } from "./use_abilities";

const illusionLastOrderTime: Map<EntityIndex, number> = new Map();
const illusionTargetSpot: Map<EntityIndex, Vector> = new Map();

function pickIllusionFarmSpot(
    illuOrigin: Vector,
    slotOffset: number,
    matchTime: number,
    patrolWaypoints: readonly PatrolWaypoint[],
    fountainPositions: readonly Vector[]
): Vector | undefined {
    const populated = patrolWaypoints.filter(
        (wp) =>
            isCampUnlockedForBoss(wp.campSize, matchTime) &&
            !isNearAnyFountain(wp.position, fountainPositions, 1550) &&
            countLiveNeutralsNear(wp.position, 600) > 0
    );
    if (populated.length === 0) return undefined;

    const sorted = [...populated].sort(
        (a, b) => distance2D(illuOrigin, a.position) - distance2D(illuOrigin, b.position)
    );
    const pickIdx = Math.min(sorted.length - 1, slotOffset % Math.min(3, sorted.length));
    return sorted[pickIdx].position;
}

function controlChaosKnightIllusions(ctx: BossBrainContext): void {
    const { unit, now, targetHero, fountainPositions, patrolWaypoints } = ctx;
    const unitName = unit.GetUnitName();

    const allies = FindUnitsInRadius(
        BOSS_TEAM,
        ctx.origin,
        undefined,
        FIND_UNITS_EVERYWHERE,
        UnitTargetTeam.FRIENDLY,
        UnitTargetType.HERO,
        UnitTargetFlags.NONE,
        FindOrder.ANY,
        false
    );

    const illusions: CDOTA_BaseNPC[] = [];
    for (const ally of allies) {
        if (!ally || ally.IsNull() || !IsValidEntity(ally) || !ally.IsAlive()) continue;
        if (ally === unit || !ally.IsIllusion()) continue;
        if (ally.GetUnitName() !== unitName) continue;
        illusions.push(ally);
    }
    if (illusions.length === 0) return;

    const canFocusHero =
        targetHero !== undefined &&
        !targetHero.IsNull() &&
        IsValidEntity(targetHero) &&
        targetHero.IsAlive() &&
        !targetHero.IsInvisible() &&
        !targetHero.IsInvulnerable() &&
        unit.CanEntityBeSeenByMyTeam(targetHero) &&
        !isHeroProtectedByFountain(targetHero, fountainPositions) &&
        distance2D(ctx.origin, targetHero.GetAbsOrigin()) <= 1400;

    for (let i = 0; i < illusions.length; i++) {
        const illu = illusions[i];
        const illuIdx = illu.entindex();
        const lastOrder = illusionLastOrderTime.get(illuIdx) ?? -999;

        if (canFocusHero && targetHero !== undefined) {
            if (!illu.IsAttacking() || now - lastOrder >= 0.75) {
                illusionLastOrderTime.set(illuIdx, now);
                ExecuteOrderFromTable({
                    UnitIndex: illuIdx,
                    OrderType: UnitOrder.ATTACK_TARGET,
                    TargetIndex: targetHero.entindex(),
                    Queue: false,
                });
            }
            continue;
        }

        const illuPos = illu.GetAbsOrigin();
        const nearbyCreeps = FindUnitsInRadius(
            BOSS_TEAM,
            illuPos,
            undefined,
            850,
            UnitTargetTeam.ENEMY,
            UnitTargetType.BASIC,
            UnitTargetFlags.FOW_VISIBLE,
            FindOrder.CLOSEST,
            false
        ).filter((c) => c && !c.IsNull() && IsValidEntity(c) && c.IsAlive());

        if (nearbyCreeps.length > 0) {
            if (!illu.IsAttacking() && (!illu.IsMoving() || now - lastOrder >= 1.0)) {
                illusionLastOrderTime.set(illuIdx, now);
                ExecuteOrderFromTable({
                    UnitIndex: illuIdx,
                    OrderType: UnitOrder.ATTACK_MOVE,
                    Position: nearbyCreeps[0].GetAbsOrigin(),
                    Queue: false,
                });
            }
            continue;
        }

        const currentSpot = illusionTargetSpot.get(illuIdx);
        const spotStillPopulated = currentSpot !== undefined && countLiveNeutralsNear(currentSpot, 600) > 0;
        const needsNewSpot =
            !spotStillPopulated ||
            distance2D(illuPos, currentSpot!) <= 240 ||
            (!illu.IsAttacking() && !illu.IsMoving()) ||
            now - lastOrder >= 1.5;

        if (!illu.IsAttacking() && needsNewSpot) {
            const farmSpot =
                spotStillPopulated && currentSpot !== undefined && distance2D(illuPos, currentSpot) > 240
                    ? currentSpot
                    : pickIllusionFarmSpot(illuPos, i, now, patrolWaypoints, fountainPositions);
            if (farmSpot) {
                illusionTargetSpot.set(illuIdx, farmSpot);
                illusionLastOrderTime.set(illuIdx, now);
                ExecuteOrderFromTable({
                    UnitIndex: illuIdx,
                    OrderType: UnitOrder.ATTACK_MOVE,
                    Position: farmSpot,
                    Queue: false,
                });
            } else {
                illusionTargetSpot.delete(illuIdx);
                if (distance2D(illuPos, ctx.origin) > 450 && now - lastOrder >= 1.2) {
                    illusionLastOrderTime.set(illuIdx, now);
                    ExecuteOrderFromTable({
                        UnitIndex: illuIdx,
                        OrderType: UnitOrder.ATTACK_MOVE,
                        Position: ctx.origin,
                        Queue: false,
                    });
                }
            }
        }
    }
}

export const CHAOS_KNIGHT_BOSS_BRAIN: BossBrain = {
    bossId: "evo_boss_chaos_knight",

    resolvePlaystyle(
        runtime: ActiveBossRuntime,
        unit: CDOTA_BaseNPC,
        _now: number,
        suggested: BossPlaystyle
    ): BossPlaystyle {
        if (runtime.inCourage) return "BRUISER";
        const phantasm = unit.FindAbilityByName("chaos_knight_phantasm");
        if (!phantasm || phantasm.IsNull() || phantasm.GetLevel() <= 0) {
            return suggested;
        }
        const hpRatio = unit.GetHealthPercent() / 100;
        if (phantasm.IsCooldownReady() && hpRatio >= 0.72) {
            return suggested === "FARMER" ? "BRUISER" : "GANKER";
        }
        if (phantasm.GetCooldownTimeRemaining() > 18 && hpRatio < 0.8) {
            return "FARMER";
        }
        return suggested;
    },

    scoreHeroTarget(
        _runtime: ActiveBossRuntime,
        unit: CDOTA_BaseNPC,
        hero: CDOTA_BaseNPC,
        dist: number
    ): number {
        let bonus = 0;
        if (hero.IsChanneling() && dist <= 650) {
            bonus += 550;
        }
        const rift = unit.FindAbilityByName("chaos_knight_reality_rift");
        if (rift && !rift.IsNull() && rift.GetLevel() > 0 && rift.IsFullyCastable() && dist <= 650) {
            bonus += 160;
        }
        return bonus;
    },

    getPreferredEngageRange(_runtime: ActiveBossRuntime, unit: CDOTA_BaseNPC): number | undefined {
        const rift = unit.FindAbilityByName("chaos_knight_reality_rift");
        if (rift && !rift.IsNull() && rift.GetLevel() > 0 && rift.IsFullyCastable()) {
            return Math.max(550, rift.GetCastRange(unit.GetAbsOrigin(), undefined));
        }
        return undefined;
    },

    chooseTalent(
        runtime: ActiveBossRuntime | undefined,
        _hero: CDOTA_BaseNPC_Hero,
        tier: number,
        left: CDOTABaseAbility,
        right: CDOTABaseAbility
    ): CDOTABaseAbility | undefined {
        const style = runtime?.playstyle ?? "BRUISER";
        const profile = analyzeEnemyThreatProfile();
        let targetName: string | undefined;

        if (tier === 0) {
            targetName =
                style === "GANKER" || profile === "MAGES"
                    ? "special_bonus_unique_chaos_knight_2"
                    : "special_bonus_unique_chaos_knight_6";
        } else if (tier === 1) {
            targetName =
                style === "GANKER"
                    ? "special_bonus_unique_chaos_knight_8"
                    : "special_bonus_strength_10";
        } else if (tier === 2) {
            targetName =
                style === "GANKER" && profile !== "MAGES" && profile !== "CARRIES"
                    ? "special_bonus_unique_chaos_knight_3"
                    : "special_bonus_unique_chaos_knight";
        } else if (tier === 3) {
            targetName =
                style === "BRUISER" || profile === "TANKS"
                    ? "special_bonus_unique_chaos_knight_5"
                    : "special_bonus_unique_chaos_knight_7";
        }

        if (!targetName) return undefined;
        if (left.GetAbilityName() === targetName) return left;
        if (right.GetAbilityName() === targetName) return right;
        return undefined;
    },

    useCombatAbilities: useChaosKnightCombatAbilities,
    useFarmAbilities: useChaosKnightFarmAbilities,
    onPostTick: controlChaosKnightIllusions,
};
