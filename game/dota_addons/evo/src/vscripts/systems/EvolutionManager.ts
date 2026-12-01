import { EventBus } from "../core/EventBus";
import { LazyPrecacheManager } from "../core/LazyPrecacheManager";
import { LevelingManager } from "../core/LevelingManager";
import {
    EVO_DEFAULT_START_BODY_ID,
    getBodiesForTier,
    getBodyDefinition,
} from "../data/bodies_catalog";
import { getInitialStartBody } from "../data/start_body_override";
import { BodyDefinition } from "../data/data_schemas";
import {
    EVO_CONSTANTS,
    EVO_TIERS,
    EVO_XP_PER_LEVEL_TABLE,
    getNextTierConfig,
} from "../data/game_constants";
import { HeroAppearance } from "../lib/HeroAppearance";
import { applyHeroResourceRatios } from "../lib/hero_state_transfer";
import { SpellShopManager } from "./SpellShopManager";
import { TalentTreeManager } from "./TalentTreeManager";
import {
    applyBodyToHero,
    captureKitAbilityLevels,
    collectPurchasedAbilities,
    countSpentAbilityLevels,
    stripDefaultHeroAbilities,
} from "./evolution/evolution_hero_kit";
import {
    handleRerollMutationDraft,
    handleSelectMutationDraft,
    openDevMutationDraft,
} from "./evolution/evolution_mutations";
import {
    PlayerEvolutionState,
    SelectAbilityDraftPayload,
    SelectBodyDraftPayload,
    SelectMutationPayload,
    findFloorEvoThreshold,
    pickRandomSubset,
    reapplyMutationsToHero,
    rollMutationChoices,
    syncPlayerEvoNetTable,
} from "./evolution/evolution_types";

export class EvolutionManager {
    private readonly playerStates: Map<PlayerID, PlayerEvolutionState> = new Map();

    constructor(
        private readonly eventBus: EventBus,
        private readonly spellShopManager: SpellShopManager,
        private readonly lazyPrecacheManager: LazyPrecacheManager,
        private readonly levelingManager: LevelingManager,
        private readonly talentTreeManager: TalentTreeManager
    ) {}

    public init(): void {
        ListenToGameEvent("npc_spawned", (event) => this.onNpcSpawned(event), undefined);
        ListenToGameEvent("entity_killed", (event) => this.onEntityKilled(event), undefined);

        CustomGameEventManager.RegisterListener("evo_select_body_draft", (_, event) => {
            this.onSelectBodyDraft(event as unknown as SelectBodyDraftPayload);
        });
        CustomGameEventManager.RegisterListener("evo_select_ability_draft", (_, event) => {
            this.onSelectAbilityDraft(event as unknown as SelectAbilityDraftPayload);
        });
        CustomGameEventManager.RegisterListener("evo_select_mutation", (_, event) => {
            this.onSelectMutation(event as unknown as SelectMutationPayload);
        });
        CustomGameEventManager.RegisterListener("evo_reroll_mutation", (_, event) => {
            this.onRerollMutation(event as unknown as { PlayerID: PlayerID });
        });

        this.eventBus.on("hero_leveled_up", ({ playerId, newLevel }) => {
            this.onHeroLeveledUp(playerId, newLevel);
        });
        this.eventBus.on("biomass_collected", ({ playerId, amount }) => {
            this.addBiomass(playerId, amount);
        });
        this.eventBus.on("dev_command", ({ playerId, command, args }) => {
            this.onDevCommand(playerId, command, args);
        });
    }

    public getPlayerBody(playerId: PlayerID): BodyDefinition | undefined {
        const state = this.playerStates.get(playerId);
        if (!state) return getInitialStartBody();
        return getBodyDefinition(state.bodyId);
    }

    public getPlayerTierIndex(playerId: PlayerID): number {
        return this.getOrCreateState(playerId).tierIndex;
    }

    public getPlayerMutations(playerId: PlayerID): string[] {
        const state = this.playerStates.get(playerId);
        if (!state) return [];
        const result: string[] = [];
        for (const mutationId of state.mutations) {
            if (mutationId !== undefined) {
                result.push(mutationId);
            }
        }
        return result;
    }

