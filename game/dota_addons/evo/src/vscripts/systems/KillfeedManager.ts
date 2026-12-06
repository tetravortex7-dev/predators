import { EventBus } from "../core/EventBus";
import { EVO_BODIES_CATALOG } from "../data/bodies_catalog";
import { EVO_BOSSES_CATALOG } from "../data/bosses_catalog";
import { EVO_CONSTANTS } from "../data/game_constants";
import { BossManager } from "./BossManager";
import { BOSS_HERO_KILL_GOLD } from "./boss/boss_types";

export type EvoKillfeedKind =
    | "hero_killed_hero"
    | "boss_killed_hero"
    | "neutral_killed_hero"
    | "hero_suicide"
    | "hero_killed_boss"
    | "duel_won"
    | "evolution"
    | "duel_rune_drop";

export interface EvoKillfeedEventPayload {
    kind: EvoKillfeedKind;
    killer_pid?: number;
    killer_team?: number;
    killer_hero?: string;
    victim_pid?: number;
    victim_team?: number;
    victim_hero?: string;
    boss_id?: string;
    boss_unit?: string;
    attacker_unit?: string;
    streak?: number;
    is_solo?: number;
    score_delta?: number;
    gold?: number;
    tier_index?: number;
    body_id?: string;
    rune_loc?: string;
}

const ASSIST_WINDOW_SECONDS = 15;
const MONSTER_KILL_SOUND = "announcer_killing_spree_announcer_kill_monster_01";

export class KillfeedManager {
    private readonly killStreaks: Map<PlayerID, number> = new Map();
    private readonly recentDamagers: Map<PlayerID, Map<PlayerID, number>> = new Map();
    private readonly lastHeroScoreDelta: Map<string, number> = new Map();
    private testRunToken = 0;

    constructor(
        private readonly eventBus: EventBus,
        private readonly bossManager: BossManager
    ) {}

    public init(): void {
        ListenToGameEvent("entity_hurt", (event) => this.onEntityHurt(event), undefined);
        ListenToGameEvent("entity_killed", (event) => this.onEntityKilled(event), undefined);

        this.eventBus.on("team_score_changed", ({ team, delta, reason }) => {
            if (delta > 0) {
                this.lastHeroScoreDelta.set(`${team}:${reason}`, delta);
            }
        });

        this.eventBus.on("boss_event", ({ bossId, event, level, killerTeam, killerPlayerId }) => {
            if (event !== "killed" || killerPlayerId === undefined || !PlayerResource.IsValidPlayerID(killerPlayerId)) {
                return;
            }
            const def = EVO_BOSSES_CATALOG.find((b) => b.id === bossId);
            const team = killerTeam ?? PlayerResource.GetTeam(killerPlayerId);
            const scoreDelta =
                this.lastHeroScoreDelta.get(`${team}:boss_kill`) ??
                Math.round(
                    EVO_CONSTANTS.SCORE_BOSS_MIN +
                        Math.min(1, Math.max(0, (level - 1) / (EVO_CONSTANTS.MAX_HERO_LEVEL - 1))) *
                            (EVO_CONSTANTS.SCORE_BOSS_MAX - EVO_CONSTANTS.SCORE_BOSS_MIN)
                );
            this.broadcastEvent({
                kind: "hero_killed_boss",
                killer_pid: killerPlayerId,
                killer_team: team,
                killer_hero: this.getPlayerHeroName(killerPlayerId),
                boss_id: bossId,
                boss_unit: def ? def.unitName : "npc_dota_hero_chaos_knight",
                score_delta: scoreDelta,
            });
        });

        this.eventBus.on("duel_finished", ({ winnerId, loserId, isTiebreaker }) => {
            if (winnerId === undefined || !PlayerResource.IsValidPlayerID(winnerId)) return;
            const winnerTeam = PlayerResource.GetTeam(winnerId);
            const scoreDelta = isTiebreaker
                ? 0
                : this.lastHeroScoreDelta.get(`${winnerTeam}:duel_win`) ?? EVO_CONSTANTS.SCORE_DUEL_WIN;
            const payload: EvoKillfeedEventPayload = {
                kind: "duel_won",
                killer_pid: winnerId,
                killer_team: winnerTeam,
                killer_hero: this.getPlayerHeroName(winnerId),
                score_delta: scoreDelta,
            };
            if (loserId !== undefined && PlayerResource.IsValidPlayerID(loserId)) {
                payload.victim_pid = loserId;
                payload.victim_team = PlayerResource.GetTeam(loserId);
                payload.victim_hero = this.getPlayerHeroName(loserId);
            }
            this.broadcastEvent(payload);
        });

        this.eventBus.on("body_morphed", ({ playerId, newBodyId, tierIndex }) => {
            if (tierIndex < 2 || !PlayerResource.IsValidPlayerID(playerId)) return;
            const body = EVO_BODIES_CATALOG.find((b) => b.id === newBodyId);
            this.broadcastEvent({
                kind: "evolution",
                killer_pid: playerId,
                killer_team: PlayerResource.GetTeam(playerId),
                killer_hero: body ? body.heroClass : this.getPlayerHeroName(playerId),
                tier_index: tierIndex,
                body_id: newBodyId,
            });
        });

        this.eventBus.on("dev_command", ({ playerId, command }) => {
            if (command === "-evo_test") {
                this.runKillfeedTestSequence(playerId);
            }
        });
    }

