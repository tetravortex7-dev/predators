import { EventBus } from "../core/EventBus";
import { EVO_BOSSES_CATALOG, getBossDefinition } from "../data/bosses_catalog";
import { EVO_CONSTANTS } from "../data/game_constants";
import { HeroAppearance, HeroAppearancePreset } from "../lib/HeroAppearance";
import { pickRandomBossSpawnOrigin, tickBossRoamingAI } from "./boss/boss_combat";
import {
    applyBossMutations, computeLobbyPowerIndex, dropBossCore, equipPurchasedItems,
    grantBossProgress, syncBossAbilitiesLevel, syncBossCatchupOnSpawn,
    tickBossLiveCatchup, upgradeBossHeroAbilities,
} from "./boss/boss_progression";
import {
    applyBossPlaystyleAppearance, pickSmartWaypoint,
    recordBossIncomingThreat, recordBossMapHotspot,
} from "./boss/boss_tactics";
import {
    ActiveBossRuntime, BOSS_AI_TICK_SECONDS, BOSS_CREEP_XP_MULTIPLIER,
    BOSS_DEAD_PASSIVE_RATIO, BOSS_HERO_KILL_GOLD, BOSS_HERO_KILL_XP,
    BOSS_PASSIVE_GOLD_PER_SEC, BOSS_PASSIVE_XP_PER_SEC, BOSS_TEAM,
    BossSpawnPoint, PatrolWaypoint, computeBossScale, createBossRuntime,
    discoverBossMapPositions, getBossRequiredXp, resetBossCombatState, updateBossMinimapVision,
} from "./boss/boss_types";

export class BossManager {
    private readonly bosses: Map<string, ActiveBossRuntime> = new Map();
    private readonly entIndexToBossId: Map<EntityIndex, string> = new Map();
    private patrolWaypoints: PatrolWaypoint[] = [];
    private bossSpawnPoints: BossSpawnPoint[] = [];
    private fountainPositions: Vector[] = [];
    private activeBossIds: string[] = [];
    private thinkerStarted = false;
    private devSpawned = false;

    constructor(private readonly eventBus: EventBus) {}

    public init(): void {
        const discovered = discoverBossMapPositions();
        this.fountainPositions = discovered.fountainPositions;
        this.bossSpawnPoints = discovered.bossSpawnPoints;
        this.patrolWaypoints = discovered.patrolWaypoints;

        ListenToGameEvent("game_rules_state_change", () => this.onGameStateChange(), undefined);
        ListenToGameEvent("entity_killed", (event) => this.onEntityKilled(event), undefined);
        ListenToGameEvent("entity_hurt", (event) => this.onEntityHurt(event), undefined);

        this.eventBus.on("boss_event", ({ bossId, event }) => {
            if (event === "announced" && !this.activeBossIds.includes(bossId)) {
                this.activeBossIds.push(bossId);
            }
        });
        this.eventBus.on("phase_changed", ({ newPhase }) => {
            if (newPhase === "SURFACE") this.spawnMatchBosses();
        });
        this.eventBus.on("dev_command", ({ command, args }) => {
            if (command === "-evo_boss") this.onDevBossCommand(args);
        });
    }

    private onGameStateChange(): void {
        if (GameRules.State_Get() === GameState.GAME_IN_PROGRESS && IsInToolsMode() && !this.devSpawned) {
            this.devSpawned = true;
            this.spawnMatchBosses();
        }
    }

    public getBossInfoByEntity(entity: CDOTA_BaseNPC): { bossId: string; unitName: string } | undefined {
        const entIndex = entity.entindex();
        for (const runtime of this.bosses.values()) {
            if (runtime.entIndex === entIndex) {
                return { bossId: runtime.definition.id, unitName: runtime.definition.unitName };
            }
        }
        const owner = entity.GetOwner();
        if (owner && !owner.IsNull() && IsValidEntity(owner)) {
            const ownerIdx = owner.entindex();
            for (const runtime of this.bosses.values()) {
                if (runtime.entIndex === ownerIdx) {
                    return { bossId: runtime.definition.id, unitName: runtime.definition.unitName };
                }
            }
        }
        return undefined;
    }