    public addBiomass(playerId: PlayerID, amount: number): void {
        if (!PlayerResource.IsValidPlayerID(playerId) || amount <= 0) return;
        const state = this.getOrCreateState(playerId);
        state.biomass += amount;
        this.addEvoPoints(playerId, amount);
    }

    public addEvoPoints(playerId: PlayerID, delta: number): void {
        if (!PlayerResource.IsValidPlayerID(playerId) || delta === 0) return;
        const state = this.getOrCreateState(playerId);
        const previousPoints = state.evoPoints;
        state.evoPoints = Math.max(0, state.evoPoints + delta);

        this.eventBus.emit("evo_points_changed", {
            playerId,
            previousPoints,
            newPoints: state.evoPoints,
            delta: state.evoPoints - previousPoints,
        });

        this.checkEvolutionProgress(playerId);
        syncPlayerEvoNetTable(playerId, state);
    }

    public morphHero(playerId: PlayerID, bodyId: string): boolean {
        if (!PlayerResource.IsValidPlayerID(playerId)) return false;
        const hero = PlayerResource.GetSelectedHeroEntity(playerId);
        if (!hero || hero.IsNull() || !IsValidEntity(hero)) return false;

        const body = getBodyDefinition(bodyId);
        if (!body) return false;

        const state = this.getOrCreateState(playerId);
        if (
            body.heroClass &&
            body.heroClass.length > 0 &&
            hero.GetUnitName() !== body.heroClass &&
            !this.lazyPrecacheManager.isHeroReady(playerId, body.heroClass)
        ) {
            state.pendingDraftType = "NONE";
            state.draftOptions = [];
            syncPlayerEvoNetTable(playerId, state);
            this.lazyPrecacheManager.ensureHeroReady(playerId, body.heroClass, () => {
                this.completeMorphHero(playerId, bodyId);
            });
            return true;
        }

        return this.completeMorphHero(playerId, bodyId);
    }

    private completeMorphHero(playerId: PlayerID, bodyId: string): boolean {
        if (!PlayerResource.IsValidPlayerID(playerId)) return false;
        let hero = PlayerResource.GetSelectedHeroEntity(playerId);
        if (!hero || hero.IsNull() || !IsValidEntity(hero)) return false;

        const body = getBodyDefinition(bodyId);
        if (!body) return false;

        const state = this.getOrCreateState(playerId);
        const previousBodyId = state.bodyId;

        const targetHeroClass =
            body.heroClass && body.heroClass.length > 0 ? body.heroClass : hero.GetUnitName();
        const isTierOrBodyChange = previousBodyId !== body.id || state.tierIndex !== body.tierIndex;
        const currentLevel = hero.GetLevel();
        const currentXp = hero.GetCurrentXP();
        const isStarterToT1 = state.tierIndex === 0 && body.tierIndex === 1;
        const targetLevel =
            !isTierOrBodyChange || isStarterToT1
                ? currentLevel
                : Math.max(1, currentLevel - EVO_CONSTANTS.EVOLUTION_LEVEL_ROLLBACK);
        const targetXp =
            !isTierOrBodyChange || isStarterToT1
                ? currentXp
                : (EVO_XP_PER_LEVEL_TABLE[targetLevel] ?? 0);
        const preservedKitLevels = isTierOrBodyChange
            ? captureKitAbilityLevels(hero, state)
            : undefined;
        const preMorphHpPct = Math.max(0.01, Math.min(1, hero.GetHealthPercent() / 100));
        const preMorphMpPct = Math.max(0, Math.min(1, hero.GetManaPercent() / 100));

        this.levelingManager.beginHeroMorph(playerId, currentLevel);
        try {
            if (hero.GetUnitName() !== targetHeroClass || isTierOrBodyChange) {
                const preservedAbilities = collectPurchasedAbilities(hero, state);
                const replaced = HeroAppearance.replaceHeroPreservingState(playerId, targetHeroClass, {
                    stripDefaultAbilities: body.keepDefaultHeroAbilities !== true,
                    preserveAbilities: preservedAbilities,
                    forceReplace: isTierOrBodyChange,
                    targetLevel,
                    targetXp,
                });
                if (!replaced) return false;
                hero = replaced;
                reapplyMutationsToHero(hero, state);
            }

            applyBodyToHero(hero, state, body, preservedKitLevels);

            if (body.appearance) {
                HeroAppearance.applyPreset(hero, body.appearance);
            }

            state.bodyId = body.id;
            state.tierIndex = body.tierIndex;
            if (body.tierIndex > state.highestTierUnlocked) {
                state.highestTierUnlocked = body.tierIndex;
            }
            state.pendingDraftType = "NONE";
            state.draftOptions = [];

            this.eventBus.emit("body_morphed", {
                playerId,
                previousBodyId,
                newBodyId: body.id,
                tierIndex: body.tierIndex,
            });

            if (isTierOrBodyChange) {
                const pointBudget = this.levelingManager.getHighestLevelReached(playerId);
                const spentAbilities = countSpentAbilityLevels(hero, body.innateAbility);
                const spentTalents = this.talentTreeManager.getLearnedTalentCount(playerId);
                hero.SetAbilityPoints(Math.max(0, pointBudget - spentAbilities - spentTalents));
            }
        } finally {
            const finalLevel =
                hero && !hero.IsNull() && IsValidEntity(hero) ? hero.GetLevel() : currentLevel;
            this.levelingManager.endHeroMorph(playerId, finalLevel);
        }

        this.talentTreeManager.syncPlayer(playerId);
        applyHeroResourceRatios(hero, preMorphHpPct, preMorphMpPct);

        this.checkEvolutionProgress(playerId);
        syncPlayerEvoNetTable(playerId, state);
        return true;
    }

