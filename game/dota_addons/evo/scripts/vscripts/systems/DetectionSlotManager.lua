local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local Set = ____lualib.Set
local __TS__Iterator = ____lualib.__TS__Iterator
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["10"] = 2,["11"] = 2,["12"] = 29,["13"] = 29,["14"] = 29,["15"] = 32,["16"] = 32,["17"] = 30,["18"] = 32,["19"] = 34,["20"] = 35,["21"] = 35,["22"] = 35,["23"] = 36,["24"] = 37,["26"] = 35,["27"] = 35,["28"] = 35,["29"] = 41,["30"] = 41,["31"] = 41,["32"] = 42,["33"] = 43,["34"] = 44,["35"] = 45,["36"] = 46,["38"] = 48,["40"] = 41,["41"] = 41,["42"] = 41,["43"] = 52,["44"] = 52,["45"] = 52,["46"] = 52,["47"] = 52,["48"] = 53,["49"] = 53,["50"] = 53,["51"] = 53,["52"] = 53,["53"] = 55,["54"] = 55,["55"] = 55,["56"] = 55,["57"] = 55,["58"] = 56,["59"] = 55,["60"] = 55,["61"] = 59,["62"] = 59,["63"] = 59,["64"] = 60,["65"] = 59,["66"] = 59,["67"] = 62,["68"] = 62,["69"] = 62,["70"] = 63,["71"] = 62,["72"] = 62,["73"] = 65,["74"] = 65,["75"] = 65,["76"] = 66,["77"] = 65,["78"] = 65,["79"] = 69,["80"] = 69,["81"] = 71,["83"] = 72,["84"] = 72,["85"] = 73,["86"] = 74,["87"] = 75,["89"] = 72,["92"] = 78,["93"] = 69,["94"] = 69,["95"] = 69,["96"] = 34,["97"] = 84,["98"] = 85,["99"] = 86,["100"] = 87,["101"] = 87,["102"] = 87,["103"] = 87,["104"] = 87,["105"] = 87,["106"] = 87,["107"] = 87,["108"] = 87,["109"] = 96,["111"] = 98,["112"] = 84,["113"] = 101,["114"] = 102,["115"] = 101,["116"] = 105,["117"] = 106,["120"] = 107,["121"] = 108,["122"] = 108,["123"] = 110,["124"] = 111,["125"] = 112,["126"] = 108,["127"] = 108,["128"] = 108,["129"] = 105,["130"] = 118,["131"] = 119,["134"] = 120,["135"] = 121,["138"] = 123,["139"] = 124,["140"] = 125,["141"] = 126,["142"] = 128,["143"] = 129,["144"] = 130,["145"] = 131,["148"] = 135,["152"] = 137,["153"] = 137,["155"] = 138,["156"] = 139,["157"] = 139,["159"] = 140,["160"] = 140,["162"] = 142,["163"] = 143,["165"] = 146,["166"] = 147,["168"] = 150,["169"] = 151,["170"] = 152,["171"] = 153,["172"] = 154,["173"] = 155,["175"] = 157,["176"] = 158,["177"] = 162,["178"] = 165,["179"] = 166,["180"] = 167,["181"] = 168,["183"] = 170,["184"] = 171,["185"] = 172,["189"] = 137,["192"] = 176,["193"] = 177,["195"] = 118,["196"] = 181,["197"] = 182,["198"] = 183,["201"] = 185,["202"] = 186,["205"] = 187,["208"] = 189,["209"] = 190,["212"] = 192,["213"] = 193,["214"] = 194,["215"] = 195,["216"] = 196,["220"] = 201,["221"] = 202,["222"] = 203,["223"] = 205,["224"] = 213,["225"] = 217,["226"] = 218,["227"] = 219,["228"] = 220,["229"] = 221,["230"] = 222,["231"] = 223,["233"] = 225,["236"] = 228,["237"] = 230,["238"] = 231,["239"] = 231,["240"] = 231,["241"] = 231,["242"] = 231,["243"] = 231,["244"] = 231,["245"] = 231,["246"] = 231,["247"] = 243,["248"] = 244,["249"] = 245,["250"] = 181,["251"] = 248,["252"] = 249,["253"] = 250,["256"] = 251,["259"] = 253,["260"] = 254,["263"] = 256,["264"] = 257,["267"] = 259,["268"] = 260,["269"] = 261,["270"] = 262,["271"] = 263,["275"] = 268,["276"] = 269,["277"] = 270,["278"] = 271,["279"] = 273,["280"] = 274,["281"] = 275,["282"] = 276,["284"] = 278,["285"] = 248,["286"] = 281,["287"] = 282,["288"] = 283,["291"] = 285,["292"] = 286,["295"] = 288,["296"] = 289,["299"] = 291,["300"] = 292,["301"] = 293,["302"] = 294,["303"] = 296,["304"] = 298,["305"] = 299,["306"] = 304,["307"] = 305,["308"] = 306,["309"] = 307,["310"] = 308,["312"] = 310,["314"] = 311,["315"] = 311,["316"] = 312,["317"] = 313,["320"] = 311,["323"] = 317,["324"] = 318,["326"] = 320,["327"] = 320,["328"] = 320,["329"] = 320,["330"] = 321,["333"] = 325,["334"] = 326,["335"] = 281,["336"] = 329,["337"] = 330,["338"] = 331,["341"] = 332,["344"] = 333,["347"] = 335,["348"] = 336,["351"] = 338,["352"] = 339,["355"] = 341,["356"] = 343,["357"] = 343,["358"] = 343,["359"] = 343,["360"] = 345,["361"] = 345,["362"] = 346,["364"] = 347,["366"] = 344,["367"] = 348,["368"] = 349,["369"] = 350,["371"] = 352,["372"] = 354,["373"] = 355,["374"] = 356,["375"] = 357,["376"] = 358,["377"] = 359,["378"] = 329,["379"] = 362,["380"] = 363,["381"] = 364,["384"] = 365,["387"] = 367,["388"] = 368,["391"] = 370,["392"] = 371,["393"] = 372,["394"] = 373,["395"] = 362,["396"] = 376,["397"] = 377,["400"] = 378,["401"] = 379,["404"] = 381,["405"] = 382,["406"] = 383,["407"] = 376,["408"] = 386,["409"] = 387,["412"] = 388,["413"] = 389,["415"] = 386,["416"] = 393,["417"] = 394,["418"] = 395,["419"] = 395,["420"] = 395,["421"] = 398,["422"] = 398,["423"] = 398,["424"] = 398,["425"] = 398,["426"] = 398,["427"] = 395,["428"] = 395,["429"] = 393});
local ____exports = {}
local ____game_constants = require("data.game_constants")
local EVO_CONSTANTS = ____game_constants.EVO_CONSTANTS
____exports.DetectionSlotManager = __TS__Class()
local DetectionSlotManager = ____exports.DetectionSlotManager
DetectionSlotManager.name = "DetectionSlotManager"
function DetectionSlotManager.prototype.____constructor(self, eventBus)
    self.eventBus = eventBus
    self.playerStates = __TS__New(Map)
