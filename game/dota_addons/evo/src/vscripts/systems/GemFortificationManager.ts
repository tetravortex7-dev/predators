import { EventBus } from "../core/EventBus";
import { EVO_CONSTANTS } from "../data/game_constants";
import { isShardBlockedForHero } from "./OrderFilterManager";
import { ITEM_RECIPES, ItemRecipeEntry } from "../data/item_recipe_graph";
import { GEM_CONFIG_BY_NAME, GemConfig, applyFortificationToTarget, getFortifiableCandidates, isFortifiableCandidate, lockFortifiedItem, registerGemSocketOpener } from "../items/boss/evo_boss_relics";
import { EvoItemStateStore, FortifiedItemRecord, isValidUnit } from "../items/item_helpers";

interface SnapshotEntry { itemName: string; record: FortifiedItemRecord; }
interface PendingSocketSession { gemEntIndex: EntityIndex; gemName: string; gemDisplayName: string; }
interface FortifiedComponentInfo { entindex: EntityIndex; itemName: string; record: FortifiedItemRecord; }
interface PendingConflictSession { kind: "pre_combine" | "post_combine"; resultItemName: string; componentEntIndices: EntityIndex[]; resultEntIndex?: EntityIndex; fortifiedComponents: FortifiedComponentInfo[]; }
interface ConfirmSocketPayload { PlayerID: PlayerID; target_entindex?: number; }
interface ResolveConflictPayload { PlayerID: PlayerID; chosen_index?: number; }
interface CancelModalPayload { PlayerID: PlayerID; }

function asValidItem(ent: CBaseEntity | undefined): CDOTA_Item | undefined {
    if (!ent || ent.IsNull() || !IsValidEntity(ent)) return undefined;
    return (ent as Partial<CDOTABaseAbility>).IsItem?.() ? (ent as CDOTA_Item) : undefined;
}

function cloneRecord(record: FortifiedItemRecord): FortifiedItemRecord {
    return { gemItemName: record.gemItemName, gemDisplayName: record.gemDisplayName, bonuses: { ...record.bonuses } };
}

export class GemFortificationManager {
    private readonly snapshots: Map<PlayerID, Map<EntityIndex, SnapshotEntry>> = new Map();
    private readonly pendingSockets: Map<PlayerID, PendingSocketSession> = new Map();
    private readonly pendingConflicts: Map<PlayerID, PendingConflictSession> = new Map();
    private readonly lastFortifiedSignatures: Map<PlayerID, string> = new Map();

    constructor(private readonly eventBus: EventBus) {}

    public init(): void {
        GameRules.GetGameModeEntity().SetItemAddedToInventoryFilter((event) => this.onItemAddedToInventory(event), this);
        if (!EVO_CONSTANTS.ENABLE_GEM_FORTIFICATION) return;

        registerGemSocketOpener((caster, gemItem, config) => this.openSocketPicker(caster, gemItem, config));
        ListenToGameEvent("dota_item_combined", (event) => this.onItemCombined(event), undefined);
        ListenToGameEvent("npc_spawned", (event) => this.onNpcSpawned(event), undefined);
        this.eventBus.on("body_morphed", ({ playerId }) => this.syncHeroState(playerId));

        CustomGameEventManager.RegisterListener("evo_gem_confirm_socket", (_, event) => this.onConfirmSocket(event as unknown as ConfirmSocketPayload));
        CustomGameEventManager.RegisterListener("evo_gem_resolve_conflict", (_, event) => this.onResolveConflict(event as unknown as ResolveConflictPayload));
        CustomGameEventManager.RegisterListener("evo_gem_cancel_modal", (_, event) => this.onCancelModal(event as unknown as CancelModalPayload));

        GameRules.GetGameModeEntity().SetContextThink("EvoGemFortificationSync", () => {
            this.onSnapshotTick();
            return 0.5;
        }, 0.5);
    }

    private getValidHero(playerId: PlayerID): CDOTA_BaseNPC_Hero | undefined {
        if (!PlayerResource.IsValidPlayerID(playerId)) return undefined;
        const hero = PlayerResource.GetSelectedHeroEntity(playerId);
        if (!isValidUnit(hero) || !hero.IsRealHero() || hero.IsIllusion() || !hero.HasInventory()) return undefined;
        return hero;
    }