    private onNpcSpawned(event: GameEventProvidedProperties & NpcSpawnedEvent): void {
        const unit = EntIndexToHScript(event.entindex);
        if (!unit || unit.IsNull() || !IsValidEntity(unit) || !unit.IsBaseNPC()) return;
        if (!unit.IsRealHero()) return;

        const playerId = unit.GetPlayerOwnerID();
        if (!PlayerResource.IsValidPlayerID(playerId)) return;

        if (!this.playerStates.has(playerId)) {
            this.lazyPrecacheManager.precacheForPlayer(playerId);
            const hero = unit as CDOTA_BaseNPC_Hero;
            stripDefaultHeroAbilities(hero);
            const state = this.getOrCreateState(playerId);
            const starter = getInitialStartBody();
            if (starter) {
                applyBodyToHero(hero, state, starter);
                if (starter.appearance) {
                    HeroAppearance.applyPreset(hero, starter.appearance);
                }
                this.eventBus.emit("body_morphed", {
                    playerId,
                    previousBodyId: "",
                    newBodyId: starter.id,
                    tierIndex: starter.tierIndex,
                });
            }
            syncPlayerEvoNetTable(playerId, state);
        }
    }

    private onEntityKilled(event: GameEventProvidedProperties & EntityKilledEvent): void {
        const victim = EntIndexToHScript(event.entindex_killed);
        if (!victim || victim.IsNull() || !IsValidEntity(victim) || !victim.IsBaseNPC()) return;
        if (!victim.IsRealHero()) return;

        const playerId = victim.GetPlayerOwnerID();
        if (!PlayerResource.IsValidPlayerID(playerId)) return;

        const state = this.getOrCreateState(playerId);
        const floorThreshold = findFloorEvoThreshold(state.evoPoints);
        if (floorThreshold < state.evoPoints) {
            const previousPoints = state.evoPoints;
            state.evoPoints = floorThreshold;
            this.eventBus.emit("evo_points_changed", {
                playerId,
                previousPoints,
                newPoints: state.evoPoints,
                delta: state.evoPoints - previousPoints,
            });
            syncPlayerEvoNetTable(playerId, state);
        }
    }

