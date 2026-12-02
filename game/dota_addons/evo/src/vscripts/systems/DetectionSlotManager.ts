import { EventBus } from "../core/EventBus";
import { EVO_CONSTANTS } from "../data/game_constants";

type DetectionItemType = "NONE" | "item_dust" | "item_gem";

interface PlayerDetectionSlotState {
    itemType: DetectionItemType;
    charges: number;
    cooldownEndTime: number;
    cooldownDuration: number;
    ejectIgnoreType?: "item_dust" | "item_gem";
    ejectIgnoreUntil: number;
    ejectedItemIds: Set<EntityIndex>;
    gemPurchaserId?: PlayerID;
}

interface UseDetectionPayload {
    PlayerID: PlayerID;
    target_x?: number;
    target_y?: number;
    target_z?: number;
    has_target?: number | boolean;
}

interface EjectDetectionPayload {
    PlayerID: PlayerID;
}

export class DetectionSlotManager {
    private readonly playerStates: Map<PlayerID, PlayerDetectionSlotState> = new Map();

    constructor(private readonly eventBus: EventBus) {}

    public init(): void {
        ListenToGameEvent("dota_item_purchased", (event) => {
            if (event.itemname === "item_dust" || event.itemname === "item_gem") {
                this.scheduleAbsorb(event.PlayerID);
            }
        }, undefined);

        ListenToGameEvent("dota_item_picked_up", (event) => {
            if (event.itemname === "item_dust" || event.itemname === "item_gem") {
                const state = this.playerStates.get(event.PlayerID);
                if (state) {
                    state.ejectedItemIds.clear();
                }
                this.scheduleAbsorb(event.PlayerID);
            }
        }, undefined);

        ListenToGameEvent("entity_killed", (event) => this.onEntityKilled(event), undefined);
        ListenToGameEvent("npc_spawned", (event) => this.onNpcSpawned(event), undefined);

        this.eventBus.on("body_morphed", ({ playerId }) => {
            this.onBodyMorphed(playerId);
        });

        CustomGameEventManager.RegisterListener("evo_detection_slot_use", (_, event) => {
            this.onUse(event as unknown as UseDetectionPayload);
        });
        CustomGameEventManager.RegisterListener("evo_detection_slot_eject", (_, event) => {
            this.onEject(event as unknown as EjectDetectionPayload);
        });

        GameRules.GetGameModeEntity().SetContextThink(
            "EvoDetectionSlotSync",
            () => {
                for (let i = 0; i < DOTA_MAX_TEAM_PLAYERS; i++) {
                    const pid = i as PlayerID;
                    if (PlayerResource.IsValidPlayerID(pid)) {
                        this.absorbDetectionItems(pid);
                    }
                }
                return 0.35;
            },
            0.35
        );
    }

    private getOrCreateState(playerId: PlayerID): PlayerDetectionSlotState {
        let state = this.playerStates.get(playerId);
        if (!state) {
            state = {
                itemType: "NONE",
                charges: 0,
                cooldownEndTime: 0,
                cooldownDuration: 0,
                ejectIgnoreUntil: 0,
                ejectedItemIds: new Set(),
            };
            this.playerStates.set(playerId, state);
        }
        return state;
    }

    private nowTime(): number {
        return GameRules.GetDOTATime(false, true);
    }

    private scheduleAbsorb(playerId: PlayerID): void {
        if (!PlayerResource.IsValidPlayerID(playerId)) return;
        this.absorbDetectionItems(playerId);
        GameRules.GetGameModeEntity().SetContextThink(
            DoUniqueString(`EvoDetectAbsorb_${playerId}`),
            () => {
                this.absorbDetectionItems(playerId);
                return undefined;
            },
            0.03
        );
    }