    public getStrongestAliveBoss(): { bossId: string; unit: CDOTA_BaseNPC; level: number } | undefined {
        let best: { bossId: string; unit: CDOTA_BaseNPC; level: number } | undefined;
        for (const runtime of this.bosses.values()) {
            const unit = runtime.unit;
            if (!unit || unit.IsNull() || !IsValidEntity(unit) || !unit.IsAlive()) continue;
            if (!best || runtime.level > best.level) {
                best = { bossId: runtime.definition.id, unit, level: runtime.level };
            }
        }
        return best;
    }

    public prepareBossForArena(bossId: string, spawnPos: Vector, lookTarget: Vector): Vector | undefined {
        const runtime = this.bosses.get(bossId);
        if (!runtime) return undefined;
        const unit = runtime.unit;
        if (!unit || unit.IsNull() || !IsValidEntity(unit) || !unit.IsAlive()) return undefined;

        const returnPos = unit.GetAbsOrigin();
        resetBossCombatState(runtime);

        unit.Purge(false, true, false, true, true);
        unit.SetHealth(unit.GetMaxHealth());
        unit.SetMana(unit.GetMaxMana());

        for (let i = 0; i < unit.GetAbilityCount(); i++) {
            const ability = unit.GetAbilityByIndex(i);
            if (ability && !ability.IsNull()) ability.EndCooldown();
        }
        for (let slot = 0; slot < 9; slot++) {
            const item = unit.GetItemInSlot(slot);
            if (item && !item.IsNull()) item.EndCooldown();
        }

        FindClearSpaceForUnit(unit, spawnPos, true);
        unit.Stop();
        const dir = Vector(lookTarget.x - spawnPos.x, lookTarget.y - spawnPos.y, 0).Normalized();
        unit.SetForwardVector(dir);
        return returnPos;
    }

    public returnBossFromArena(bossId: string, returnPos: Vector, bossWon: boolean): void {
        const runtime = this.bosses.get(bossId);
        if (!runtime) return;
        const unit = runtime.unit;
        if (!unit || unit.IsNull() || !IsValidEntity(unit) || !unit.IsAlive()) return;

        resetBossCombatState(runtime, returnPos, GameRules.GetDOTATime(false, false));
        FindClearSpaceForUnit(unit, returnPos, true);
        unit.Stop();

        if (bossWon) {
            grantBossProgress(
                runtime,
                EVO_CONSTANTS.BOSS_DUEL_DEFEAT_BONUS_XP,
                EVO_CONSTANTS.BOSS_DUEL_DEFEAT_BONUS_GOLD
            );
            this.triggerCourage(runtime);
        }
    }

    public spawnMatchBosses(): void {
        if (this.activeBossIds.length === 0 && EVO_BOSSES_CATALOG.length > 0) {
            const forcedBossId: string = EVO_CONSTANTS.DEV_FORCE_BOSS_ID;
            if (IsInToolsMode() && forcedBossId !== "" && getBossDefinition(forcedBossId)) {
                this.activeBossIds.push(forcedBossId);
            } else {
                const pool = EVO_BOSSES_CATALOG.map((b) => b.id);
                while (this.activeBossIds.length < EVO_CONSTANTS.BOSS_COUNT_PER_MATCH && pool.length > 0) {
                    const pick = RandomInt(0, pool.length - 1);
                    this.activeBossIds.push(pool.splice(pick, 1)[0]);
                }
            }
        }
        const idsToSpawn = this.activeBossIds;
        const now = GameRules.GetDOTATime(false, false);

        for (const bossId of idsToSpawn) {
            const def = getBossDefinition(bossId);
            if (!def) continue;

            let runtime = this.bosses.get(bossId);
            if (!runtime) {
                runtime = createBossRuntime(def, now);
                this.bosses.set(bossId, runtime);
            }
            if (!runtime.unit || runtime.unit.IsNull() || !IsValidEntity(runtime.unit) || !runtime.unit.IsAlive()) {
                this.spawnBossUnit(runtime);
            }
        }

        if (!this.thinkerStarted) {
            this.thinkerStarted = true;
            GameRules.GetGameModeEntity().SetContextThink(
                "EvoBossManagerThink",
                () => this.onThink(),
                BOSS_AI_TICK_SECONDS
            );
        }
    }

    public setBossWearables(bossId: string, preset: HeroAppearancePreset): boolean {
        const runtime = this.bosses.get(bossId);
        if (!runtime) return false;
        const unit = runtime.unit;
        if (!unit || unit.IsNull() || !IsValidEntity(unit)) return false;
        HeroAppearance.applyPreset(unit, { ...preset, scale: computeBossScale(runtime.definition, runtime.level) });
        return true;
    }