    private onHeroLeveledUp(playerId: PlayerID, newLevel: number): void {
        if (!PlayerResource.IsValidPlayerID(playerId)) return;
        const state = this.getOrCreateState(playerId);
        for (const tier of EVO_TIERS) {
            if (newLevel >= tier.requiredHeroLevel && tier.tierIndex > state.highestTierUnlocked) {
                state.highestTierUnlocked = tier.tierIndex;
            }
        }
        this.checkEvolutionProgress(playerId);
        syncPlayerEvoNetTable(playerId, state);
    }

    private checkEvolutionProgress(playerId: PlayerID): void {
        const state = this.getOrCreateState(playerId);
        if (state.pendingDraftType !== "NONE") return;

        const hero = PlayerResource.GetSelectedHeroEntity(playerId);
        const heroLevel = hero && !hero.IsNull() && IsValidEntity(hero) ? hero.GetLevel() : 1;

        const currentBody = getBodyDefinition(state.bodyId);

        for (const tier of EVO_TIERS) {
            if (tier.tierIndex <= state.tierIndex) continue;
            if (heroLevel >= tier.requiredHeroLevel) {
                let candidates: BodyDefinition[] = [];
                if (currentBody?.nextBodyIds && currentBody.nextBodyIds.length > 0) {
                    candidates = currentBody.nextBodyIds
                        .map((id) => getBodyDefinition(id))
                        .filter((b): b is BodyDefinition => b !== undefined && b.tierIndex === tier.tierIndex);
                } else if (state.tierIndex === 0) {
                    candidates = getBodiesForTier(tier.tierIndex);
                }
                if (candidates.length > 0) {
                    const selected =
                        state.tierIndex === 0 && tier.tierIndex === 1 && !IsInToolsMode()
                            ? pickRandomSubset(candidates, EVO_CONSTANTS.BODY_DRAFT_T1_CHOICES)
                            : candidates;
                    state.pendingDraftType = "BODY";
                    state.draftOptions = selected.map((b) => b.id);
                    return;
                }
            }
        }

        if (EVO_CONSTANTS.ENABLE_ABILITY_DRAFT) {
            for (let slotIndex = 0; slotIndex < EVO_CONSTANTS.ABILITY_DRAFT_LEVELS.length; slotIndex++) {
                const reqLevel = EVO_CONSTANTS.ABILITY_DRAFT_LEVELS[slotIndex];
                if (heroLevel >= reqLevel && !state.unlockedAbilitySlots[slotIndex]) {
                    state.unlockedAbilitySlots[slotIndex] = true;
                    const draftBody = getBodyDefinition(state.bodyId);
                    if (draftBody) {
                        const choices = this.spellShopManager.rollAbilityDraftChoices(
                            playerId,
                            draftBody,
                            EVO_CONSTANTS.ABILITY_DRAFT_CHOICES
                        );
                        if (choices.length > 0) {
                            state.pendingDraftType = "ABILITY";
                            state.draftOptions = choices;
                            return;
                        }
                    }
                }
            }
        }

        if (EVO_CONSTANTS.ENABLE_MUTATION_DRAFT) {
            for (let slotIndex = 0; slotIndex < EVO_CONSTANTS.MUTATION_DRAFT_TIERS.length; slotIndex++) {
                const reqTier = EVO_CONSTANTS.MUTATION_DRAFT_TIERS[slotIndex];
                if (state.tierIndex >= reqTier && !state.unlockedMutationSlots[slotIndex]) {
                    state.unlockedMutationSlots[slotIndex] = true;
                    const choices = rollMutationChoices(
                        state,
                        [],
                        EVO_CONSTANTS.MUTATION_DRAFT_CHOICES
                    );
                    if (choices.length > 0) {
                        state.pendingDraftType = "MUTATION";
                        state.pendingMutationSlot = slotIndex;
                        state.draftOptions = choices;
                        return;
                    }
                }
            }
        }
    }