    private absorbDetectionItems(playerId: PlayerID): void {
        if (!PlayerResource.IsValidPlayerID(playerId)) return;
        const hero = PlayerResource.GetSelectedHeroEntity(playerId);
        if (!hero || hero.IsNull() || !IsValidEntity(hero) || !hero.IsRealHero()) return;

        const state = this.getOrCreateState(playerId);
        const now = this.nowTime();
        const maxSlot = hero.IsInRangeOfShop(ShopType.HOME, true) ? 14 : 8;
        let changed = false;

        for (const entIdx of state.ejectedItemIds) {
            const ent = EntIndexToHScript(entIdx);
            if (!ent || ent.IsNull() || !IsValidEntity(ent)) {
                state.ejectedItemIds.delete(entIdx);
            }
        }

        for (let slot = 0; slot <= maxSlot; slot++) {
            const item = hero.GetItemInSlot(slot);
            if (!item || item.IsNull() || !IsValidEntity(item)) continue;
            const name = item.GetAbilityName();
            if (name !== "item_dust" && name !== "item_gem") continue;

            if (state.ejectedItemIds.has(item.entindex())) {
                continue;
            }

            if (now < state.ejectIgnoreUntil && name === state.ejectIgnoreType) {
                continue;
            }

            if (state.itemType === "NONE") {
                state.itemType = name;
                state.charges = name === "item_dust" ? Math.max(1, item.GetCurrentCharges()) : 1;
                const rem = item.GetCooldownTimeRemaining();
                if (rem > 0) {
                    state.cooldownEndTime = Math.max(state.cooldownEndTime, now + rem);
                    state.cooldownDuration = Math.max(state.cooldownDuration, rem);
                }
                if (name === "item_gem") {
                    const purchaser = item.GetPurchaser();
                    const purchaserPid =
                        purchaser && !purchaser.IsNull() && IsValidEntity(purchaser)
                            ? purchaser.GetPlayerOwnerID()
                            : playerId;
                    state.gemPurchaserId = PlayerResource.IsValidPlayerID(purchaserPid)
                        ? purchaserPid
                        : playerId;
                    this.ensureGemAura(hero, state);
                    const player = PlayerResource.GetPlayer(playerId);
                    if (player && !player.IsNull()) {
                        EmitSoundOnClient("Item.PickUpGemShop", player);
                    }
                }
                hero.TakeItem(item);
                UTIL_Remove(item);
                changed = true;
            } else if (state.itemType === "item_dust" && name === "item_dust") {
                state.charges += Math.max(1, item.GetCurrentCharges());
                hero.TakeItem(item);
                UTIL_Remove(item);
                changed = true;
            }
        }

        if (changed) {
            this.syncPlayer(playerId);
        }
    }

