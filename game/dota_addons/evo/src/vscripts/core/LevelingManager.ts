import { EventBus } from "./EventBus";
import { EVO_CONSTANTS, EVO_XP_PER_LEVEL_TABLE } from "../data/game_constants";
import { EvoItemStateStore, isMidasXpBypassActive } from "../items/item_helpers";

interface PlayerLevelState {
    highestLevelReached: number;
    lastObservedLevel: number;
    highestRewardedLevel: number;
    fortificationCharges: number;
}

export class LevelingManager {
    private readonly playerStates: Map<PlayerID, PlayerLevelState> = new Map();
    private readonly morphInProgress: Set<PlayerID> = new Set();
    private readonly vanillaMidasState: Map<EntityIndex, { charges: number; cdEnd: number }> = new Map();

    constructor(private readonly eventBus: EventBus) {}

    public init(): void {
        const gameMode = GameRules.GetGameModeEntity();
        gameMode.SetUseCustomHeroLevels(true);
        gameMode.SetCustomHeroMaxLevel(EVO_CONSTANTS.MAX_HERO_LEVEL);
        gameMode.SetCustomXPRequiredToReachNextLevel(EVO_XP_PER_LEVEL_TABLE);

        gameMode.SetModifyExperienceFilter((event) => this.onModifyExperience(event), this);

        ListenToGameEvent("dota_player_gained_level", (event) => this.onPlayerGainedLevel(event), undefined);
        ListenToGameEvent("dota_player_learned_ability", (event) => this.onAbilityLearned(event), undefined);
    }

    public getHighestLevelReached(playerId: PlayerID): number {
        return this.getOrCreateState(playerId).highestLevelReached;
    }

    public recordLevelReached(playerId: PlayerID, level: number): void {
        const state = this.getOrCreateState(playerId);
        state.highestLevelReached = Math.max(state.highestLevelReached, level);
    }

    public beginHeroMorph(playerId: PlayerID, currentLevel: number): void {
        this.recordLevelReached(playerId, currentLevel);
        this.morphInProgress.add(playerId);
    }

    public endHeroMorph(playerId: PlayerID, newLevel: number): void {
        const state = this.getOrCreateState(playerId);
        state.lastObservedLevel = Math.max(1, newLevel);
        this.morphInProgress.delete(playerId);
    }

    private onAbilityLearned(event: GameEventProvidedProperties & DotaPlayerLearnedAbilityEvent): void {
        const playerId = event.PlayerID as PlayerID | undefined;
        if (playerId === undefined || !PlayerResource.IsValidPlayerID(playerId)) return;
        const hero = PlayerResource.GetSelectedHeroEntity(playerId);
        if (!hero || hero.IsNull() || !IsValidEntity(hero)) return;
        if (event.abilityname !== "lion_impale") return;
        const tierMod = hero.FindModifierByName("modifier_evo_hero_tier");
        const tier = tierMod ? tierMod.GetStackCount() : 1;
        const maxAllowed = tier <= 1 ? 3 : tier === 2 ? 4 : 5;
        const ab = hero.FindAbilityByName("lion_impale");
        if (ab && !ab.IsNull() && ab.GetLevel() > maxAllowed) {
            ab.SetLevel(maxAllowed);
            hero.SetAbilityPoints(hero.GetAbilityPoints() + 1);
        }
    }

    private hasActiveInventoryItem(hero: CDOTA_BaseNPC_Hero, itemName: string): boolean {
        for (let slot = 0; slot <= 5; slot++) {
            const item = hero.GetItemInSlot(slot);
            if (item && !item.IsNull() && IsValidEntity(item) && item.GetAbilityName() === itemName) {
                return true;
            }
        }
        return false;
    }

    private checkVanillaMidasJustUsed(hero: CDOTA_BaseNPC_Hero, playerId: PlayerID): boolean {
        const now = GameRules.GetDOTATime(false, true);
        let used = false;
        for (let slot = 0; slot <= 5; slot++) {
            const item = hero.GetItemInSlot(slot);
            if (!item || item.IsNull() || !IsValidEntity(item)) continue;
            if (item.GetAbilityName() !== "item_hand_of_midas") continue;
            const idx = item.entindex();
            const charges = item.GetCurrentCharges();
            const rem = item.GetCooldownTimeRemaining();
            const cdEnd = rem > 0 ? now + rem : 0;
            const prev = this.vanillaMidasState.get(idx);
            if (
                prev &&
                (charges < prev.charges ||
                    (rem > 0 && cdEnd > prev.cdEnd + 1.0 && prev.cdEnd <= now + 0.05))
            ) {
                used = true;
            }
            this.vanillaMidasState.set(idx, { charges, cdEnd });
            EvoItemStateStore.setSavedMidasCharges(playerId, charges);
        }
        return used;
    }

