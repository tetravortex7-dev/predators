local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local Set = ____lualib.Set
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["9"] = 2,["10"] = 2,["11"] = 2,["12"] = 3,["13"] = 3,["14"] = 3,["15"] = 12,["16"] = 12,["17"] = 12,["18"] = 17,["19"] = 17,["20"] = 13,["21"] = 14,["22"] = 15,["23"] = 17,["24"] = 19,["25"] = 20,["26"] = 21,["27"] = 22,["28"] = 23,["29"] = 25,["30"] = 25,["31"] = 25,["32"] = 25,["33"] = 27,["34"] = 27,["35"] = 27,["36"] = 27,["37"] = 27,["38"] = 28,["39"] = 28,["40"] = 28,["41"] = 28,["42"] = 28,["43"] = 19,["44"] = 31,["45"] = 32,["46"] = 31,["47"] = 35,["48"] = 36,["49"] = 37,["50"] = 35,["51"] = 40,["52"] = 41,["53"] = 42,["54"] = 40,["55"] = 45,["56"] = 46,["57"] = 47,["58"] = 48,["59"] = 45,["60"] = 51,["61"] = 52,["62"] = 53,["65"] = 54,["66"] = 55,["69"] = 56,["72"] = 57,["73"] = 58,["74"] = 59,["75"] = 60,["76"] = 61,["77"] = 62,["78"] = 63,["80"] = 51,["81"] = 67,["83"] = 68,["84"] = 68,["85"] = 69,["86"] = 70,["87"] = 71,["89"] = 68,["92"] = 74,["93"] = 67,["94"] = 77,["95"] = 78,["96"] = 79,["98"] = 80,["99"] = 80,["101"] = 81,["102"] = 82,["103"] = 82,["105"] = 83,["106"] = 83,["108"] = 84,["109"] = 85,["110"] = 86,["111"] = 87,["112"] = 88,["113"] = 90,["114"] = 94,["116"] = 96,["117"] = 97,["120"] = 80,["123"] = 99,["124"] = 77,["125"] = 102,["126"] = 103,["127"] = 104,["129"] = 106,["130"] = 107,["131"] = 108,["133"] = 110,["134"] = 111,["135"] = 112,["136"] = 113,["137"] = 114,["138"] = 115,["139"] = 116,["140"] = 117,["141"] = 118,["147"] = 124,["148"] = 102,["149"] = 127,["150"] = 128,["151"] = 127,["152"] = 131,["153"] = 131,["154"] = 131,["156"] = 131,["157"] = 131,["159"] = 132,["162"] = 133,["163"] = 134,["164"] = 136,["165"] = 137,["166"] = 131,["167"] = 144,["168"] = 145,["169"] = 146,["170"] = 147,["172"] = 149,["173"] = 150,["174"] = 151,["175"] = 144,["176"] = 154,["177"] = 155,["178"] = 156,["181"] = 157,["184"] = 159,["185"] = 160,["188"] = 162,["189"] = 163,["190"] = 164,["193"] = 166,["194"] = 167,["195"] = 168,["196"] = 169,["197"] = 170,["198"] = 170,["199"] = 170,["200"] = 170,["202"] = 172,["203"] = 173,["205"] = 175,["206"] = 177,["207"] = 184,["208"] = 185,["209"] = 186,["210"] = 187,["213"] = 154,["214"] = 192,["215"] = 193,["216"] = 194,["217"] = 195,["218"] = 201,["220"] = 203,["221"] = 192,["222"] = 206,["223"] = 207,["224"] = 208,["225"] = 208,["226"] = 208,["228"] = 208,["229"] = 209,["230"] = 210,["231"] = 206});
local ____exports = {}
local ____game_constants = require("data.game_constants")
local EVO_CONSTANTS = ____game_constants.EVO_CONSTANTS
local EVO_XP_PER_LEVEL_TABLE = ____game_constants.EVO_XP_PER_LEVEL_TABLE
local ____item_helpers = require("items.item_helpers")
local EvoItemStateStore = ____item_helpers.EvoItemStateStore
local isMidasXpBypassActive = ____item_helpers.isMidasXpBypassActive
____exports.LevelingManager = __TS__Class()
local LevelingManager = ____exports.LevelingManager
LevelingManager.name = "LevelingManager"
function LevelingManager.prototype.____constructor(self, eventBus)
    self.eventBus = eventBus
    self.playerStates = __TS__New(Map)
    self.morphInProgress = __TS__New(Set)
    self.vanillaMidasState = __TS__New(Map)