    private onUse(event: UseDetectionPayload): void {
        const playerId = event.PlayerID;
        if (!PlayerResource.IsValidPlayerID(playerId)) return;

        const hero = PlayerResource.GetSelectedHeroEntity(playerId);
        if (!hero || hero.IsNull() || !IsValidEntity(hero) || !hero.IsAlive()) return;
        if (hero.IsStunned() || hero.IsHexed() || hero.IsMuted() || hero.IsOutOfGame()) return;

        const state = this.getOrCreateState(playerId);
        if (state.itemType === "NONE" || state.charges <= 0) return;

        const now = this.nowTime();
        if (now < state.cooldownEndTime) {
            const player = PlayerResource.GetPlayer(playerId);
            if (player && !player.IsNull()) {
                EmitSoundOnClient("General.CastFail_AbilityInCooldown", player);
            }
            return;
        }

        if (state.itemType === "item_dust") {
            hero.EmitSound("DOTA_Item.DustOfAppearance.Activate");
            CreateModifierThinker(
                hero,
                undefined,
                "modifier_evo_detection_dust_cloud",
                {
                    duration: EVO_CONSTANTS.DETECTION_DUST_CLOUD_DURATION,
                    radius: EVO_CONSTANTS.DETECTION_DUST_RADIUS,
                },
                hero.GetAbsOrigin(),
                hero.GetTeamNumber(),
                false
            );
            state.charges -= 1;
            state.cooldownDuration = EVO_CONSTANTS.DETECTION_DUST_COOLDOWN;
            state.cooldownEndTime = now + EVO_CONSTANTS.DETECTION_DUST_COOLDOWN;
            if (state.charges <= 0) {
                state.itemType = "NONE";
                state.charges = 0;
            }
            this.syncPlayer(playerId);
            return;
        }

        const heroPos = hero.GetAbsOrigin();
        let targetPos = heroPos;
        const hasTarget = event.has_target === true || event.has_target === 1;
        if (
            hasTarget &&
            typeof event.target_x === "number" &&
            typeof event.target_y === "number" &&
            event.target_x === event.target_x &&
            event.target_y === event.target_y &&
            Math.abs(event.target_x) < 100000 &&
            Math.abs(event.target_y) < 100000
        ) {
            const z =
                typeof event.target_z === "number" && event.target_z === event.target_z
                    ? event.target_z
                    : heroPos.z;
            const rawTarget = Vector(event.target_x, event.target_y, z);
            const delta = rawTarget.__sub(heroPos);
            const flat = Vector(delta.x, delta.y, 0);
            const dist = flat.Length2D();
            const maxRange = EVO_CONSTANTS.DETECTION_GEM_ACTIVE_CAST_RANGE;
            if (dist > maxRange && dist > 0) {
                targetPos = heroPos.__add(flat.Normalized().__mul(maxRange));
            } else {
                targetPos = rawTarget;
            }
        }
        targetPos = GetGroundPosition(targetPos, hero);

        EmitSoundOnLocationWithCaster(targetPos, "Item.PickUpGemShop", hero);
        CreateModifierThinker(
            hero,
            undefined,
            "modifier_evo_detection_gem_reveal",
            {
                duration: EVO_CONSTANTS.DETECTION_GEM_ACTIVE_DURATION,
                radius: EVO_CONSTANTS.DETECTION_GEM_ACTIVE_RADIUS,
            },
            targetPos,
            hero.GetTeamNumber(),
            false
        );
        state.cooldownDuration = EVO_CONSTANTS.DETECTION_GEM_ACTIVE_COOLDOWN;
        state.cooldownEndTime = now + EVO_CONSTANTS.DETECTION_GEM_ACTIVE_COOLDOWN;
        this.syncPlayer(playerId);
    }

    private onEject(event: EjectDetectionPayload): void {
        const playerId = event.PlayerID;
        if (!PlayerResource.IsValidPlayerID(playerId)) return;

        const hero = PlayerResource.GetSelectedHeroEntity(playerId);
        if (!hero || hero.IsNull() || !IsValidEntity(hero) || !hero.IsAlive()) return;

        const state = this.getOrCreateState(playerId);
        if (state.itemType === "NONE") return;

        const ejectedType = state.itemType;
        const ejectedCharges = state.charges;
        const now = this.nowTime();

        state.ejectIgnoreType = ejectedType;
        state.ejectIgnoreUntil = now + 1.5;
        state.itemType = "NONE";
        state.charges = 0;

        if (ejectedType === "item_gem") {
            hero.RemoveModifierByName("modifier_evo_detection_gem_aura");
        }

        const ownerPlayer = PlayerResource.GetPlayer(playerId);
        const ownerHero =
            ejectedType === "item_gem" &&
            state.gemPurchaserId !== undefined &&
            PlayerResource.IsValidPlayerID(state.gemPurchaserId)
                ? (PlayerResource.GetSelectedHeroEntity(state.gemPurchaserId) ?? hero)
                : hero;

        const item = CreateItem(ejectedType, ownerPlayer, ownerHero);
        if (item && !item.IsNull() && IsValidEntity(item)) {
            state.ejectedItemIds.add(item.entindex());
            if (ejectedType === "item_dust") {
                item.SetCurrentCharges(Math.max(1, ejectedCharges));
            }
            if (now < state.cooldownEndTime) {
                item.StartCooldown(state.cooldownEndTime - now);
            }
            let hasFreeSlot = false;
            for (let slot = 0; slot <= 8; slot++) {
                if (!hero.GetItemInSlot(slot)) {
                    hasFreeSlot = true;
                    break;
                }
            }
            if (hasFreeSlot) {
                hero.AddItem(item);
            } else {
                CreateItemOnPositionSync(hero.GetAbsOrigin(), item);
            }
        }

        state.gemPurchaserId = undefined;
        this.syncPlayer(playerId);
    }