end
function DetectionSlotManager.prototype.init(self)
    ListenToGameEvent(
        "dota_item_purchased",
        function(event)
            if event.itemname == "item_gem" then
                self:scheduleAbsorb(event.PlayerID)
            end
        end,
        nil
    )
    ListenToGameEvent(
        "dota_item_picked_up",
        function(event)
            if event.itemname == "item_gem" then
                local state = self.playerStates:get(event.PlayerID)
                if state then
                    state.ejectedItemIds:clear()
                    state.ejectIgnoreUntil = 0
                end
                self:scheduleAbsorb(event.PlayerID)
            end
        end,
        nil
    )
    ListenToGameEvent(
        "entity_killed",
        function(event) return self:onEntityKilled(event) end,
        nil
    )
    ListenToGameEvent(
        "npc_spawned",
        function(event) return self:onNpcSpawned(event) end,
        nil
    )
    self.eventBus:on(
        "body_morphed",
        function(____, ____bindingPattern0)
            local playerId
            playerId = ____bindingPattern0.playerId
            self:onBodyMorphed(playerId)
        end
    )
    CustomGameEventManager:RegisterListener(
        "evo_detection_slot_use",
        function(_, event)
            self:onUse(event)
        end
    )
    CustomGameEventManager:RegisterListener(
        "evo_detection_slot_eject",
        function(_, event)
            self:onEject(event)
        end
    )
    CustomGameEventManager:RegisterListener(
        "evo_detection_slot_upgrade",
        function(_, event)
            self:onUpgrade(event)
        end
    )
    GameRules:GetGameModeEntity():SetContextThink(
        "EvoDetectionSlotSync",
        function()
            do
                local i = 0
                while i < DOTA_MAX_TEAM_PLAYERS do
                    local pid = i
                    if PlayerResource:IsValidPlayerID(pid) then
                        self:absorbDetectionItems(pid)
                    end
                    i = i + 1
                end
            end
            return 0.35
        end,
        0.35
    )