end
function LevelingManager.prototype.init(self)
    local gameMode = GameRules:GetGameModeEntity()
    gameMode:SetUseCustomHeroLevels(true)
    gameMode:SetCustomHeroMaxLevel(EVO_CONSTANTS.MAX_HERO_LEVEL)
    gameMode:SetCustomXPRequiredToReachNextLevel(EVO_XP_PER_LEVEL_TABLE)
    gameMode:SetModifyExperienceFilter(
        function(____, event) return self:onModifyExperience(event) end,
        self
    )
    ListenToGameEvent(
        "dota_player_gained_level",
        function(event) return self:onPlayerGainedLevel(event) end,
        nil
    )
    ListenToGameEvent(
        "dota_player_learned_ability",
        function(event) return self:onAbilityLearned(event) end,
        nil
    )
end
function LevelingManager.prototype.getHighestLevelReached(self, playerId)
    return self:getOrCreateState(playerId).highestLevelReached
end
function LevelingManager.prototype.recordLevelReached(self, playerId, level)
    local state = self:getOrCreateState(playerId)
    state.highestLevelReached = math.max(state.highestLevelReached, level)
end
function LevelingManager.prototype.beginHeroMorph(self, playerId, currentLevel)
    self:recordLevelReached(playerId, currentLevel)
    self.morphInProgress:add(playerId)
end
function LevelingManager.prototype.endHeroMorph(self, playerId, newLevel)
    local state = self:getOrCreateState(playerId)
    state.lastObservedLevel = math.max(1, newLevel)
    self.morphInProgress:delete(playerId)
end
function LevelingManager.prototype.onAbilityLearned(self, event)
    local playerId = event.PlayerID
    if playerId == nil or not PlayerResource:IsValidPlayerID(playerId) then
        return
    end
    local hero = PlayerResource:GetSelectedHeroEntity(playerId)
    if not hero or hero:IsNull() or not IsValidEntity(hero) then
        return
    end
    if event.abilityname ~= "lion_impale" then
        return
    end
    local tierMod = hero:FindModifierByName("modifier_evo_hero_tier")
    local tier = tierMod and tierMod:GetStackCount() or 1
    local maxAllowed = tier <= 1 and 3 or (tier == 2 and 4 or 5)
    local ab = hero:FindAbilityByName("lion_impale")
    if ab and not ab:IsNull() and ab:GetLevel() > maxAllowed then
        ab:SetLevel(maxAllowed)
        hero:SetAbilityPoints(hero:GetAbilityPoints() + 1)
    end
end
function LevelingManager.prototype.hasActiveInventoryItem(self, hero, itemName)
    do
        local slot = 0
        while slot <= 5 do
            local item = hero:GetItemInSlot(slot)
            if item and not item:IsNull() and IsValidEntity(item) and item:GetAbilityName() == itemName then
                return true
            end
            slot = slot + 1
        end
    end
    return false
end
function LevelingManager.prototype.checkVanillaMidasJustUsed(self, hero, playerId)
    local now = GameRules:GetDOTATime(false, true)
    local used = false
    do
        local slot = 0
        while slot <= 5 do
            do
                local item = hero:GetItemInSlot(slot)
                if not item or item:IsNull() or not IsValidEntity(item) then
                    goto __continue20
                end
                if item:GetAbilityName() ~= "item_hand_of_midas" then
                    goto __continue20
                end
                local idx = item:entindex()
                local charges = item:GetCurrentCharges()
                local rem = item:GetCooldownTimeRemaining()
                local cdEnd = rem > 0 and now + rem or 0
                local prev = self.vanillaMidasState:get(idx)
                if prev and (charges < prev.charges or rem > 0 and cdEnd > prev.cdEnd + 1 and prev.cdEnd <= now + 0.05) then
                    used = true
                end
                self.vanillaMidasState:set(idx, {charges = charges, cdEnd = cdEnd})
                EvoItemStateStore:setSavedMidasCharges(playerId, charges)
            end
            ::__continue20::
            slot = slot + 1
        end
    end
    return used