    private onSelectAbilityDraft(event: SelectAbilityDraftPayload): void {
        const playerId = event.PlayerID;
        if (!PlayerResource.IsValidPlayerID(playerId)) return;

        const hero = PlayerResource.GetSelectedHeroEntity(playerId);
        if (!hero || hero.IsNull() || !IsValidEntity(hero) || !hero.IsAlive()) return;

        const state = this.getOrCreateState(playerId);
        if (state.pendingDraftType !== "ABILITY") return;

        const optionIndex = event.option_index;
        if (optionIndex === undefined || optionIndex < 0 || optionIndex >= state.draftOptions.length) {
            return;
        }

        const chosenAbility = state.draftOptions[optionIndex];
        if (!this.spellShopManager.grantDraftedAbility(playerId, chosenAbility)) {
            return;
        }

        state.pendingDraftType = "NONE";
        state.draftOptions = [];

        this.checkEvolutionProgress(playerId);
        syncPlayerEvoNetTable(playerId, state);
    }

    private onSelectBodyDraft(event: SelectBodyDraftPayload): void {
        const playerId = event.PlayerID;
        if (!PlayerResource.IsValidPlayerID(playerId)) return;

        const hero = PlayerResource.GetSelectedHeroEntity(playerId);
        if (!hero || hero.IsNull() || !IsValidEntity(hero) || !hero.IsAlive()) return;

        const state = this.getOrCreateState(playerId);
        if (state.pendingDraftType !== "BODY") return;

        const optionIndex = event.option_index;
        if (optionIndex === undefined || optionIndex < 0 || optionIndex >= state.draftOptions.length) {
            return;
        }

        const chosenBodyId = state.draftOptions[optionIndex];
        this.morphHero(playerId, chosenBodyId);
    }

    private onSelectMutation(event: SelectMutationPayload): void {
        handleSelectMutationDraft({
            event,
            eventBus: this.eventBus,
            getState: (pid) => this.getOrCreateState(pid),
            checkProgress: (pid) => this.checkEvolutionProgress(pid),
        });
    }

    private onRerollMutation(event: { PlayerID: PlayerID }): void {
        handleRerollMutationDraft({
            playerId: event.PlayerID,
            getState: (pid) => this.getOrCreateState(pid),
        });
    }

    private onDevCommand(playerId: PlayerID, command: string, args: string[]): void {
        if (command === "-evo_mut") {
            openDevMutationDraft(playerId, (pid) => this.getOrCreateState(pid));
            return;
        }
        if (command === "-evo_evo") {
            const amount = tonumber(args[0]) ?? 10;
            this.addEvoPoints(playerId, amount);
            return;
        }
        if (command === "-evo_morph") {
            const target = args[0];
            if (target !== undefined && target.length > 0) {
                this.morphHero(playerId, target);
                return;
            }
            const state = this.getOrCreateState(playerId);
            const nextTier = getNextTierConfig(state.tierIndex);
            if (!nextTier) return;
            const bodies = getBodiesForTier(nextTier.tierIndex);
            if (bodies.length > 0) {
                this.morphHero(playerId, bodies[0].id);
            }
        }
    }

    private getOrCreateState(playerId: PlayerID): PlayerEvolutionState {
        let state = this.playerStates.get(playerId);
        if (!state) {
            const startBody = getInitialStartBody();
            const startTier = startBody ? startBody.tierIndex : 0;
            state = {
                bodyId: startBody ? startBody.id : EVO_DEFAULT_START_BODY_ID,
                tierIndex: startTier,
                biomass: 0,
                evoPoints: 0,
                highestTierUnlocked: startTier,
                mutations: [undefined, undefined, undefined],
                unlockedAbilitySlots: [false, false, false],
                unlockedMutationSlots: [false, false, false],
                mutationRerollsRemaining: EVO_CONSTANTS.MUTATION_REROLLS_PER_MATCH,
                pendingDraftType: "NONE",
                pendingMutationSlot: -1,
                draftOptions: [],
                kitAbilityNames: [],
            };
            this.playerStates.set(playerId, state);
        }
        return state;
    }
}