    private spawnBossUnit(runtime: ActiveBossRuntime): void {
        const spawnOrigin = pickRandomBossSpawnOrigin(runtime, this.bossSpawnPoints, this.fountainPositions);
        const now = GameRules.GetDOTATime(false, false);
        syncBossCatchupOnSpawn(runtime, now);

        if (runtime.unit && !runtime.unit.IsNull() && IsValidEntity(runtime.unit) && runtime.unit.IsHero()) {
            runtime.unit.RespawnHero(false, false);
            FindClearSpaceForUnit(runtime.unit, spawnOrigin, true);
            this.finalizeSpawnedBoss(runtime, runtime.unit, now, false);
            return;
        }

        CreateUnitByNameAsync(
            runtime.definition.unitName,
            spawnOrigin,
            true,
            undefined,
            undefined,
            BOSS_TEAM,
            (unit) => {
                if (!unit || unit.IsNull() || !IsValidEntity(unit)) return;
                this.finalizeSpawnedBoss(runtime, unit, now, true);
            }
        );
    }

    private finalizeSpawnedBoss(
        runtime: ActiveBossRuntime,
        unit: CDOTA_BaseNPC,
        now: number,
        isFreshSpawn: boolean
    ): void {
        runtime.unit = unit;
        runtime.entIndex = unit.entindex();
        runtime.spawnTime = now;
        runtime.respawnAtTime = undefined;
        resetBossCombatState(runtime, unit.GetAbsOrigin(), now);
        runtime.targetWaypoint = pickSmartWaypoint(
            runtime,
            unit.GetAbsOrigin(),
            now,
            this.patrolWaypoints,
            this.fountainPositions
        );
        this.entIndexToBossId.set(unit.entindex(), runtime.definition.id);

        const targetScale = computeBossScale(runtime.definition, runtime.level);
        if (runtime.definition.appearance) {
            HeroAppearance.applyPreset(unit, { ...runtime.definition.appearance, scale: targetScale });
        } else {
            unit.SetModelScale(targetScale);
        }

        if (unit.IsHero()) {
            unit.SetRespawnsDisabled(true);
            while (unit.GetLevel() < runtime.level) unit.HeroLevelUp(false);
            upgradeBossHeroAbilities(unit, runtime.definition, runtime);
        } else if (unit.IsCreature()) {
            const delta = runtime.level - unit.GetLevel();
            if (delta > 0) unit.CreatureLevelUp(delta);
            syncBossAbilitiesLevel(unit, runtime.level);
        }

        if (isFreshSpawn) equipPurchasedItems(unit, runtime);
        applyBossPlaystyleAppearance(runtime, unit);
        const lobbyIndex = computeLobbyPowerIndex();
        unit.AddNewModifier(unit, undefined, "modifier_evo_boss_resilience", { lobby_tier: lobbyIndex.targetTier });
        applyBossMutations(runtime, unit, lobbyIndex.targetTier);
        if (runtime.inCourage) unit.AddNewModifier(unit, undefined, "modifier_evo_boss_courage", {});

        this.emitBossAnnouncement(runtime, "spawned");
        if (IsInToolsMode()) {
            GameRules.SendCustomMessage(
                `[Evo] Third-Party Boss spawned: ${runtime.definition.id} (Lv.${runtime.level})`,
                0,
                0
            );
        }
    }

    private emitBossAnnouncement(
        runtime: ActiveBossRuntime,
        event: "spawned" | "killed" | "courage",
        killerTeam?: DotaTeam,
        killerPlayerId?: PlayerID
    ): void {
        this.eventBus.emit("boss_event", {
            bossId: runtime.definition.id,
            level: runtime.level,
            event,
            killerTeam,
            killerPlayerId,
        });
        CustomGameEventManager.Send_ServerToAllClients(
            "evo_boss_announcement" as never,
            { boss_id: runtime.definition.id, level: runtime.level, event } as never
        );
    }