    public broadcastEvent(payload: EvoKillfeedEventPayload): void {
        CustomGameEventManager.Send_ServerToAllClients("evo_killfeed_event" as never, payload as never);
    }

    private runKillfeedTestSequence(playerId: PlayerID): void {
        const myTeam = PlayerResource.GetTeam(playerId);
        const myHero = this.getPlayerHeroName(playerId);
        const otherTeam = myTeam === DotaTeam.GOODGUYS ? DotaTeam.BADGUYS : DotaTeam.GOODGUYS;
        const thirdTeam = DotaTeam.CUSTOM_1;

        const steps: Array<{ payload: EvoKillfeedEventPayload; playMonsterSound?: boolean }> = [
            {
                payload: {
                    kind: "hero_killed_hero",
                    killer_pid: playerId,
                    killer_team: myTeam,
                    killer_hero: myHero,
                    victim_pid: 1,
                    victim_team: otherTeam,
                    victim_hero: "npc_dota_hero_spectre",
                    streak: 3,
                    is_solo: 1,
                    score_delta: 25,
                },
            },
            {
                playMonsterSound: true,
                payload: {
                    kind: "boss_killed_hero",
                    boss_id: "evo_boss_chaos_knight",
                    boss_unit: "npc_dota_hero_chaos_knight",
                    victim_pid: playerId,
                    victim_team: myTeam,
                    victim_hero: myHero,
                    gold: BOSS_HERO_KILL_GOLD,
                },
            },
            {
                payload: {
                    kind: "neutral_killed_hero",
                    attacker_unit: "npc_dota_neutral_centaur_khan",
                    victim_pid: playerId,
                    victim_team: myTeam,
                    victim_hero: myHero,
                },
            },
            {
                payload: {
                    kind: "hero_suicide",
                    victim_pid: playerId,
                    victim_team: myTeam,
                    victim_hero: myHero,
                },
            },
            {
                payload: {
                    kind: "hero_killed_boss",
                    killer_pid: playerId,
                    killer_team: myTeam,
                    killer_hero: myHero,
                    boss_id: "evo_boss_nevermore",
                    boss_unit: "npc_dota_hero_nevermore",
                    score_delta: 85,
                },
            },
            {
                payload: {
                    kind: "duel_won",
                    killer_pid: playerId,
                    killer_team: myTeam,
                    killer_hero: myHero,
                    victim_pid: 1,
                    victim_team: otherTeam,
                    victim_hero: "npc_dota_hero_slark",
                    score_delta: 35,
                },
            },
            {
                payload: {
                    kind: "evolution",
                    killer_pid: playerId,
                    killer_team: myTeam,
                    killer_hero: myHero,
                    tier_index: 3,
                    body_id: "evo_body_t3_bristle_dread",
                },
            },
            {
                payload: {
                    kind: "duel_rune_drop",
                    killer_pid: playerId,
                    killer_team: thirdTeam,
                    rune_loc: "#DOTA_HUD_Rune_DoubleDamage",
                },
            },
        ];

        const token = ++this.testRunToken;
        let idx = 0;
        GameRules.GetGameModeEntity().SetContextThink(
            "EvoKillfeedTestSequence",
            () => {
                if (token !== this.testRunToken || idx >= steps.length) {
                    return undefined;
                }
                const step = steps[idx];
                idx++;
                if (step.playMonsterSound) {
                    EmitGlobalSound(MONSTER_KILL_SOUND);
                }
                this.broadcastEvent(step.payload);
                return idx < steps.length ? 5.0 : undefined;
            },
            0.1
        );
    }

