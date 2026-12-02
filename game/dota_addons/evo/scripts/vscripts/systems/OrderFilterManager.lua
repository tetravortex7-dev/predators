local ____lualib = require("lualib_bundle")
local Set = ____lualib.Set
local __TS__New = ____lualib.__TS__New
local __TS__Class = ____lualib.__TS__Class
local __TS__ObjectValues = ____lualib.__TS__ObjectValues
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["9"] = 1,["10"] = 1,["11"] = 3,["12"] = 8,["13"] = 9,["14"] = 10,["15"] = 8,["16"] = 13,["17"] = 14,["20"] = 15,["21"] = 16,["22"] = 17,["24"] = 19,["25"] = 13,["26"] = 22,["27"] = 23,["28"] = 24,["29"] = 24,["31"] = 25,["32"] = 25,["34"] = 27,["35"] = 28,["36"] = 29,["37"] = 30,["38"] = 31,["40"] = 33,["42"] = 35,["43"] = 36,["44"] = 22,["45"] = 39,["46"] = 39,["47"] = 39,["48"] = 39,["49"] = 39,["50"] = 39,["51"] = 39,["52"] = 39,["53"] = 39,["54"] = 51,["55"] = 51,["56"] = 51,["58"] = 52,["59"] = 51,["60"] = 54,["61"] = 55,["62"] = 55,["63"] = 55,["64"] = 55,["65"] = 54,["66"] = 61,["67"] = 62,["68"] = 62,["69"] = 61,["70"] = 65,["71"] = 66,["72"] = 67,["73"] = 68,["75"] = 70,["76"] = 71,["78"] = 74,["79"] = 75,["80"] = 76,["83"] = 80,["84"] = 65,["85"] = 83,["86"] = 84,["87"] = 84,["89"] = 85,["90"] = 86,["91"] = 87,["93"] = 89,["94"] = 90,["95"] = 91,["97"] = 93,["99"] = 94,["100"] = 95,["101"] = 96,["103"] = 98,["104"] = 99,["105"] = 99,["106"] = 99,["107"] = 99,["108"] = 100,["113"] = 103,["114"] = 83,["115"] = 106,["116"] = 107,["117"] = 108,["119"] = 111,["120"] = 112,["121"] = 114,["122"] = 115,["123"] = 119,["125"] = 120,["126"] = 119,["128"] = 119,["130"] = 122,["131"] = 119,["133"] = 119,["134"] = 124,["135"] = 125,["136"] = 126,["137"] = 127,["141"] = 132,["143"] = 133,["144"] = 134,["145"] = 135,["147"] = 137,["148"] = 138,["153"] = 142,["154"] = 106,["155"] = 145,["156"] = 150,["157"] = 151,["159"] = 153,["160"] = 154,["162"] = 157,["163"] = 158,["164"] = 159,["166"] = 162,["167"] = 163,["168"] = 164,["170"] = 167,["171"] = 145,["172"] = 170,["173"] = 171,["176"] = 172,["177"] = 173,["180"] = 174,["181"] = 170});
local ____exports = {}
local ____game_constants = require("data.game_constants")
local EVO_CONSTANTS = ____game_constants.EVO_CONSTANTS
local SHARD_ITEM_NAMES = __TS__New(Set, {"item_aghanims_shard", "item_aghanims_shard_roshan"})
local function getHeroTier(self, hero)
    local mod = hero:FindModifierByName("modifier_evo_hero_tier")
    return mod and not mod:IsNull() and mod:GetStackCount() or 0
end
local function notifyShardRequiresT2(self, playerId)
    if not PlayerResource:IsValidPlayerID(playerId) then
        return
    end
    local player = PlayerResource:GetPlayer(playerId)
    if player and not player:IsNull() then
        EmitSoundOnClient("General.CastFail_InvalidTarget_Hero", player)
    end
    GameRules:SendCustomMessage("#evo_shard_requires_t2", playerId, 0)
end
function ____exports.isShardBlockedForHero(self, hero, item)
    local itemName = item:GetAbilityName()
    if not SHARD_ITEM_NAMES:has(itemName) then
        return false
    end
    if getHeroTier(nil, hero) >= EVO_CONSTANTS.SHARD_MIN_TIER then
        return false
    end
    local playerId = hero:GetPlayerOwnerID()
    if itemName == "item_aghanims_shard" then
        local cost = item:GetCost()
        if cost > 0 and PlayerResource:IsValidPlayerID(playerId) then
            PlayerResource:ModifyGold(playerId, cost, true, 6)
        end
        UTIL_Remove(item)
    end
    notifyShardRequiresT2(nil, playerId)
    return true
end
local PROTECTED_ITEM_ORDERS = __TS__New(Set, {
    17,
    42,
    12,
    13,
    18,
    25,
    37
})
____exports.OrderFilterManager = __TS__Class()
local OrderFilterManager = ____exports.OrderFilterManager
OrderFilterManager.name = "OrderFilterManager"
function OrderFilterManager.prototype.____constructor(self)
    self.guards = {}