    private onThink(): number {
        const now = GameRules.GetDOTATime(false, false);

        for (const runtime of this.bosses.values()) {
            const unit = runtime.unit;
            if (!unit || unit.IsNull() || !IsValidEntity(unit) || !unit.IsAlive()) {
                grantBossProgress(
                    runtime,
                    BOSS_PASSIVE_XP_PER_SEC * BOSS_AI_TICK_SECONDS * BOSS_DEAD_PASSIVE_RATIO,
                    BOSS_PASSIVE_GOLD_PER_SEC * BOSS_AI_TICK_SECONDS * BOSS_DEAD_PASSIVE_RATIO,
                    true
                );
                if (runtime.respawnAtTime !== undefined && now >= runtime.respawnAtTime) {
                    this.spawnBossUnit(runtime);
                }
                continue;
            }

            grantBossProgress(
                runtime,
                BOSS_PASSIVE_XP_PER_SEC * BOSS_AI_TICK_SECONDS,
                BOSS_PASSIVE_GOLD_PER_SEC * BOSS_AI_TICK_SECONDS
            );
            tickBossLiveCatchup(runtime, unit, now);

            if (!runtime.inCourage && now - runtime.spawnTime >= EVO_CONSTANTS.BOSS_COURAGE_TIME_SECONDS) {
                this.triggerCourage(runtime);
            }

            updateBossMinimapVision(runtime, unit.GetAbsOrigin(), now);
            tickBossRoamingAI(
                runtime,
                unit,
                now,
                this.fountainPositions,
                this.bossSpawnPoints,
                this.patrolWaypoints
            );
        }

        return BOSS_AI_TICK_SECONDS;
    }

    private triggerCourage(runtime: ActiveBossRuntime): void {
        if (runtime.inCourage) return;
        runtime.inCourage = true;
        runtime.retreating = false;

        const unit = runtime.unit;
        if (unit && !unit.IsNull() && IsValidEntity(unit) && unit.IsAlive()) {
            unit.AddNewModifier(unit, undefined, "modifier_evo_boss_courage", {});
        }

        this.emitBossAnnouncement(runtime, "courage");
        if (IsInToolsMode()) {
            GameRules.SendCustomMessage(`[Evo] ${runtime.definition.id} entered COURAGE mode!`, 0, 0);
        }
    }

    private onEntityHurt(event: GameEventProvidedProperties & EntityHurtEvent): void {
        const victimIndex = event.entindex_killed;
        const attackerIndex = event.entindex_attacker;
        if (victimIndex === undefined || attackerIndex === undefined) return;

        const now = GameRules.GetDOTATime(false, false);
        const bossId = this.entIndexToBossId.get(victimIndex);
        const attacker = EntIndexToHScript(attackerIndex);
        if (bossId !== undefined) {
            const runtime = this.bosses.get(bossId);
            if (runtime && attacker && !attacker.IsNull() && IsValidEntity(attacker) && attacker.IsBaseNPC()) {
                recordBossIncomingThreat(runtime, attacker, event.damage ?? 1, now);
            }
            return;
        }

        const victim = EntIndexToHScript(victimIndex);
        if (
            victim && !victim.IsNull() && IsValidEntity(victim) && victim.IsBaseNPC() && victim.IsRealHero() &&
            attacker && !attacker.IsNull() && IsValidEntity(attacker) && attacker.IsBaseNPC() && attacker.IsRealHero() &&
            victim.GetTeamNumber() !== attacker.GetTeamNumber()
        ) {
            const fightPos = victim.GetAbsOrigin();
            for (const runtime of this.bosses.values()) recordBossMapHotspot(runtime, fightPos, now);
        }
    }

