import { EVO_CONSTANTS } from "../data/game_constants";

const SHARD_ITEM_NAMES: ReadonlySet<string> = new Set([
    "item_aghanims_shard",
    "item_aghanims_shard_roshan",
]);

function getHeroTier(hero: CDOTA_BaseNPC_Hero): number {
    const mod = hero.FindModifierByName("modifier_evo_hero_tier");
    return mod && !mod.IsNull() ? mod.GetStackCount() : 0;
}

function notifyShardRequiresT2(playerId: PlayerID): void {
    if (!PlayerResource.IsValidPlayerID(playerId)) return;
    const player = PlayerResource.GetPlayer(playerId);
    if (player && !player.IsNull()) {
        EmitSoundOnClient("General.CastFail_InvalidTarget_Hero", player);
    }
    GameRules.SendCustomMessage("#evo_shard_requires_t2", playerId, 0);
}

export function isShardBlockedForHero(hero: CDOTA_BaseNPC_Hero, item: CDOTA_Item): boolean {
    const itemName = item.GetAbilityName();
    if (!SHARD_ITEM_NAMES.has(itemName)) return false;
    if (getHeroTier(hero) >= EVO_CONSTANTS.SHARD_MIN_TIER) return false;

    const playerId = hero.GetPlayerOwnerID();
    if (itemName === "item_aghanims_shard") {
        const cost = item.GetCost();
        if (cost > 0 && PlayerResource.IsValidPlayerID(playerId)) {
            PlayerResource.ModifyGold(playerId, cost, true, ModifyGoldReason.SELL_ITEM);
        }
        UTIL_Remove(item);
    }
    notifyShardRequiresT2(playerId);
    return true;
}

const PROTECTED_ITEM_ORDERS: ReadonlySet<dotaunitorder_t> = new Set([
    UnitOrder.SELL_ITEM,
    UnitOrder.SET_ITEM_MARK_FOR_SELL,
    UnitOrder.DROP_ITEM,
    UnitOrder.GIVE_ITEM,
    UnitOrder.DISASSEMBLE_ITEM,
    UnitOrder.EJECT_ITEM_FROM_STASH,
    UnitOrder.DROP_ITEM_AT_FOUNTAIN,
]);

export type OrderGuard = (event: ExecuteOrderFilterEvent) => boolean;

export class OrderFilterManager {
    private readonly guards: OrderGuard[] = [];

    public init(): void {
        GameRules.GetGameModeEntity().SetExecuteOrderFilter(
            (event) => this.filterOrder(event),
            this
        );
    }

    public registerGuard(guard: OrderGuard): void {
        this.guards.push(guard);
    }

    private filterOrder(event: ExecuteOrderFilterEvent): boolean {
        if (this.isProtectedItemOrderBlocked(event)) {
            this.notifyBlockedOrder(event.issuer_player_id_const);
            return false;
        }
        if (this.isShardPickupBlocked(event)) {
            return false;
        }

        for (const guard of this.guards) {
            if (!guard(event)) {
                return false;
            }
        }

        return true;
    }

    private isShardPickupBlocked(event: ExecuteOrderFilterEvent): boolean {
        if (event.order_type !== UnitOrder.PICKUP_ITEM) return false;
        const drop = EntIndexToHScript(event.entindex_target);
        if (!drop || drop.IsNull() || !IsValidEntity(drop) || drop.GetClassname() !== "dota_item_drop") {
            return false;
        }
        const contained = (drop as CDOTA_Item_Physical).GetContainedItem();
        if (!contained || contained.IsNull() || !SHARD_ITEM_NAMES.has(contained.GetAbilityName())) {
            return false;
        }
        for (const unitIdx of Object.values(event.units)) {
            const unit = EntIndexToHScript(unitIdx);
            if (!unit || unit.IsNull() || !IsValidEntity(unit) || !unit.IsBaseNPC() || !unit.IsRealHero()) {
                continue;
            }
            if (getHeroTier(unit) < EVO_CONSTANTS.SHARD_MIN_TIER) {
                notifyShardRequiresT2(unit.GetPlayerOwnerID());
                return true;
            }
        }
        return false;
    }

    private isProtectedItemOrderBlocked(event: ExecuteOrderFilterEvent): boolean {
        if (!PROTECTED_ITEM_ORDERS.has(event.order_type)) {
            return false;
        }

        const issuerId = event.issuer_player_id_const;
        const hasValidIssuer = PlayerResource.IsValidPlayerID(issuerId);

        if (event.entindex_ability > 0) {
            const abilityOrItem = EntIndexToHScript(event.entindex_ability) as
                | Partial<CDOTABaseAbility>
                | undefined;
            if (
                abilityOrItem &&
                !abilityOrItem.IsNull?.() &&
                IsValidEntity(abilityOrItem as CBaseEntity) &&
                abilityOrItem.IsItem?.()
            ) {
                const item = abilityOrItem as CDOTA_Item;
                const purchaser = item.GetPurchaser();
                if (this.isOwnerProtectedOrForeign(purchaser, issuerId, hasValidIssuer)) {
                    return true;
                }
            }
        }

        for (const unitEntIndex of Object.values(event.units)) {
            const unit = EntIndexToHScript(unitEntIndex);
            if (!unit || unit.IsNull() || !IsValidEntity(unit) || !unit.IsBaseNPC()) {
                continue;
            }
            if (this.isOwnerProtectedOrForeign(unit, issuerId, hasValidIssuer)) {
                return true;
            }
        }

        return false;
    }

    private isOwnerProtectedOrForeign(
        ownerUnit: CDOTA_BaseNPC | undefined,
        issuerId: PlayerID,
        hasValidIssuer: boolean
    ): boolean {
        if (!ownerUnit || ownerUnit.IsNull() || !IsValidEntity(ownerUnit)) {
            return false;
        }
        if (ownerUnit.IsHero() && ownerUnit.HasOwnerAbandoned()) {
            return true;
        }

        const ownerPlayerId = ownerUnit.GetPlayerOwnerID();
        if (!PlayerResource.IsValidPlayerID(ownerPlayerId)) {
            return false;
        }

        const state = PlayerResource.GetConnectionState(ownerPlayerId);
        if (state === ConnectionState.ABANDONED || state === ConnectionState.DISCONNECTED) {
            return true;
        }

        return hasValidIssuer && issuerId !== ownerPlayerId;
    }

    private notifyBlockedOrder(issuerId: PlayerID): void {
        if (!PlayerResource.IsValidPlayerID(issuerId)) return;
        const player = PlayerResource.GetPlayer(issuerId);
        if (!player || player.IsNull()) return;
        EmitSoundOnClient("General.CastFail_InvalidTarget_Hero", player);
    }
}
