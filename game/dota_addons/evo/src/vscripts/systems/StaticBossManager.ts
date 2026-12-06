import { EVO_CONSTANTS, EVO_PLAYABLE_TEAMS } from "../data/game_constants";
import {
    EVO_STATIC_BOSSES_CATALOG,
    StaticBossSpawnSpec,
    getStaticBossByUnitName,
} from "../data/static_bosses_catalog";

interface ActiveStaticBossState {
    readonly spec: StaticBossSpawnSpec;
    readonly spawnOrigin: Vector;
    unit?: CDOTA_BaseNPC;
    retreating: boolean;
    lastCombatTime: number;
    respawnAt?: number;
}

export class StaticBossManager {
    private readonly states: Map<string, ActiveStaticBossState> = new Map();
    private initialized: boolean = false;
    private spawnedInitial: boolean = false;

    public init(): void {
        if (this.initialized) return;
        this.initialized = true;

        for (const spec of EVO_STATIC_BOSSES_CATALOG) {
            this.states.set(spec.id, {
                spec,
                spawnOrigin: Vector(spec.origin[0], spec.origin[1], spec.origin[2]),
                retreating: false,
                lastCombatTime: 0,
            });
        }

        ListenToGameEvent("game_rules_state_change", () => this.onGameStateChanged(), undefined);
        ListenToGameEvent("entity_killed", (event) => this.onEntityKilled(event), undefined);
        ListenToGameEvent("entity_hurt", (event) => this.onEntityHurt(event), undefined);

        if (GameRules.State_Get() >= GameState.PRE_GAME) {
            this.spawnAllInitial();
        }
    }

    private onGameStateChanged(): void {
        if (GameRules.State_Get() >= GameState.PRE_GAME) {
            this.spawnAllInitial();
        }
    }

    private spawnAllInitial(): void {
        if (this.spawnedInitial) return;
        this.spawnedInitial = true;

        const gameMode = GameRules.GetGameModeEntity();
        let delay = 0.25;
        for (const state of this.states.values()) {
            const targetState = state;
            gameMode.SetContextThink(
                `evo_static_boss_spawn_${targetState.spec.id}`,
                () => {
                    this.spawnBoss(targetState);
                    return undefined;
                },
                delay
            );
            delay += 0.15;
        }

        gameMode.SetContextThink(
            "evo_static_boss_think",
            () => {
                this.onThink();
                return EVO_CONSTANTS.STATIC_BOSS_THINK_INTERVAL;
            },
            1.0
        );
    }

    private spawnBoss(state: ActiveStaticBossState): void {
        if (state.unit && !state.unit.IsNull() && IsValidEntity(state.unit) && state.unit.IsAlive()) {
            return;
        }
        state.respawnAt = undefined;
        state.retreating = false;

        CreateUnitByNameAsync(
            state.spec.unitName,
            state.spawnOrigin,
            true,
            undefined,
            undefined,
            DotaTeam.NEUTRALS,
            (unit) => {
                if (!unit || unit.IsNull() || !IsValidEntity(unit)) return;
                unit.SetAbsOrigin(GetGroundPosition(state.spawnOrigin, unit));
                unit.SetAngles(0, state.spec.yaw, 0);
                this.levelAllAbilities(unit);
                state.unit = unit;
                state.lastCombatTime = 0;
            }
        );
    }

    private levelAllAbilities(unit: CDOTA_BaseNPC): void {
        const count = unit.GetAbilityCount();
        for (let i = 0; i < count; i++) {
            const ability = unit.GetAbilityByIndex(i);
            if (!ability || ability.IsNull()) continue;
            const maxLevel = ability.GetMaxLevel();
            if (maxLevel > 0) {
                ability.SetLevel(maxLevel);
            }
        }
    }