    private onModifyExperience(event: ModifyExperienceFilterEvent): boolean {
        if (this.morphInProgress.has(event.player_id_const)) {
            return true;
        }
        if (event.experience > 0) {
            if (IsInToolsMode()) {
                event.experience = Math.floor(event.experience * EVO_CONSTANTS.DEV_XP_MULTIPLIER);
            }
            if (PlayerResource.IsValidPlayerID(event.player_id_const)) {
                const hero = PlayerResource.GetSelectedHeroEntity(event.player_id_const);
                if (hero && !hero.IsNull() && IsValidEntity(hero)) {
                    const midasJustUsed = this.checkVanillaMidasJustUsed(hero, event.player_id_const);
                    if (!isMidasXpBypassActive(event.player_id_const) && !midasJustUsed) {
                        if (this.hasActiveInventoryItem(hero, "item_evo_codex_of_evolution")) {
                            event.experience = Math.floor(event.experience * 1.30);
                        } else if (this.hasActiveInventoryItem(hero, "item_evo_almas_grimoire")) {
                            event.experience = Math.floor(event.experience * 1.25);
                        }
                    }
                }
            }
        }
        return true;
    }

    public getFortificationCharges(playerId: PlayerID): number {
        return this.getOrCreateState(playerId).fortificationCharges;
    }

    public grantFortificationCharge(playerId: PlayerID, amount: number = 1, sourceLevel: number = 0): void {
        if (amount <= 0) return;
        const state = this.getOrCreateState(playerId);
        state.fortificationCharges += amount;

        this.syncPlayerCharges(playerId, state.fortificationCharges);
        this.eventBus.emit("fortification_charge_granted", {
            playerId,
            level: sourceLevel,
            totalCharges: state.fortificationCharges,
        });
    }

    public consumeFortificationCharge(playerId: PlayerID): boolean {
        const state = this.getOrCreateState(playerId);
        if (state.fortificationCharges <= 0) {
            return false;
        }
        state.fortificationCharges -= 1;
        this.syncPlayerCharges(playerId, state.fortificationCharges);
        return true;
    }

    private onPlayerGainedLevel(event: GameEventProvidedProperties & DotaPlayerGainedLevelEvent): void {
        const playerId = event.player_id as PlayerID | undefined;
        if (playerId === undefined || !PlayerResource.IsValidPlayerID(playerId)) return;
        if (this.morphInProgress.has(playerId)) return;

        const hero = PlayerResource.GetSelectedHeroEntity(playerId);
        if (!hero || hero.IsNull() || !IsValidEntity(hero)) return;

        const newLevel = hero.GetLevel();
        const state = this.getOrCreateState(playerId);
        if (newLevel <= state.lastObservedLevel) return;

        const gainedLevels = newLevel - state.lastObservedLevel;
        const newUniqueLevels = Math.max(0, newLevel - state.highestLevelReached);
        const dupedLevels = gainedLevels - newUniqueLevels;
        if (dupedLevels > 0) {
            hero.SetAbilityPoints(Math.max(0, hero.GetAbilityPoints() - dupedLevels));
        }
        if (newLevel > state.highestLevelReached) {
            state.highestLevelReached = newLevel;
        }
        state.lastObservedLevel = newLevel;

        this.eventBus.emit("hero_leveled_up", {
            playerId,
            hero,
            newLevel,
            newUniqueLevels,
        });

        for (const milestone of EVO_CONSTANTS.FORTIFICATION_LEVELS) {
            if (newLevel >= milestone && state.highestRewardedLevel < milestone) {
                state.highestRewardedLevel = milestone;
                this.grantFortificationCharge(playerId, 1, milestone);
            }
        }
    }

    private getOrCreateState(playerId: PlayerID): PlayerLevelState {
        let state = this.playerStates.get(playerId);
        if (!state) {
            state = {
                highestLevelReached: 1,
                lastObservedLevel: 1,
                highestRewardedLevel: 1,
                fortificationCharges: 0,
            };
            this.playerStates.set(playerId, state);
        }
        return state;
    }

    private syncPlayerCharges(playerId: PlayerID, charges: number): void {
        const key = tostring(playerId);
        const existing = (CustomNetTables.GetTableValue("player_evo" as never, key) ?? {}) as Record<string, unknown>;
        existing.fortification_charges = charges;
        CustomNetTables.SetTableValue("player_evo" as never, key, existing as never);
    }
}
