local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["8"] = 2,["9"] = 2,["10"] = 28,["11"] = 28,["12"] = 28,["13"] = 31,["14"] = 31,["15"] = 29,["16"] = 31,["17"] = 33,["18"] = 34,["19"] = 34,["20"] = 34,["21"] = 35,["22"] = 36,["24"] = 34,["25"] = 34,["26"] = 34,["27"] = 40,["28"] = 40,["29"] = 40,["30"] = 41,["31"] = 42,["33"] = 40,["34"] = 40,["35"] = 40,["36"] = 46,["37"] = 46,["38"] = 46,["39"] = 46,["40"] = 46,["41"] = 47,["42"] = 47,["43"] = 47,["44"] = 47,["45"] = 47,["46"] = 49,["47"] = 49,["48"] = 49,["49"] = 49,["50"] = 49,["51"] = 50,["52"] = 49,["53"] = 49,["54"] = 53,["55"] = 53,["56"] = 53,["57"] = 54,["58"] = 53,["59"] = 53,["60"] = 56,["61"] = 56,["62"] = 56,["63"] = 57,["64"] = 56,["65"] = 56,["66"] = 33,["67"] = 61,["68"] = 62,["69"] = 63,["70"] = 64,["71"] = 64,["72"] = 64,["73"] = 64,["74"] = 64,["75"] = 64,["76"] = 64,["77"] = 71,["79"] = 73,["80"] = 61,["81"] = 76,["82"] = 77,["83"] = 76,["84"] = 80,["85"] = 81,["88"] = 82,["89"] = 83,["90"] = 83,["91"] = 85,["92"] = 86,["93"] = 87,["94"] = 83,["95"] = 83,["96"] = 83,["97"] = 80,["98"] = 93,["99"] = 94,["102"] = 95,["103"] = 96,["106"] = 98,["107"] = 99,["108"] = 100,["109"] = 101,["111"] = 103,["112"] = 103,["114"] = 104,["115"] = 105,["116"] = 105,["118"] = 106,["119"] = 107,["120"] = 107,["122"] = 109,["123"] = 110,["125"] = 113,["126"] = 114,["127"] = 115,["128"] = 115,["129"] = 115,["130"] = 115,["131"] = 116,["132"] = 117,["133"] = 118,["134"] = 119,["136"] = 121,["137"] = 122,["138"] = 123,["139"] = 127,["140"] = 130,["141"] = 131,["142"] = 132,["143"] = 133,["146"] = 136,["147"] = 137,["148"] = 138,["149"] = 139,["150"] = 140,["151"] = 140,["152"] = 140,["153"] = 140,["154"] = 141,["155"] = 142,["156"] = 143,["160"] = 103,["163"] = 147,["164"] = 148,["166"] = 93,["167"] = 152,["168"] = 153,["169"] = 154,["172"] = 156,["173"] = 157,["176"] = 158,["179"] = 160,["180"] = 161,["183"] = 163,["184"] = 164,["185"] = 165,["186"] = 166,["187"] = 167,["191"] = 172,["192"] = 173,["193"] = 174,["194"] = 174,["195"] = 174,["196"] = 174,["197"] = 174,["198"] = 174,["199"] = 174,["200"] = 174,["201"] = 174,["202"] = 186,["203"] = 187,["204"] = 188,["205"] = 189,["206"] = 190,["207"] = 191,["209"] = 193,["212"] = 197,["213"] = 198,["214"] = 199,["215"] = 201,["216"] = 209,["217"] = 213,["218"] = 214,["219"] = 215,["220"] = 216,["221"] = 217,["222"] = 218,["223"] = 219,["225"] = 221,["228"] = 224,["229"] = 226,["230"] = 227,["231"] = 227,["232"] = 227,["233"] = 227,["234"] = 227,["235"] = 227,["236"] = 227,["237"] = 227,["238"] = 227,["239"] = 239,["240"] = 240,["241"] = 241,["242"] = 152,["243"] = 244,["244"] = 245,["245"] = 246,["248"] = 248,["249"] = 249,["252"] = 251,["253"] = 252,["256"] = 254,["257"] = 255,["258"] = 256,["259"] = 258,["260"] = 259,["261"] = 260,["262"] = 261,["263"] = 263,["264"] = 264,["266"] = 267,["267"] = 268,["268"] = 275,["269"] = 276,["270"] = 277,["271"] = 278,["273"] = 280,["274"] = 281,["276"] = 283,["278"] = 284,["279"] = 284,["280"] = 285,["281"] = 286,["284"] = 284,["287"] = 290,["288"] = 291,["290"] = 293,["291"] = 293,["292"] = 293,["293"] = 293,["296"] = 297,["297"] = 298,["298"] = 244,["299"] = 301,["300"] = 302,["301"] = 303,["304"] = 304,["307"] = 305,["310"] = 307,["311"] = 308,["314"] = 310,["315"] = 311,["318"] = 313,["319"] = 316,["320"] = 316,["321"] = 317,["323"] = 318,["325"] = 315,["326"] = 319,["327"] = 320,["328"] = 321,["329"] = 321,["330"] = 321,["331"] = 321,["333"] = 323,["334"] = 323,["335"] = 323,["336"] = 323,["337"] = 323,["338"] = 325,["339"] = 326,["340"] = 327,["341"] = 328,["342"] = 301,["343"] = 331,["344"] = 332,["345"] = 333,["348"] = 334,["351"] = 336,["352"] = 337,["355"] = 339,["356"] = 340,["357"] = 341,["358"] = 342,["359"] = 331,["360"] = 345,["361"] = 346,["364"] = 347,["365"] = 348,["368"] = 350,["369"] = 351,["370"] = 352,["371"] = 345,["372"] = 355,["373"] = 356,["376"] = 357,["377"] = 358,["379"] = 355,["380"] = 362,["381"] = 363,["382"] = 364,["383"] = 364,["384"] = 364,["385"] = 364,["386"] = 364,["387"] = 362});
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
            if event.itemname == "item_dust" or event.itemname == "item_gem" then
                self:scheduleAbsorb(event.PlayerID)
            end
        end,
        nil
    )
    ListenToGameEvent(
        "dota_item_picked_up",
        function(event)
            if event.itemname == "item_dust" or event.itemname == "item_gem" then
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
end
function DetectionSlotManager.prototype.getOrCreateState(self, playerId)
    local state = self.playerStates:get(playerId)
    if not state then
        state = {
            itemType = "NONE",
            charges = 0,
            cooldownEndTime = 0,
            cooldownDuration = 0,
            ejectIgnoreUntil = 0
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
    do
        local slot = 0
        while slot <= maxSlot do
            do
                local item = hero:GetItemInSlot(slot)
                if not item or item:IsNull() or not IsValidEntity(item) then
                    goto __continue22
                end
                local name = item:GetAbilityName()
                if name ~= "item_dust" and name ~= "item_gem" then
                    goto __continue22
                end
                if now < state.ejectIgnoreUntil and name == state.ejectIgnoreType then
                    goto __continue22
                end
                if state.itemType == "NONE" then
                    state.itemType = name
                    state.charges = name == "item_dust" and math.max(
                        1,
                        item:GetCurrentCharges()
                    ) or 1
                    local rem = item:GetCooldownTimeRemaining()
                    if rem > 0 then
                        state.cooldownEndTime = math.max(state.cooldownEndTime, now + rem)
                        state.cooldownDuration = math.max(state.cooldownDuration, rem)
                    end
                    if name == "item_gem" then
                        local purchaser = item:GetPurchaser()
                        local purchaserPid = purchaser and not purchaser:IsNull() and IsValidEntity(purchaser) and purchaser:GetPlayerOwnerID() or playerId
                        state.gemPurchaserId = PlayerResource:IsValidPlayerID(purchaserPid) and purchaserPid or playerId
                        self:ensureGemAura(hero, state)
                        local player = PlayerResource:GetPlayer(playerId)
                        if player and not player:IsNull() then
                            EmitSoundOnClient("Item.PickUpGemShop", player)
                        end
                    end
                    hero:TakeItem(item)
                    UTIL_Remove(item)
                    changed = true
                elseif state.itemType == "item_dust" and name == "item_dust" then
                    state.charges = state.charges + math.max(
                        1,
                        item:GetCurrentCharges()
                    )
                    hero:TakeItem(item)
                    UTIL_Remove(item)
                    changed = true
                end
            end
            ::__continue22::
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
    if state.itemType == "NONE" or state.charges <= 0 then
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
    if state.itemType == "item_dust" then
        hero:EmitSound("DOTA_Item.DustOfAppearance.Activate")
        CreateModifierThinker(
            hero,
            nil,
            "modifier_evo_detection_dust_cloud",
            {duration = EVO_CONSTANTS.DETECTION_DUST_CLOUD_DURATION, radius = EVO_CONSTANTS.DETECTION_DUST_RADIUS},
            hero:GetAbsOrigin(),
            hero:GetTeamNumber(),
            false
        )
        state.charges = state.charges - 1
        state.cooldownDuration = EVO_CONSTANTS.DETECTION_DUST_COOLDOWN
        state.cooldownEndTime = now + EVO_CONSTANTS.DETECTION_DUST_COOLDOWN
        if state.charges <= 0 then
            state.itemType = "NONE"
            state.charges = 0
        end
        self:syncPlayer(playerId)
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
    if state.itemType == "NONE" then
        return
    end
    local ejectedType = state.itemType
    local ejectedCharges = state.charges
    local now = self:nowTime()
    state.ejectIgnoreType = ejectedType
    state.ejectIgnoreUntil = now + 1.5
    state.itemType = "NONE"
    state.charges = 0
    if ejectedType == "item_gem" then
        hero:RemoveModifierByName("modifier_evo_detection_gem_aura")
    end
    local ownerPlayer = PlayerResource:GetPlayer(playerId)
    local ownerHero = ejectedType == "item_gem" and state.gemPurchaserId ~= nil and PlayerResource:IsValidPlayerID(state.gemPurchaserId) and (PlayerResource:GetSelectedHeroEntity(state.gemPurchaserId) or hero) or hero
    local item = CreateItem(ejectedType, ownerPlayer, ownerHero)
    if item and not item:IsNull() and IsValidEntity(item) then
        if ejectedType == "item_dust" then
            item:SetCurrentCharges(math.max(1, ejectedCharges))
        end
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
            CreateItemOnPositionSync(
                hero:GetAbsOrigin(),
                item
            )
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
    if not state or state.itemType ~= "item_gem" then
        return
    end
    victim:RemoveModifierByName("modifier_evo_detection_gem_aura")
    local ____temp_0
    if state.gemPurchaserId ~= nil and PlayerResource:IsValidPlayerID(state.gemPurchaserId) then
        ____temp_0 = PlayerResource:GetSelectedHeroEntity(state.gemPurchaserId)
    else
        ____temp_0 = nil
    end
    local purchaserHero = ____temp_0
    local dropped = CreateItem("item_gem", nil, purchaserHero)
    if dropped and not dropped:IsNull() and IsValidEntity(dropped) then
        CreateItemOnPositionSync(
            victim:GetAbsOrigin(),
            dropped
        )
    end
    EmitSoundOnLocationWithCaster(
        victim:GetAbsOrigin(),
        "Item.DropGemWorld",
        victim
    )
    state.itemType = "NONE"
    state.charges = 0
    state.gemPurchaserId = nil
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
        {item_type = state.itemType, charges = state.charges, cooldown_end = state.cooldownEndTime, cooldown_duration = state.cooldownDuration}
    )
end
return ____exports