    private onEntityKilled(event: GameEventProvidedProperties & EntityKilledEvent): void {
        const killedIndex = event.entindex_killed;
        const killerIndex = event.entindex_attacker;
        const now = GameRules.GetDOTATime(false, false);

        if (killerIndex !== undefined) {
            let killerBossId = this.entIndexToBossId.get(killerIndex);
            if (killerBossId === undefined) {
                const attackerEnt = EntIndexToHScript(killerIndex);
                if (
                    attackerEnt &&
                    !attackerEnt.IsNull() &&
                    IsValidEntity(attackerEnt) &&
                    attackerEnt.IsBaseNPC() &&
                    attackerEnt.GetTeamNumber() === BOSS_TEAM
                ) {
                    const attackerName = attackerEnt.GetUnitName();
                    for (const runtime of this.bosses.values()) {
                        if (runtime.definition.unitName === attackerName) {
                            killerBossId = runtime.definition.id;
                            break;
                        }
                    }
                }
            }
            if (killerBossId !== undefined) this.handleBossScoredKill(killerBossId, killedIndex);
        }

        const deadBossId = this.entIndexToBossId.get(killedIndex);
        if (deadBossId === undefined) {
            const killedEnt = EntIndexToHScript(killedIndex);
            if (killedEnt && !killedEnt.IsNull() && IsValidEntity(killedEnt) && killedEnt.IsBaseNPC() && killedEnt.IsRealHero()) {
                const deathPos = killedEnt.GetAbsOrigin();
                for (const runtime of this.bosses.values()) recordBossMapHotspot(runtime, deathPos, now, 2);
            }
            return;
        }
        this.entIndexToBossId.delete(killedIndex);

        const runtime = this.bosses.get(deadBossId);
        if (!runtime) return;

        const deadUnit = EntIndexToHScript(killedIndex);
        const dropOrigin =
            deadUnit && !deadUnit.IsNull() && IsValidEntity(deadUnit) ? deadUnit.GetAbsOrigin() : Vector(0, 0, 128);

        let killerTeam: DotaTeam | undefined;
        let killerPlayerId: PlayerID | undefined;
        if (killerIndex !== undefined) {
            const attacker = EntIndexToHScript(killerIndex);
            if (attacker && !attacker.IsNull() && IsValidEntity(attacker) && attacker.IsBaseNPC()) {
                killerTeam = attacker.GetTeamNumber();
                const ownerId = attacker.GetPlayerOwnerID();
                if (PlayerResource.IsValidPlayerID(ownerId)) killerPlayerId = ownerId;
            }
        }

        dropBossCore(runtime.definition, dropOrigin, killerPlayerId);

        if (killerPlayerId !== undefined && PlayerResource.IsValidPlayerID(killerPlayerId)) {
            const killerHero = PlayerResource.GetSelectedHeroEntity(killerPlayerId);
            if (killerHero && !killerHero.IsNull() && IsValidEntity(killerHero)) {
                killerHero.ModifyGold(380 + runtime.level * 15, true, ModifyGoldReason.HERO_KILL);
                killerHero.AddExperience(450 + runtime.level * 35, ModifyXpReason.HERO_KILL, false, true, 0);
            }
        }

        if (!deadUnit || deadUnit.IsNull() || !IsValidEntity(deadUnit) || !deadUnit.IsBaseNPC() || !deadUnit.IsHero()) {
            runtime.unit = undefined;
        }
        runtime.entIndex = undefined;
        runtime.inCourage = false;
        resetBossCombatState(runtime);
        runtime.respawnAtTime = now + EVO_CONSTANTS.BOSS_RESPAWN_SECONDS;

        this.emitBossAnnouncement(runtime, "killed", killerTeam, killerPlayerId);
        if (IsInToolsMode()) {
            GameRules.SendCustomMessage(
                `[Evo] Boss ${runtime.definition.id} slain! Aghanim's Shard & Boss Reward Chest dropped!`,
                0,
                0
            );
        }
    }

    private handleBossScoredKill(killerBossId: string, killedIndex: EntityIndex): void {
        const killerBoss = this.bosses.get(killerBossId);
        const victim = EntIndexToHScript(killedIndex);
        if (!killerBoss || !victim || victim.IsNull() || !IsValidEntity(victim) || !victim.IsBaseNPC()) return;

        if (victim.IsRealHero()) {
            grantBossProgress(killerBoss, BOSS_HERO_KILL_XP, BOSS_HERO_KILL_GOLD);
        } else {
            const creepXp = Math.max(15, Math.floor(victim.GetDeathXP() * BOSS_CREEP_XP_MULTIPLIER));
            const creepGold = Math.max(15, victim.GetGoldBounty());
            grantBossProgress(killerBoss, creepXp, creepGold);
        }
    }

    private onDevBossCommand(args: string[]): void {
        const sub = (args[0] ?? "").toLowerCase();
        if (sub === "courage") {
            for (const runtime of this.bosses.values()) this.triggerCourage(runtime);
            return;
        }
        if (sub === "lvl") {
            const targetLvl = Math.min(EVO_CONSTANTS.BOSS_MAX_LEVEL, Math.max(1, tonumber(args[1]) ?? 50));
            const targetXp = getBossRequiredXp(targetLvl);
            for (const runtime of this.bosses.values()) {
                grantBossProgress(runtime, Math.max(0, targetXp - runtime.xp), 5000);
            }
            return;
        }
        this.spawnMatchBosses();
    }
}