    private clearPendingSocket(playerId: PlayerID, endCooldown: boolean): void {
        const pending = this.pendingSockets.get(playerId);
        if (!pending) return;
        if (endCooldown) {
            const gemItem = asValidItem(EntIndexToHScript(pending.gemEntIndex));
            if (gemItem) gemItem.EndCooldown();
        }
        this.pendingSockets.delete(playerId);
    }

    private openSocketPicker(caster: CDOTA_BaseNPC, gemItem: CDOTA_Item, config: GemConfig): void {
        if (!isValidUnit(caster) || !caster.IsRealHero() || caster.IsIllusion() || !caster.HasInventory()) {
            gemItem.EndCooldown();
            return;
        }
        const playerId = caster.GetPlayerOwnerID();
        if (!PlayerResource.IsValidPlayerID(playerId)) {
            gemItem.EndCooldown();
            return;
        }
        if (this.pendingConflicts.has(playerId)) {
            gemItem.EndCooldown();
            GameRules.SendCustomMessage("[Evo] Resolve the active gem merge conflict first.", 0, 0);
            return;
        }
        if (getFortifiableCandidates(caster, gemItem).length === 0) {
            gemItem.EndCooldown();
            GameRules.SendCustomMessage("[Evo] No eligible unfortified permanent item found in main inventory slots.", 0, 0);
            return;
        }
        this.pendingSockets.set(playerId, { gemEntIndex: gemItem.entindex(), gemName: gemItem.GetAbilityName(), gemDisplayName: config.displayName });
        this.pushNetTable(playerId);
    }

    private onConfirmSocket(payload: ConfirmSocketPayload): void {
        if (GameRules.State_Get() < GameState.PRE_GAME) return;
        const playerId = payload.PlayerID;
        if (!PlayerResource.IsValidPlayerID(playerId) || !this.pendingSockets.has(playerId)) return;
        const pending = this.pendingSockets.get(playerId)!;
        const hero = this.getValidHero(playerId);
        const validGem = asValidItem(EntIndexToHScript(pending.gemEntIndex));
        const config = GEM_CONFIG_BY_NAME[pending.gemName];
        const targetIndex = typeof payload.target_entindex === "number" ? payload.target_entindex : -1;
        const targetItem = targetIndex > 0 ? asValidItem(EntIndexToHScript(targetIndex as EntityIndex)) : undefined;

        if (
            !hero || !hero.IsAlive() || !validGem || validGem.GetAbilityName() !== pending.gemName ||
            !this.isItemOnUnit(hero, validGem, 14) || !config || !targetItem ||
            !this.isItemOnUnit(hero, targetItem, 5) || !isFortifiableCandidate(targetItem, validGem) ||
            !applyFortificationToTarget(hero, validGem, targetItem, config)
        ) {
            this.clearPendingSocket(playerId, true);
            this.pushNetTable(playerId);
            return;
        }
        this.pendingSockets.delete(playerId);
        this.updateHeroSnapshot(playerId, hero);
        this.pushNetTable(playerId);
    }

    private onCancelModal(payload: CancelModalPayload): void {
        if (GameRules.State_Get() < GameState.PRE_GAME) return;
        const playerId = payload.PlayerID;
        if (!PlayerResource.IsValidPlayerID(playerId) || !this.pendingSockets.has(playerId)) return;
        this.clearPendingSocket(playerId, true);
        this.pushNetTable(playerId);
    }