end
function DetectionSlotManager.prototype.getOrCreateState(self, playerId)
    local state = self.playerStates:get(playerId)
    if not state then
        state = {
            itemType = "NONE",
            charges = 0,
            cooldownEndTime = 0,
            cooldownDuration = 0,
            isPermanent = false,
            ejectIgnoreUntil = 0,
            ejectedItemIds = __TS__New(Set)
        }
        self.playerStates:set(playerId, state)
    end
    return state
end
function DetectionSlotManager.prototype.nowTime(self)
    return GameRules:GetDOTATime(false, true)
end
function DetectionSlotManager.prototype.scheduleAbsorb(self, playerId)
    if not PlayerResource:IsValidPlayerID(playerId) then
        return
    end
    self:absorbDetectionItems(playerId)
    GameRules:GetGameModeEntity():SetContextThink(
        DoUniqueString("EvoDetectAbsorb_" .. tostring(playerId)),
        function()
            self:absorbDetectionItems(playerId)
            return nil
        end,
        0.03
    )
end
function DetectionSlotManager.prototype.absorbDetectionItems(self, playerId)
    if not PlayerResource:IsValidPlayerID(playerId) then
        return
    end
    local hero = PlayerResource:GetSelectedHeroEntity(playerId)
    if not hero or hero:IsNull() or not IsValidEntity(hero) or not hero:IsRealHero() then
        return
    end
    local state = self:getOrCreateState(playerId)
    local now = self:nowTime()
    local maxSlot = hero:IsInRangeOfShop(0, true) and 14 or 8
    local changed = false
    for ____, entIdx in __TS__Iterator(state.ejectedItemIds) do
        local ent = EntIndexToHScript(entIdx)
        if not ent or ent:IsNull() or not IsValidEntity(ent) then
            state.ejectedItemIds:delete(entIdx)
        end
    end
    if state.itemType ~= "NONE" then
        return
    end
    do
        local slot = 0
        while slot <= maxSlot do
            do
                local item = hero:GetItemInSlot(slot)
                if not item or item:IsNull() or not IsValidEntity(item) then
                    goto __continue31
                end
                if item:GetAbilityName() ~= "item_gem" then
                    goto __continue31
                end
                if state.ejectedItemIds:has(item:entindex()) then
                    goto __continue31
                end
                if now < state.ejectIgnoreUntil then
                    goto __continue31
                end
                state.itemType = "item_gem"
                state.charges = 1
                local rem = item:GetCooldownTimeRemaining()
                if rem > 0 then
                    state.cooldownEndTime = math.max(state.cooldownEndTime, now + rem)
                    state.cooldownDuration = math.max(state.cooldownDuration, rem)
                end
                local purchaser = item:GetPurchaser()
                local purchaserPid = purchaser and not purchaser:IsNull() and IsValidEntity(purchaser) and purchaser:GetPlayerOwnerID() or playerId
                state.gemPurchaserId = PlayerResource:IsValidPlayerID(purchaserPid) and purchaserPid or playerId
                self:ensureGemAura(hero, state)
                local player = PlayerResource:GetPlayer(playerId)
                if player and not player:IsNull() then
                    EmitSoundOnClient("Item.PickUpGemShop", player)
                end
                hero:TakeItem(item)
                UTIL_Remove(item)
                changed = true
                break
            end
            ::__continue31::
            slot = slot + 1
        end
    end
    if changed then
        self:syncPlayer(playerId)
    end