    private onEntityHurt(event: EntityHurtEvent): void {
        if (!event.entindex_killed) return;
        const victim = EntIndexToHScript(event.entindex_killed) as CDOTA_BaseNPC | undefined;
        if (!victim || victim.IsNull() || !IsValidEntity(victim)) return;

        const spec = getStaticBossByUnitName(victim.GetUnitName());
        if (!spec) return;
        const state = this.states.get(spec.id);
        if (!state || state.unit !== victim) return;

        state.lastCombatTime = GameRules.GetDOTATime(false, false);
        if (spec.isImmobile || state.retreating) return;

        if (event.entindex_attacker !== undefined && event.entindex_attacker > 0) {
            const attacker = EntIndexToHScript(event.entindex_attacker) as CDOTA_BaseNPC | undefined;
            if (
                attacker &&
                !attacker.IsNull() &&
                IsValidEntity(attacker) &&
                attacker.IsAlive() &&
                attacker.GetTeamNumber() !== victim.GetTeamNumber() &&
                !victim.GetAggroTarget()
            ) {
                const dist = ((attacker.GetAbsOrigin() - state.spawnOrigin) as Vector).Length2D();
                const leash = spec.leashDistance ?? EVO_CONSTANTS.STATIC_BOSS_LEASH_DISTANCE;
                if (dist <= leash) {
                    ExecuteOrderFromTable({
                        UnitIndex: victim.entindex(),
                        OrderType: UnitOrder.ATTACK_TARGET,
                        TargetIndex: attacker.entindex(),
                    });
                }
            }
        }
    }

    private onEntityKilled(event: EntityKilledEvent): void {
        if (!event.entindex_killed) return;
        const victim = EntIndexToHScript(event.entindex_killed) as CDOTA_BaseNPC | undefined;
        if (!victim || victim.IsNull() || !IsValidEntity(victim)) return;
        if (victim.IsReincarnating()) return;

        const spec = getStaticBossByUnitName(victim.GetUnitName());
        if (!spec) return;
        const state = this.states.get(spec.id);
        if (!state) return;

        state.unit = undefined;
        state.retreating = false;
        const now = GameRules.GetDOTATime(false, false);
        state.respawnAt = now + EVO_CONSTANTS.STATIC_BOSS_RESPAWN_SECONDS;
    }

    private onThink(): void {
        if (GameRules.IsGamePaused()) return;
        const now = GameRules.GetDOTATime(false, false);

        for (const state of this.states.values()) {
            const unit = state.unit;
            if (!unit || unit.IsNull() || !IsValidEntity(unit) || !unit.IsAlive()) {
                if (state.respawnAt !== undefined && now >= state.respawnAt) {
                    this.spawnBoss(state);
                }
                continue;
            }

            if (state.spec.isImmobile) {
                continue;
            }

            const pos = unit.GetAbsOrigin();
            for (const team of EVO_PLAYABLE_TEAMS) {
                AddFOWViewer(team, pos, EVO_CONSTANTS.STATIC_BOSS_FOW_REVEAL_RADIUS, 1.0, false);
            }
            const distFromHome = ((pos - state.spawnOrigin) as Vector).Length2D();
            const leash = state.spec.leashDistance ?? EVO_CONSTANTS.STATIC_BOSS_LEASH_DISTANCE;
            const homeThreshold = EVO_CONSTANTS.STATIC_BOSS_HOME_THRESHOLD;

            if (state.retreating) {
                if (distFromHome <= homeThreshold) {
                    state.retreating = false;
                    unit.SetAngles(0, state.spec.yaw, 0);
                } else {
                    ExecuteOrderFromTable({
                        UnitIndex: unit.entindex(),
                        OrderType: UnitOrder.MOVE_TO_POSITION,
                        Position: state.spawnOrigin,
                    });
                }
                continue;
            }

            if (distFromHome > leash) {
                state.retreating = true;
                ExecuteOrderFromTable({
                    UnitIndex: unit.entindex(),
                    OrderType: UnitOrder.MOVE_TO_POSITION,
                    Position: state.spawnOrigin,
                });
                continue;
            }

            const aggroRadius = state.spec.aggroRadius ?? EVO_CONSTANTS.STATIC_BOSS_AGGRO_RADIUS;
            const target = this.findCombatTarget(unit, state.spawnOrigin, aggroRadius, leash);

            if (!target) {
                if (distFromHome > homeThreshold) {
                    ExecuteOrderFromTable({
                        UnitIndex: unit.entindex(),
                        OrderType: UnitOrder.MOVE_TO_POSITION,
                        Position: state.spawnOrigin,
                    });
                } else if (now - state.lastCombatTime >= EVO_CONSTANTS.STATIC_BOSS_OUT_OF_COMBAT_REGEN_DELAY) {
                    const maxHp = unit.GetMaxHealth();
                    if (unit.GetHealth() < maxHp) {
                        const heal =
                            maxHp *
                            (EVO_CONSTANTS.STATIC_BOSS_OUT_OF_COMBAT_REGEN_PCT / 100) *
                            EVO_CONSTANTS.STATIC_BOSS_THINK_INTERVAL;
                        unit.Heal(heal, undefined);
                    }
                }
                continue;
            }

            state.lastCombatTime = now;

            if (!unit.IsChanneling() && !unit.IsStunned() && !unit.IsSilenced()) {
                if (this.tryCastAbility(unit, target, state.spec.activeAbilities)) {
                    continue;
                }
            }

            if (!unit.IsChanneling() && unit.GetAggroTarget() !== target) {
                ExecuteOrderFromTable({
                    UnitIndex: unit.entindex(),
                    OrderType: UnitOrder.ATTACK_TARGET,
                    TargetIndex: target.entindex(),
                });
            }
        }
    }

