import { BossPlaystyle } from "../../../data/bosses_catalog";
import { ActiveBossRuntime, PatrolWaypoint } from "../boss_types";

export interface BossBrainContext {
    readonly runtime: ActiveBossRuntime;
    readonly unit: CDOTA_BaseNPC;
    readonly origin: Vector;
    readonly now: number;
    readonly hpRatio: number;
    readonly manaRatio: number;
    readonly nearbyHeroes: readonly CDOTA_BaseNPC[];
    readonly targetHero?: CDOTA_BaseNPC;
    readonly fountainPositions: readonly Vector[];
    readonly patrolWaypoints: readonly PatrolWaypoint[];
}

export interface BossBrain {
    readonly bossId: string;
    resolvePlaystyle?(
        runtime: ActiveBossRuntime,
        unit: CDOTA_BaseNPC,
        now: number,
        suggested: BossPlaystyle
    ): BossPlaystyle;
    scoreHeroTarget?(
        runtime: ActiveBossRuntime,
        unit: CDOTA_BaseNPC,
        hero: CDOTA_BaseNPC,
        dist: number
    ): number;
    getPreferredEngageRange?(runtime: ActiveBossRuntime, unit: CDOTA_BaseNPC): number | undefined;
    chooseTalent?(
        runtime: ActiveBossRuntime | undefined,
        hero: CDOTA_BaseNPC_Hero,
        tier: number,
        left: CDOTABaseAbility,
        right: CDOTABaseAbility
    ): CDOTABaseAbility | undefined;
    useCombatAbilities?(
        unit: CDOTA_BaseNPC,
        target: CDOTA_BaseNPC,
        nearbyHeroes: readonly CDOTA_BaseNPC[],
        inCourage: boolean
    ): boolean;
    useFarmAbilities?(
        unit: CDOTA_BaseNPC,
        targetCreep: CDOTA_BaseNPC,
        nearbyCreeps: readonly CDOTA_BaseNPC[]
    ): boolean;
    onPostTick?(ctx: BossBrainContext): void;
}