    private onItemAddedToInventory(event: ItemAddedToInventoryFilterEvent): boolean {
        const parent = EntIndexToHScript(event.inventory_parent_entindex_const);
        if (!isValidUnit(parent) || !parent.IsRealHero() || parent.IsIllusion() || !parent.HasInventory()) return true;
        const playerId = parent.GetPlayerOwnerID();
        if (!PlayerResource.IsValidPlayerID(playerId)) return true;

        this.updateHeroSnapshot(playerId, parent);
        if (this.pendingConflicts.has(playerId)) return true;

        const addedItem = asValidItem(EntIndexToHScript(event.item_entindex_const));
        if (!addedItem) return true;
        if (isShardBlockedForHero(parent, addedItem)) return false;
        if (!EVO_CONSTANTS.ENABLE_GEM_FORTIFICATION) return true;
        if (addedItem.IsCombineLocked()) return true;

        const unlockedPool: CDOTA_Item[] = [];
        const seen: Set<EntityIndex> = new Set();
        for (let slot = 0; slot <= 14; slot++) {
            const item = parent.GetItemInSlot(slot);
            if (!item || item.IsNull() || !IsValidEntity(item) || item.IsCombineLocked()) continue;
            const idx = item.entindex();
            if (!seen.has(idx)) {
                seen.add(idx);
                unlockedPool.push(item);
            }
        }
        if (!seen.has(addedItem.entindex())) unlockedPool.push(addedItem);

        const match = this.findFortifiedCombineConflict(unlockedPool, addedItem);
        if (!match) return true;

        for (const fort of match.fortifiedComponents) {
            const fortItem = asValidItem(EntIndexToHScript(fort.entindex));
            if (fortItem) fortItem.SetCombineLocked(true);
        }
        if (EvoItemStateStore.getFortifiedRecord(addedItem)) addedItem.SetCombineLocked(true);

        this.pendingSockets.delete(playerId);
        this.pendingConflicts.set(playerId, {
            kind: "pre_combine",
            resultItemName: match.recipe.result,
            componentEntIndices: match.matchedItems.map((it) => it.entindex()),
            fortifiedComponents: match.fortifiedComponents,
        });
        this.pushNetTable(playerId);
        return true;
    }

    private findFortifiedCombineConflict(
        pool: readonly CDOTA_Item[],
        addedItem: CDOTA_Item
    ): { recipe: ItemRecipeEntry; matchedItems: CDOTA_Item[]; fortifiedComponents: FortifiedComponentInfo[] } | undefined {
        const addedName = addedItem.GetAbilityName();
        const addedIdx = addedItem.entindex();

        for (const recipe of ITEM_RECIPES) {
            const needed: string[] = [...recipe.components];
            if (recipe.recipeItem) needed.push(recipe.recipeItem);
            if (!needed.includes(addedName)) continue;

            const usedIndices: Set<EntityIndex> = new Set();
            const matchedItems: CDOTA_Item[] = [];
            let usedAdded = false;
            let complete = true;

            for (const reqName of needed) {
                let picked: CDOTA_Item | undefined;
                if (!usedAdded && addedName === reqName) {
                    picked = addedItem;
                    usedAdded = true;
                } else {
                    picked = this.pickRecipeCandidate(pool, usedIndices, reqName, addedIdx, true)
                        ?? this.pickRecipeCandidate(pool, usedIndices, reqName, -1 as EntityIndex, false);
                    if (picked && picked.entindex() === addedIdx) usedAdded = true;
                }
                if (!picked) {
                    complete = false;
                    break;
                }
                usedIndices.add(picked.entindex());
                matchedItems.push(picked);
            }
            if (!complete || !usedAdded) continue;

            const fortifiedComponents: FortifiedComponentInfo[] = [];
            for (const item of matchedItems) {
                const record = EvoItemStateStore.getFortifiedRecord(item);
                if (record) fortifiedComponents.push({ entindex: item.entindex(), itemName: item.GetAbilityName(), record: cloneRecord(record) });
            }
            if (fortifiedComponents.length >= 2) return { recipe, matchedItems, fortifiedComponents };
        }
        return undefined;
    }

    private pickRecipeCandidate(
        pool: readonly CDOTA_Item[],
        usedIndices: Set<EntityIndex>,
        reqName: string,
        excludeIdx: EntityIndex,
        preferFortified: boolean
    ): CDOTA_Item | undefined {
        for (const candidate of pool) {
            const cIdx = candidate.entindex();
            if (usedIndices.has(cIdx) || cIdx === excludeIdx || candidate.GetAbilityName() !== reqName) continue;
            if (preferFortified && !EvoItemStateStore.getFortifiedRecord(candidate)) continue;
            return candidate;
        }
        return undefined;
    }