    private onEntityKilled(event: GameEventProvidedProperties & EntityKilledEvent): void {
        const victim = EntIndexToHScript(event.entindex_killed);
        if (!victim || victim.IsNull() || !IsValidEntity(victim) || !victim.IsBaseNPC()) return;
        if (!victim.IsRealHero()) return;
        if (victim.IsReincarnating()) return;

        const playerId = victim.GetPlayerOwnerID();
        if (!PlayerResource.IsValidPlayerID(playerId)) return;

        const state = this.playerStates.get(playerId);
        if (!state || state.itemType !== "item_gem") return;

        victim.RemoveModifierByName("modifier_evo_detection_gem_aura");

        const purchaserHero =
            state.gemPurchaserId !== undefined && PlayerResource.IsValidPlayerID(state.gemPurchaserId)
                ? PlayerResource.GetSelectedHeroEntity(state.gemPurchaserId)
                : undefined;
        const dropped = CreateItem("item_gem", undefined, purchaserHero);
        if (dropped && !dropped.IsNull() && IsValidEntity(dropped)) {
            CreateItemOnPositionSync(victim.GetAbsOrigin(), dropped);
        }
        EmitSoundOnLocationWithCaster(victim.GetAbsOrigin(), "Item.DropGemWorld", victim);

        state.itemType = "NONE";
        state.charges = 0;
        state.gemPurchaserId = undefined;
        this.syncPlayer(playerId);
    }

    private onNpcSpawned(event: GameEventProvidedProperties & NpcSpawnedEvent): void {
        const unit = EntIndexToHScript(event.entindex);
        if (!unit || unit.IsNull() || !IsValidEntity(unit) || !unit.IsBaseNPC()) return;
        if (!unit.IsRealHero()) return;

        const playerId = unit.GetPlayerOwnerID();
        if (!PlayerResource.IsValidPlayerID(playerId)) return;

        const state = this.getOrCreateState(playerId);
        this.ensureGemAura(unit as CDOTA_BaseNPC_Hero, state);
        this.syncPlayer(playerId);
        this.scheduleAbsorb(playerId);
    }

    private onBodyMorphed(playerId: PlayerID): void {
        if (!PlayerResource.IsValidPlayerID(playerId)) return;
        const hero = PlayerResource.GetSelectedHeroEntity(playerId);
        if (!hero || hero.IsNull() || !IsValidEntity(hero)) return;

        const state = this.getOrCreateState(playerId);
        this.ensureGemAura(hero, state);
        this.syncPlayer(playerId);
    }

    private ensureGemAura(hero: CDOTA_BaseNPC_Hero, state: PlayerDetectionSlotState): void {
        if (state.itemType !== "item_gem") return;
        if (!hero.HasModifier("modifier_evo_detection_gem_aura")) {
            hero.AddNewModifier(hero, undefined, "modifier_evo_detection_gem_aura", {});
        }
    }

    private syncPlayer(playerId: PlayerID): void {
        const state = this.getOrCreateState(playerId);
        CustomNetTables.SetTableValue(
            "detection_slot" as never,
            tostring(playerId),
            {
                item_type: state.itemType,
                charges: state.charges,
                cooldown_end: state.cooldownEndTime,
                cooldown_duration: state.cooldownDuration,
            } as never
        );
    }
}