end
function DetectionSlotManager.prototype.onUse(self, event)
    local playerId = event.PlayerID
    if not PlayerResource:IsValidPlayerID(playerId) then
        return
    end
    local hero = PlayerResource:GetSelectedHeroEntity(playerId)
    if not hero or hero:IsNull() or not IsValidEntity(hero) or not hero:IsAlive() then
        return
    end
    if hero:IsStunned() or hero:IsHexed() or hero:IsMuted() or hero:IsOutOfGame() then
        return
    end
    local state = self:getOrCreateState(playerId)
    if state.itemType ~= "item_gem" or state.charges <= 0 then
        return
    end
    local now = self:nowTime()
    if now < state.cooldownEndTime then
        local player = PlayerResource:GetPlayer(playerId)
        if player and not player:IsNull() then
            EmitSoundOnClient("General.CastFail_AbilityInCooldown", player)
        end
        return
    end
    local heroPos = hero:GetAbsOrigin()
    local targetPos = heroPos
    local hasTarget = event.has_target == true or event.has_target == 1
    if hasTarget and type(event.target_x) == "number" and type(event.target_y) == "number" and event.target_x == event.target_x and event.target_y == event.target_y and math.abs(event.target_x) < 100000 and math.abs(event.target_y) < 100000 then
        local z = type(event.target_z) == "number" and event.target_z == event.target_z and event.target_z or heroPos.z
        local rawTarget = Vector(event.target_x, event.target_y, z)
        local delta = rawTarget:__sub(heroPos)
        local flat = Vector(delta.x, delta.y, 0)
        local dist = flat:Length2D()
        local maxRange = EVO_CONSTANTS.DETECTION_GEM_ACTIVE_CAST_RANGE
        if dist > maxRange and dist > 0 then
            targetPos = heroPos:__add(flat:Normalized():__mul(maxRange))
        else
            targetPos = rawTarget
        end
    end
    targetPos = GetGroundPosition(targetPos, hero)
    EmitSoundOnLocationWithCaster(targetPos, "Item.PickUpGemShop", hero)
    CreateModifierThinker(
        hero,
        nil,
        "modifier_evo_detection_gem_reveal",
        {duration = EVO_CONSTANTS.DETECTION_GEM_ACTIVE_DURATION, radius = EVO_CONSTANTS.DETECTION_GEM_ACTIVE_RADIUS},
        targetPos,
        hero:GetTeamNumber(),
        false
    )
    state.cooldownDuration = EVO_CONSTANTS.DETECTION_GEM_ACTIVE_COOLDOWN
    state.cooldownEndTime = now + EVO_CONSTANTS.DETECTION_GEM_ACTIVE_COOLDOWN
    self:syncPlayer(playerId)
end
function DetectionSlotManager.prototype.onUpgrade(self, event)
    local playerId = event.PlayerID
    if not PlayerResource:IsValidPlayerID(playerId) then
        return
    end
    if GameRules:State_Get() >= 11 then
        return
    end
    local hero = PlayerResource:GetSelectedHeroEntity(playerId)
    if not hero or hero:IsNull() or not IsValidEntity(hero) or not hero:IsAlive() then
        return
    end
    local state = self:getOrCreateState(playerId)
    if state.itemType ~= "item_gem" or state.isPermanent then
        return
    end
    local cost = EVO_CONSTANTS.DETECTION_GEM_PERMANENT_COST
    if PlayerResource:GetGold(playerId) < cost then
        local player = PlayerResource:GetPlayer(playerId)
        if player and not player:IsNull() then
            EmitSoundOnClient("General.NoGold", player)
        end
        return
    end
    hero:SpendGold(cost, 4)
    state.isPermanent = true
    state.gemPurchaserId = playerId
    self:ensureGemAura(hero, state)
    local player = PlayerResource:GetPlayer(playerId)
    if player and not player:IsNull() then
        EmitSoundOnClient("General.Buy", player)
        EmitSoundOnClient("Item.PickUpGemShop", player)
    end
    self:syncPlayer(playerId)
end
function DetectionSlotManager.prototype.onEject(self, event)
    local playerId = event.PlayerID
    if not PlayerResource:IsValidPlayerID(playerId) then
        return
    end
    local hero = PlayerResource:GetSelectedHeroEntity(playerId)
    if not hero or hero:IsNull() or not IsValidEntity(hero) or not hero:IsAlive() then
        return
    end
    local state = self:getOrCreateState(playerId)
    if state.itemType ~= "item_gem" or state.isPermanent then
        return
    end
    local now = self:nowTime()
    state.ejectIgnoreUntil = now + 1.5
    state.itemType = "NONE"
    state.charges = 0
    hero:RemoveModifierByName("modifier_evo_detection_gem_aura")
    local ownerPlayer = PlayerResource:GetPlayer(playerId)
    local ownerHero = state.gemPurchaserId ~= nil and PlayerResource:IsValidPlayerID(state.gemPurchaserId) and (PlayerResource:GetSelectedHeroEntity(state.gemPurchaserId) or hero) or hero
    local item = CreateItem("item_gem", ownerPlayer, ownerHero)
    if item and not item:IsNull() and IsValidEntity(item) then
        state.ejectedItemIds:add(item:entindex())
        if now < state.cooldownEndTime then
            item:StartCooldown(state.cooldownEndTime - now)
        end
        local hasFreeSlot = false
        do
            local slot = 0
            while slot <= 8 do
                if not hero:GetItemInSlot(slot) then
                    hasFreeSlot = true
                    break
                end
                slot = slot + 1
            end
        end
        if hasFreeSlot then
            hero:AddItem(item)
        else
            local dropPos = GetGroundPosition(
                hero:GetAbsOrigin(),
                hero
            )
            CreateItemOnPositionSync(dropPos, item)
        end
    end
    state.gemPurchaserId = nil
    self:syncPlayer(playerId)