    private onItemCombined(event: GameEventProvidedProperties & DotaItemCombinedEvent): void {
        const playerId = event.PlayerID;
        if (!PlayerResource.IsValidPlayerID(playerId)) return;
        const prevSnapshot = this.snapshots.get(playerId);
        const resultName = event.itemname;

        GameRules.GetGameModeEntity().SetContextThink(DoUniqueString(`EvoGemCombine_${playerId}`), () => {
            const hero = this.getValidHero(playerId);
            if (!hero) return undefined;

            const currentIndices: Set<EntityIndex> = new Set();
            let newestResult: CDOTA_Item | undefined;
            let highestIndex = -1;
            for (let slot = 0; slot <= 14; slot++) {
                const item = hero.GetItemInSlot(slot);
                if (!item || item.IsNull() || !IsValidEntity(item)) continue;
                const idx = item.entindex();
                currentIndices.add(idx);
                if (item.GetAbilityName() === resultName && !EvoItemStateStore.isItemFortified(item) && idx > highestIndex) {
                    highestIndex = idx;
                    newestResult = item;
                }
            }

            const lostFortified: FortifiedComponentInfo[] = [];
            if (prevSnapshot) {
                for (const [entIdx, entry] of prevSnapshot.entries()) {
                    if (!currentIndices.has(entIdx)) {
                        lostFortified.push({ entindex: entIdx, itemName: entry.itemName, record: cloneRecord(entry.record) });
                    }
                }
            }

            if (lostFortified.length === 1 && newestResult) {
                EvoItemStateStore.transferFortification(lostFortified[0].entindex, newestResult);
                lockFortifiedItem(newestResult);
                this.syncFortifiedModifier(hero);
            } else if (lostFortified.length >= 2 && newestResult && !this.pendingConflicts.has(playerId)) {
                this.pendingSockets.delete(playerId);
                this.pendingConflicts.set(playerId, { kind: "post_combine", resultItemName: resultName, resultEntIndex: newestResult.entindex(), fortifiedComponents: lostFortified, componentEntIndices: [] });
            }
            this.updateHeroSnapshot(playerId, hero);
            this.pushNetTable(playerId);
            return undefined;
        }, 0);
    }

    private onResolveConflict(payload: ResolveConflictPayload): void {
        if (GameRules.State_Get() < GameState.PRE_GAME) return;
        const playerId = payload.PlayerID;
        if (!PlayerResource.IsValidPlayerID(playerId)) return;
        const chosenIndex = payload.chosen_index;
        if (chosenIndex !== 0 && chosenIndex !== 1) return;

        const conflict = this.pendingConflicts.get(playerId);
        const hero = this.getValidHero(playerId);
        if (!conflict || !hero || !hero.IsAlive()) return;
        const chosen = conflict.fortifiedComponents[chosenIndex];
        if (!chosen) return;

        if (conflict.kind === "pre_combine") {
            const resolvedItems: CDOTA_Item[] = [];
            let preferredSlot = -1;
            for (const compIdx of conflict.componentEntIndices) {
                const item = asValidItem(EntIndexToHScript(compIdx));
                if (!item || !this.isItemOnUnit(hero, item, 14)) {
                    for (const fort of conflict.fortifiedComponents) {
                        const fItem = asValidItem(EntIndexToHScript(fort.entindex));
                        if (fItem) fItem.SetCombineLocked(false);
                    }
                    this.pendingConflicts.delete(playerId);
                    this.updateHeroSnapshot(playerId, hero);
                    this.pushNetTable(playerId);
                    return;
                }
                const slot = item.GetItemSlot();
                if (preferredSlot === -1 || (slot >= 0 && slot <= 5 && preferredSlot > 5)) preferredSlot = slot;
                resolvedItems.push(item);
            }
            for (const item of resolvedItems) {
                hero.RemoveItem(item);
                if (!item.IsNull() && IsValidEntity(item)) UTIL_Remove(item);
            }
            for (const fort of conflict.fortifiedComponents) EvoItemStateStore.clearFortification(fort.entindex);
            const resultItem = hero.AddItemByName(conflict.resultItemName);
            if (resultItem && !resultItem.IsNull() && IsValidEntity(resultItem)) {
                const currentSlot = resultItem.GetItemSlot();
                if (preferredSlot >= 0 && preferredSlot <= 14 && currentSlot >= 0 && currentSlot !== preferredSlot) {
                    hero.SwapItems(currentSlot, preferredSlot);
                }
                EvoItemStateStore.fortifyItem(resultItem, chosen.record.bonuses, chosen.record.gemItemName, chosen.record.gemDisplayName);
                lockFortifiedItem(resultItem);
            }
        } else {
            for (const fort of conflict.fortifiedComponents) EvoItemStateStore.clearFortification(fort.entindex);
            const resItem = conflict.resultEntIndex !== undefined ? asValidItem(EntIndexToHScript(conflict.resultEntIndex)) : undefined;
            if (resItem && this.isItemOnUnit(hero, resItem, 14)) {
                EvoItemStateStore.fortifyItem(resItem, chosen.record.bonuses, chosen.record.gemItemName, chosen.record.gemDisplayName);
                lockFortifiedItem(resItem);
            }
        }

        for (let i = 0; i < conflict.fortifiedComponents.length; i++) {
            if (i !== chosenIndex) this.ejectGemToHeroOrGround(hero, conflict.fortifiedComponents[i].record.gemItemName);
        }

        this.pendingConflicts.delete(playerId);
        this.syncFortifiedModifier(hero);
        this.updateHeroSnapshot(playerId, hero);
        this.pushNetTable(playerId);
    }