end
function OrderFilterManager.prototype.init(self)
    GameRules:GetGameModeEntity():SetExecuteOrderFilter(
        function(____, event) return self:filterOrder(event) end,
        self
    )
end
function OrderFilterManager.prototype.registerGuard(self, guard)
    local ____self_guards_0 = self.guards
    ____self_guards_0[#____self_guards_0 + 1] = guard
end
function OrderFilterManager.prototype.filterOrder(self, event)
    if self:isProtectedItemOrderBlocked(event) then
        self:notifyBlockedOrder(event.issuer_player_id_const)
        return false
    end
    if self:isShardPickupBlocked(event) then
        return false
    end
    for ____, guard in ipairs(self.guards) do
        if not guard(nil, event) then
            return false
        end
    end
    return true
end
function OrderFilterManager.prototype.isShardPickupBlocked(self, event)
    if event.order_type ~= 14 then
        return false
    end
    local drop = EntIndexToHScript(event.entindex_target)
    if not drop or drop:IsNull() or not IsValidEntity(drop) or drop:GetClassname() ~= "dota_item_drop" then
        return false
    end
    local contained = drop:GetContainedItem()
    if not contained or contained:IsNull() or not SHARD_ITEM_NAMES:has(contained:GetAbilityName()) then
        return false
    end
    for ____, unitIdx in ipairs(__TS__ObjectValues(event.units)) do
        do
            local unit = EntIndexToHScript(unitIdx)
            if not unit or unit:IsNull() or not IsValidEntity(unit) or not unit:IsBaseNPC() or not unit:IsRealHero() then
                goto __continue25
            end
            if getHeroTier(nil, unit) < EVO_CONSTANTS.SHARD_MIN_TIER then
                notifyShardRequiresT2(
                    nil,
                    unit:GetPlayerOwnerID()
                )
                return true
            end
        end
        ::__continue25::
    end
    return false
end
function OrderFilterManager.prototype.isProtectedItemOrderBlocked(self, event)
    if not PROTECTED_ITEM_ORDERS:has(event.order_type) then
        return false
    end
    local issuerId = event.issuer_player_id_const
    local hasValidIssuer = PlayerResource:IsValidPlayerID(issuerId)
    if event.entindex_ability > 0 then
        local abilityOrItem = EntIndexToHScript(event.entindex_ability)
        local ____abilityOrItem_3 = abilityOrItem
        if ____abilityOrItem_3 then
            local ____opt_1 = abilityOrItem.IsNull
            ____abilityOrItem_3 = not (____opt_1 and ____opt_1(abilityOrItem))
        end
        local ____temp_6 = ____abilityOrItem_3 and IsValidEntity(abilityOrItem)
        if ____temp_6 then
            local ____opt_4 = abilityOrItem.IsItem
            ____temp_6 = ____opt_4 and ____opt_4(abilityOrItem)
        end
        if ____temp_6 then
            local item = abilityOrItem
            local purchaser = item:GetPurchaser()
            if self:isOwnerProtectedOrForeign(purchaser, issuerId, hasValidIssuer) then
                return true
            end
        end
    end
    for ____, unitEntIndex in ipairs(__TS__ObjectValues(event.units)) do
        do
            local unit = EntIndexToHScript(unitEntIndex)
            if not unit or unit:IsNull() or not IsValidEntity(unit) or not unit:IsBaseNPC() then
                goto __continue34
            end
            if self:isOwnerProtectedOrForeign(unit, issuerId, hasValidIssuer) then
                return true
            end
        end
        ::__continue34::
    end
    return false
end
function OrderFilterManager.prototype.isOwnerProtectedOrForeign(self, ownerUnit, issuerId, hasValidIssuer)
    if not ownerUnit or ownerUnit:IsNull() or not IsValidEntity(ownerUnit) then
        return false
    end
    if ownerUnit:IsHero() and ownerUnit:HasOwnerAbandoned() then
        return true
    end
    local ownerPlayerId = ownerUnit:GetPlayerOwnerID()
    if not PlayerResource:IsValidPlayerID(ownerPlayerId) then
        return false
    end
    local state = PlayerResource:GetConnectionState(ownerPlayerId)
    if state == 4 or state == 3 then
        return true
    end
    return hasValidIssuer and issuerId ~= ownerPlayerId
end
function OrderFilterManager.prototype.notifyBlockedOrder(self, issuerId)
    if not PlayerResource:IsValidPlayerID(issuerId) then
        return
    end
    local player = PlayerResource:GetPlayer(issuerId)
    if not player or player:IsNull() then
        return
    end
    EmitSoundOnClient("General.CastFail_InvalidTarget_Hero", player)
end
return ____exports