end
function LevelingManager.prototype.onModifyExperience(self, event)
    if self.morphInProgress:has(event.player_id_const) then
        return true
    end
    if event.experience > 0 then
        if IsInToolsMode() then
            event.experience = math.floor(event.experience * EVO_CONSTANTS.DEV_XP_MULTIPLIER)
        end
        if PlayerResource:IsValidPlayerID(event.player_id_const) then
            local hero = PlayerResource:GetSelectedHeroEntity(event.player_id_const)
            if hero and not hero:IsNull() and IsValidEntity(hero) then
                local midasJustUsed = self:checkVanillaMidasJustUsed(hero, event.player_id_const)
                if not isMidasXpBypassActive(nil, event.player_id_const) and not midasJustUsed then
                    if self:hasActiveInventoryItem(hero, "item_evo_codex_of_evolution") then
                        event.experience = math.floor(event.experience * 1.3)
                    elseif self:hasActiveInventoryItem(hero, "item_evo_almas_grimoire") then
                        event.experience = math.floor(event.experience * 1.25)
                    end
                end
            end
        end
    end
    return true
end
function LevelingManager.prototype.getFortificationCharges(self, playerId)
    return self:getOrCreateState(playerId).fortificationCharges
end
function LevelingManager.prototype.grantFortificationCharge(self, playerId, amount, sourceLevel)
    if amount == nil then
        amount = 1
    end
    if sourceLevel == nil then
        sourceLevel = 0
    end
    if amount <= 0 then
        return
    end
    local state = self:getOrCreateState(playerId)
    state.fortificationCharges = state.fortificationCharges + amount
    self:syncPlayerCharges(playerId, state.fortificationCharges)
    self.eventBus:emit("fortification_charge_granted", {playerId = playerId, level = sourceLevel, totalCharges = state.fortificationCharges})
end
function LevelingManager.prototype.consumeFortificationCharge(self, playerId)
    local state = self:getOrCreateState(playerId)
    if state.fortificationCharges <= 0 then
        return false
    end
    state.fortificationCharges = state.fortificationCharges - 1
    self:syncPlayerCharges(playerId, state.fortificationCharges)
    return true
end
function LevelingManager.prototype.onPlayerGainedLevel(self, event)
    local playerId = event.player_id
    if playerId == nil or not PlayerResource:IsValidPlayerID(playerId) then
        return
    end
    if self.morphInProgress:has(playerId) then
        return
    end
    local hero = PlayerResource:GetSelectedHeroEntity(playerId)
    if not hero or hero:IsNull() or not IsValidEntity(hero) then
        return
    end
    local newLevel = hero:GetLevel()
    local state = self:getOrCreateState(playerId)
    if newLevel <= state.lastObservedLevel then
        return
    end
    local gainedLevels = newLevel - state.lastObservedLevel
    local newUniqueLevels = math.max(0, newLevel - state.highestLevelReached)
    local dupedLevels = gainedLevels - newUniqueLevels
    if dupedLevels > 0 then
        hero:SetAbilityPoints(math.max(
            0,
            hero:GetAbilityPoints() - dupedLevels
        ))
    end
    if newLevel > state.highestLevelReached then
        state.highestLevelReached = newLevel
    end
    state.lastObservedLevel = newLevel
    self.eventBus:emit("hero_leveled_up", {playerId = playerId, hero = hero, newLevel = newLevel, newUniqueLevels = newUniqueLevels})
    for ____, milestone in ipairs(EVO_CONSTANTS.FORTIFICATION_LEVELS) do
        if newLevel >= milestone and state.highestRewardedLevel < milestone then
            state.highestRewardedLevel = milestone
            self:grantFortificationCharge(playerId, 1, milestone)
        end
    end
end
function LevelingManager.prototype.getOrCreateState(self, playerId)
    local state = self.playerStates:get(playerId)
    if not state then
        state = {highestLevelReached = 1, lastObservedLevel = 1, highestRewardedLevel = 1, fortificationCharges = 0}
        self.playerStates:set(playerId, state)
    end
    return state
end
function LevelingManager.prototype.syncPlayerCharges(self, playerId, charges)
    local key = tostring(playerId)
    local ____temp_0 = CustomNetTables:GetTableValue("player_evo", key)
    if ____temp_0 == nil then
        ____temp_0 = {}
    end
    local existing = ____temp_0
    existing.fortification_charges = charges
    CustomNetTables:SetTableValue("player_evo", key, existing)
end
return ____exports