    private ejectGemToHeroOrGround(hero: CDOTA_BaseNPC_Hero, gemItemName: string): void {
        const playerId = hero.GetPlayerOwnerID();
        const ownerPlayer = PlayerResource.IsValidPlayerID(playerId) ? PlayerResource.GetPlayer(playerId) : undefined;
        const gem = CreateItem(gemItemName, ownerPlayer, hero);
        if (!gem || gem.IsNull() || !IsValidEntity(gem)) return;
        gem.SetPurchaseTime(0);

        let targetSlot: number | undefined;
        for (let slot = 6; slot <= 14; slot++) {
            const existing = hero.GetItemInSlot(slot);
            if (!existing || existing.IsNull() || !IsValidEntity(existing)) {
                targetSlot = slot;
                break;
            }
        }
        if (targetSlot !== undefined) {
            hero.AddItem(gem);
            if (!gem.IsNull() && IsValidEntity(gem) && gem.GetParent() === hero) {
                const currentSlot = gem.GetItemSlot();
                if (currentSlot >= 0 && currentSlot !== targetSlot) hero.SwapItems(currentSlot, targetSlot);
                return;
            }
        }
        if (!gem.IsNull() && IsValidEntity(gem)) {
            const origin = hero.GetAbsOrigin();
            CreateItemOnPositionSync(origin, gem);
            gem.LaunchLoot(false, 180, 0.45, Vector(origin.x + RandomFloat(-80, 80), origin.y + RandomFloat(-80, 80), origin.z), undefined);
        }
    }

    private onNpcSpawned(event: GameEventProvidedProperties & NpcSpawnedEvent): void {
        const unit = EntIndexToHScript(event.entindex);
        if (!isValidUnit(unit) || !unit.IsRealHero() || unit.IsIllusion()) return;
        const playerId = unit.GetPlayerOwnerID();
        if (PlayerResource.IsValidPlayerID(playerId)) this.syncHeroState(playerId);
    }

    private syncHeroState(playerId: PlayerID): void {
        const hero = this.getValidHero(playerId);
        if (!hero) return;
        this.syncFortifiedModifier(hero);
        this.updateHeroSnapshot(playerId, hero);
        this.pushNetTable(playerId);
    }

    private onSnapshotTick(): void {
        for (let i = 0; i < DOTA_MAX_TEAM_PLAYERS; i++) {
            const playerId = i as PlayerID;
            const hero = this.getValidHero(playerId);
            if (!hero) continue;
            this.updateHeroSnapshot(playerId, hero);
            if (this.collectFortifiedSlots(hero).sig !== this.lastFortifiedSignatures.get(playerId)) this.pushNetTable(playerId);
        }
    }

    private updateHeroSnapshot(playerId: PlayerID, hero: CDOTA_BaseNPC_Hero): void {
        const nextSnap: Map<EntityIndex, SnapshotEntry> = new Map();
        for (let slot = 0; slot <= 14; slot++) {
            const item = hero.GetItemInSlot(slot);
            if (!item || item.IsNull() || !IsValidEntity(item)) continue;
            const record = EvoItemStateStore.getFortifiedRecord(item);
            if (!record) continue;
            nextSnap.set(item.entindex(), { itemName: item.GetAbilityName(), record: cloneRecord(record) });
        }
        this.snapshots.set(playerId, nextSnap);
    }