end
function DetectionSlotManager.prototype.onEntityKilled(self, event)
    local victim = EntIndexToHScript(event.entindex_killed)
    if not victim or victim:IsNull() or not IsValidEntity(victim) or not victim:IsBaseNPC() then
        return
    end
    if not victim:IsRealHero() then
        return
    end
    if victim:IsReincarnating() then
        return
    end
    local playerId = victim:GetPlayerOwnerID()
    if not PlayerResource:IsValidPlayerID(playerId) then
        return
    end
    local state = self.playerStates:get(playerId)
    if not state or state.itemType ~= "item_gem" or state.isPermanent then
        return
    end
    victim:RemoveModifierByName("modifier_evo_detection_gem_aura")
    local dropPos = GetGroundPosition(
        victim:GetAbsOrigin(),
        victim
    )
    local ____temp_0
    if state.gemPurchaserId ~= nil and PlayerResource:IsValidPlayerID(state.gemPurchaserId) then
        ____temp_0 = PlayerResource:GetSelectedHeroEntity(state.gemPurchaserId)
    else
        ____temp_0 = nil
    end
    local purchaserHero = ____temp_0
    local dropped = CreateItem("item_gem", nil, purchaserHero)
    if dropped and not dropped:IsNull() and IsValidEntity(dropped) then
        CreateItemOnPositionSync(dropPos, dropped)
    end
    EmitSoundOnLocationWithCaster(dropPos, "Item.DropGemWorld", victim)
    state.itemType = "NONE"
    state.charges = 0
    state.gemPurchaserId = nil
    state.ejectIgnoreUntil = 0
    state.ejectedItemIds:clear()
    self:syncPlayer(playerId)
end
function DetectionSlotManager.prototype.onNpcSpawned(self, event)
    local unit = EntIndexToHScript(event.entindex)
    if not unit or unit:IsNull() or not IsValidEntity(unit) or not unit:IsBaseNPC() then
        return
    end
    if not unit:IsRealHero() then
        return
    end
    local playerId = unit:GetPlayerOwnerID()
    if not PlayerResource:IsValidPlayerID(playerId) then
        return
    end
    local state = self:getOrCreateState(playerId)
    self:ensureGemAura(unit, state)
    self:syncPlayer(playerId)
    self:scheduleAbsorb(playerId)
end
function DetectionSlotManager.prototype.onBodyMorphed(self, playerId)
    if not PlayerResource:IsValidPlayerID(playerId) then
        return
    end
    local hero = PlayerResource:GetSelectedHeroEntity(playerId)
    if not hero or hero:IsNull() or not IsValidEntity(hero) then
        return
    end
    local state = self:getOrCreateState(playerId)
    self:ensureGemAura(hero, state)
    self:syncPlayer(playerId)
end
function DetectionSlotManager.prototype.ensureGemAura(self, hero, state)
    if state.itemType ~= "item_gem" then
        return
    end
    if not hero:HasModifier("modifier_evo_detection_gem_aura") then
        hero:AddNewModifier(hero, nil, "modifier_evo_detection_gem_aura", {})
    end
end
function DetectionSlotManager.prototype.syncPlayer(self, playerId)
    local state = self:getOrCreateState(playerId)
    CustomNetTables:SetTableValue(
        "detection_slot",
        tostring(playerId),
        {
            item_type = state.itemType,
            charges = state.charges,
            cooldown_end = state.cooldownEndTime,
            cooldown_duration = state.cooldownDuration,
            is_permanent = state.isPermanent and 1 or 0
        }
    )
end
return ____exports