    private findCombatTarget(
        unit: CDOTA_BaseNPC,
        spawnOrigin: Vector,
        aggroRadius: number,
        leashDistance: number
    ): CDOTA_BaseNPC | undefined {
        const enemies = FindUnitsInRadius(
            unit.GetTeamNumber(),
            unit.GetAbsOrigin(),
            undefined,
            aggroRadius,
            UnitTargetTeam.ENEMY,
            UnitTargetType.HERO + UnitTargetType.BASIC,
            UnitTargetFlags.NO_INVIS + UnitTargetFlags.FOW_VISIBLE,
            FindOrder.CLOSEST,
            false
        );

        let fallback: CDOTA_BaseNPC | undefined;
        for (const enemy of enemies) {
            if (!enemy || enemy.IsNull() || !IsValidEntity(enemy) || !enemy.IsAlive()) continue;
            if (enemy.IsInvulnerable() || enemy.IsCourier()) continue;
            const distFromHome = ((enemy.GetAbsOrigin() - spawnOrigin) as Vector).Length2D();
            if (distFromHome > leashDistance) continue;
            if (enemy.IsRealHero()) {
                return enemy;
            }
            if (!fallback) {
                fallback = enemy;
            }
        }
        return fallback;
    }

    private tryCastAbility(
        unit: CDOTA_BaseNPC,
        target: CDOTA_BaseNPC,
        abilityNames: readonly string[]
    ): boolean {
        const dist = ((target.GetAbsOrigin() - unit.GetAbsOrigin()) as Vector).Length2D();
        for (const name of abilityNames) {
            const ability = unit.FindAbilityByName(name);
            if (!ability || ability.IsNull()) continue;
            if (ability.GetLevel() <= 0 || !ability.IsFullyCastable() || ability.IsInAbilityPhase()) continue;

            const behavior = ability.GetBehaviorInt();
            if (bit.band(behavior, AbilityBehavior.PASSIVE) !== 0) continue;

            const castRange = ability.GetEffectiveCastRange(unit.GetAbsOrigin(), target);
            const effectiveRange = castRange > 0 ? castRange : 500;

            if (bit.band(behavior, AbilityBehavior.NO_TARGET) !== 0) {
                if (dist <= math.max(effectiveRange, 450)) {
                    ExecuteOrderFromTable({
                        UnitIndex: unit.entindex(),
                        OrderType: UnitOrder.CAST_NO_TARGET,
                        AbilityIndex: ability.entindex(),
                    });
                    return true;
                }
            } else if (bit.band(behavior, AbilityBehavior.UNIT_TARGET) !== 0) {
                if (dist <= effectiveRange) {
                    ExecuteOrderFromTable({
                        UnitIndex: unit.entindex(),
                        OrderType: UnitOrder.CAST_TARGET,
                        TargetIndex: target.entindex(),
                        AbilityIndex: ability.entindex(),
                    });
                    return true;
                }
            } else if (bit.band(behavior, AbilityBehavior.POINT) !== 0) {
                if (dist <= effectiveRange) {
                    ExecuteOrderFromTable({
                        UnitIndex: unit.entindex(),
                        OrderType: UnitOrder.CAST_POSITION,
                        Position: target.GetAbsOrigin(),
                        AbilityIndex: ability.entindex(),
                    });
                    return true;
                }
            }
        }
        return false;
    }
}