    private onEntityHurt(event: GameEventProvidedProperties & EntityHurtEvent): void {
        if (event.entindex_attacker === undefined) return;
        const victim = EntIndexToHScript(event.entindex_killed);
        const attacker = EntIndexToHScript(event.entindex_attacker);
        if (!victim || victim.IsNull() || !IsValidEntity(victim) || !victim.IsBaseNPC() || !victim.IsRealHero()) return;
        if (!attacker || attacker.IsNull() || !IsValidEntity(attacker) || !attacker.IsBaseNPC()) return;

        const victimPid = victim.GetPlayerOwnerID();
        const attackerPid = attacker.GetPlayerOwnerID();
        if (!PlayerResource.IsValidPlayerID(victimPid) || !PlayerResource.IsValidPlayerID(attackerPid)) return;
        if (victimPid === attackerPid) return;

        let map = this.recentDamagers.get(victimPid);
        if (!map) {
            map = new Map();
            this.recentDamagers.set(victimPid, map);
        }
        map.set(attackerPid, GameRules.GetDOTATime(false, false));
    }

    private onEntityKilled(event: GameEventProvidedProperties & EntityKilledEvent): void {
        const victim = EntIndexToHScript(event.entindex_killed);
        if (!victim || victim.IsNull() || !IsValidEntity(victim) || !victim.IsBaseNPC() || !victim.IsRealHero()) return;

        const victimPid = victim.GetPlayerOwnerID();
        if (!PlayerResource.IsValidPlayerID(victimPid)) return;

        const victimTeam = victim.GetTeamNumber();
        const victimHero = victim.GetUnitName();
        this.killStreaks.set(victimPid, 0);

        const attacker =
            event.entindex_attacker !== undefined ? EntIndexToHScript(event.entindex_attacker) : undefined;
        const validAttacker =
            attacker && !attacker.IsNull() && IsValidEntity(attacker) && attacker.IsBaseNPC()
                ? attacker
                : undefined;

        const bossInfo = validAttacker ? this.bossManager.getBossInfoByEntity(validAttacker) : undefined;
        if (bossInfo) {
            this.recentDamagers.delete(victimPid);
            EmitGlobalSound(MONSTER_KILL_SOUND);
            this.broadcastEvent({
                kind: "boss_killed_hero",
                boss_id: bossInfo.bossId,
                boss_unit: bossInfo.unitName,
                victim_pid: victimPid,
                victim_team: victimTeam,
                victim_hero: victimHero,
                gold: BOSS_HERO_KILL_GOLD,
            });
            return;
        }

        const killerPid = validAttacker ? validAttacker.GetPlayerOwnerID() : (-1 as PlayerID);
        if (PlayerResource.IsValidPlayerID(killerPid)) {
            if (killerPid === victimPid) {
                this.recentDamagers.delete(victimPid);
                this.broadcastEvent({
                    kind: "hero_suicide",
                    victim_pid: victimPid,
                    victim_team: victimTeam,
                    victim_hero: victimHero,
                });
                return;
            }

            const killerTeam = PlayerResource.GetTeam(killerPid);
            const newStreak = (this.killStreaks.get(killerPid) ?? 0) + 1;
            this.killStreaks.set(killerPid, newStreak);
            const isSolo = this.checkSoloKill(victimPid, killerPid);
            this.recentDamagers.delete(victimPid);

            const scoreDelta =
                this.lastHeroScoreDelta.get(`${killerTeam}:hero_kill`) ?? EVO_CONSTANTS.SCORE_HERO_KILL;

            this.broadcastEvent({
                kind: "hero_killed_hero",
                killer_pid: killerPid,
                killer_team: killerTeam,
                killer_hero: this.getPlayerHeroName(killerPid),
                victim_pid: victimPid,
                victim_team: victimTeam,
                victim_hero: victimHero,
                streak: newStreak,
                is_solo: isSolo ? 1 : 0,
                score_delta: scoreDelta,
            });
            return;
        }

        this.recentDamagers.delete(victimPid);
        this.broadcastEvent({
            kind: "neutral_killed_hero",
            attacker_unit: validAttacker ? validAttacker.GetUnitName() : "",
            victim_pid: victimPid,
            victim_team: victimTeam,
            victim_hero: victimHero,
        });
    }

    private checkSoloKill(victimPid: PlayerID, killerPid: PlayerID): boolean {
        const map = this.recentDamagers.get(victimPid);
        if (!map) return true;
        const now = GameRules.GetDOTATime(false, false);
        for (const [damagerPid, timestamp] of map.entries()) {
            if (damagerPid !== killerPid && now - timestamp <= ASSIST_WINDOW_SECONDS) {
                return false;
            }
        }
        return true;
    }

    private getPlayerHeroName(playerId: PlayerID): string {
        const hero = PlayerResource.GetSelectedHeroEntity(playerId);
        if (hero && !hero.IsNull() && IsValidEntity(hero)) {
            return hero.GetUnitName();
        }
        return PlayerResource.GetSelectedHeroName(playerId);
    }
}