    private collectFortifiedSlots(hero: CDOTA_BaseNPC_Hero | undefined): { slots: Record<string, { gem_item: string; gem_name: string }>; sig: string } {
        const slots: Record<string, { gem_item: string; gem_name: string }> = {};
        const sigParts: string[] = [];
        if (hero) {
            for (let slot = 0; slot <= 5; slot++) {
                const item = hero.GetItemInSlot(slot);
                if (!item || item.IsNull() || !IsValidEntity(item)) continue;
                const record = EvoItemStateStore.getFortifiedRecord(item);
                if (!record) continue;
                slots[tostring(slot)] = { gem_item: record.gemItemName, gem_name: record.gemDisplayName };
                sigParts.push(`${slot}:${item.entindex()}:${record.gemItemName}`);
            }
        }
        return { slots, sig: sigParts.join("|") };
    }

    private syncFortifiedModifier(hero: CDOTA_BaseNPC): void {
        const bonuses = EvoItemStateStore.getFortifiedBonuses(hero);
        if (Object.keys(bonuses).length > 0) {
            const existing = hero.FindModifierByName("modifier_evo_fortified_bonus");
            if (existing && !existing.IsNull()) existing.ForceRefresh();
            else hero.AddNewModifier(hero, undefined, "modifier_evo_fortified_bonus", {});
        } else {
            hero.RemoveModifierByName("modifier_evo_fortified_bonus");
        }
    }

    private isItemOnUnit(unit: CDOTA_BaseNPC, targetItem: CDOTA_Item, maxSlot: number): boolean {
        const targetIdx = targetItem.entindex();
        for (let slot = 0; slot <= maxSlot; slot++) {
            const item = unit.GetItemInSlot(slot);
            if (item && !item.IsNull() && IsValidEntity(item) && item.entindex() === targetIdx) return true;
        }
        return false;
    }

    private pushNetTable(playerId: PlayerID): void {
        const hero = this.getValidHero(playerId);
        const { slots: fortifiedSlots, sig } = this.collectFortifiedSlots(hero);
        this.lastFortifiedSignatures.set(playerId, sig);

        const conflict = this.pendingConflicts.get(playerId);
        if (conflict) {
            const options: Record<string, { entindex: number; item_name: string; gem_item: string; gem_name: string; bonuses: Record<string, number> }> = {};
            const count = Math.min(2, conflict.fortifiedComponents.length);
            for (let i = 0; i < count; i++) {
                const comp = conflict.fortifiedComponents[i];
                options[tostring(i)] = { entindex: comp.entindex, item_name: comp.itemName, gem_item: comp.record.gemItemName, gem_name: comp.record.gemDisplayName, bonuses: { ...comp.record.bonuses } };
            }
            CustomNetTables.SetTableValue("gem_ui" as never, tostring(playerId), { mode: "conflict", conflict_data: { result_item: conflict.resultItemName, options }, fortified_slots: fortifiedSlots } as never);
            return;
        }

        const socket = this.pendingSockets.get(playerId);
        if (socket && hero) {
            const validGem = asValidItem(EntIndexToHScript(socket.gemEntIndex));
            const candidatesMap: Record<string, { entindex: number; item_name: string; slot: number }> = {};
            let idx = 0;
            if (validGem) {
                for (let slot = 0; slot <= 5; slot++) {
                    const item = hero.GetItemInSlot(slot);
                    if (!isFortifiableCandidate(item, validGem)) continue;
                    candidatesMap[tostring(idx)] = { entindex: item.entindex(), item_name: item.GetAbilityName(), slot };
                    idx++;
                }
            }
            if (idx > 0) {
                CustomNetTables.SetTableValue("gem_ui" as never, tostring(playerId), { mode: "socket", socket_data: { gem_item: socket.gemName, gem_name: socket.gemDisplayName, candidates: candidatesMap }, fortified_slots: fortifiedSlots } as never);
                return;
            }
            this.pendingSockets.delete(playerId);
        }

        CustomNetTables.SetTableValue("gem_ui" as never, tostring(playerId), { mode: "none", fortified_slots: fortifiedSlots } as never);
    }
}
