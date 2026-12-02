local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local Set = ____lualib.Set
local __TS__Iterator = ____lualib.__TS__Iterator
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["10"] = 2,["11"] = 2,["12"] = 29,["13"] = 29,["14"] = 29,["15"] = 32,["16"] = 32,["17"] = 30,["18"] = 32,["19"] = 34,["20"] = 35,["21"] = 35,["22"] = 35,["23"] = 36,["24"] = 37,["26"] = 35,["27"] = 35,["28"] = 35,["29"] = 41,["30"] = 41,["31"] = 41,["32"] = 42,["33"] = 43,["34"] = 44,["35"] = 45,["37"] = 47,["39"] = 41,["40"] = 41,["41"] = 41,["42"] = 51,["43"] = 51,["44"] = 51,["45"] = 51,["46"] = 51,["47"] = 52,["48"] = 52,["49"] = 52,["50"] = 52,["51"] = 52,["52"] = 54,["53"] = 54,["54"] = 54,["55"] = 54,["56"] = 54,["57"] = 55,["58"] = 54,["59"] = 54,["60"] = 58,["61"] = 58,["62"] = 58,["63"] = 59,["64"] = 58,["65"] = 58,["66"] = 61,["67"] = 61,["68"] = 61,["69"] = 62,["70"] = 61,["71"] = 61,["72"] = 65,["73"] = 65,["74"] = 67,["76"] = 68,["77"] = 68,["78"] = 69,["79"] = 70,["80"] = 71,["82"] = 68,["85"] = 74,["86"] = 65,["87"] = 65,["88"] = 65,["89"] = 34,["90"] = 80,["91"] = 81,["92"] = 82,["93"] = 83,["94"] = 83,["95"] = 83,["96"] = 83,["97"] = 83,["98"] = 83,["99"] = 83,["100"] = 83,["101"] = 91,["103"] = 93,["104"] = 80,["105"] = 96,["106"] = 97,["107"] = 96,["108"] = 100,["109"] = 101,["112"] = 102,["113"] = 103,["114"] = 103,["115"] = 105,["116"] = 106,["117"] = 107,["118"] = 103,["119"] = 103,["120"] = 103,["121"] = 100,["122"] = 113,["123"] = 114,["126"] = 115,["127"] = 116,["130"] = 118,["131"] = 119,["132"] = 120,["133"] = 121,["134"] = 123,["135"] = 124,["136"] = 125,["137"] = 126,["141"] = 130,["142"] = 130,["144"] = 131,["145"] = 132,["146"] = 132,["148"] = 133,["149"] = 134,["150"] = 134,["152"] = 136,["153"] = 137,["155"] = 140,["156"] = 141,["158"] = 144,["159"] = 145,["160"] = 146,["161"] = 146,["162"] = 146,["163"] = 146,["164"] = 147,["165"] = 148,["166"] = 149,["167"] = 150,["169"] = 152,["170"] = 153,["171"] = 154,["172"] = 158,["173"] = 161,["174"] = 162,["175"] = 163,["176"] = 164,["179"] = 167,["180"] = 168,["181"] = 169,["182"] = 170,["183"] = 171,["184"] = 171,["185"] = 171,["186"] = 171,["187"] = 172,["188"] = 173,["189"] = 174,["193"] = 130,["196"] = 178,["197"] = 179,["199"] = 113,["200"] = 183,["201"] = 184,["202"] = 185,["205"] = 187,["206"] = 188,["209"] = 189,["212"] = 191,["213"] = 192,["216"] = 194,["217"] = 195,["218"] = 196,["219"] = 197,["220"] = 198,["224"] = 203,["225"] = 204,["226"] = 205,["227"] = 205,["228"] = 205,["229"] = 205,["230"] = 205,["231"] = 205,["232"] = 205,["233"] = 205,["234"] = 205,["235"] = 217,["236"] = 218,["237"] = 219,["238"] = 220,["239"] = 221,["240"] = 222,["242"] = 224,["245"] = 228,["246"] = 229,["247"] = 230,["248"] = 232,["249"] = 240,["250"] = 244,["251"] = 245,["252"] = 246,["253"] = 247,["254"] = 248,["255"] = 249,["256"] = 250,["258"] = 252,["261"] = 255,["262"] = 257,["263"] = 258,["264"] = 258,["265"] = 258,["266"] = 258,["267"] = 258,["268"] = 258,["269"] = 258,["270"] = 258,["271"] = 258,["272"] = 270,["273"] = 271,["274"] = 272,["275"] = 183,["276"] = 275,["277"] = 276,["278"] = 277,["281"] = 279,["282"] = 280,["285"] = 282,["286"] = 283,["289"] = 285,["290"] = 286,["291"] = 287,["292"] = 289,["293"] = 290,["294"] = 291,["295"] = 292,["296"] = 294,["297"] = 295,["299"] = 298,["300"] = 299,["301"] = 306,["302"] = 307,["303"] = 308,["304"] = 309,["305"] = 310,["307"] = 312,["308"] = 313,["310"] = 315,["312"] = 316,["313"] = 316,["314"] = 317,["315"] = 318,["318"] = 316,["321"] = 322,["322"] = 323,["324"] = 325,["325"] = 325,["326"] = 325,["327"] = 325,["330"] = 329,["331"] = 330,["332"] = 275,["333"] = 333,["334"] = 334,["335"] = 335,["338"] = 336,["341"] = 337,["344"] = 339,["345"] = 340,["348"] = 342,["349"] = 343,["352"] = 345,["353"] = 348,["354"] = 348,["355"] = 349,["357"] = 350,["359"] = 347,["360"] = 351,["361"] = 352,["362"] = 353,["363"] = 353,["364"] = 353,["365"] = 353,["367"] = 355,["368"] = 355,["369"] = 355,["370"] = 355,["371"] = 355,["372"] = 357,["373"] = 358,["374"] = 359,["375"] = 360,["376"] = 333,["377"] = 363,["378"] = 364,["379"] = 365,["382"] = 366,["385"] = 368,["386"] = 369,["389"] = 371,["390"] = 372,["391"] = 373,["392"] = 374,["393"] = 363,["394"] = 377,["395"] = 378,["398"] = 379,["399"] = 380,["402"] = 382,["403"] = 383,["404"] = 384,["405"] = 377,["406"] = 387,["407"] = 388,["410"] = 389,["411"] = 390,["413"] = 387,["414"] = 394,["415"] = 395,["416"] = 396,["417"] = 396,["418"] = 396,["419"] = 396,["420"] = 396,["421"] = 394});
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
                local state = self.playerStates:get(event.PlayerID)
                if state then
                    state.ejectedItemIds:clear()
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
    do
        local slot = 0
        while slot <= maxSlot do
            do
                local item = hero:GetItemInSlot(slot)
                if not item or item:IsNull() or not IsValidEntity(item) then
                    goto __continue29
                end
                local name = item:GetAbilityName()
                if name ~= "item_dust" and name ~= "item_gem" then
                    goto __continue29
                end
                if state.ejectedItemIds:has(item:entindex()) then
                    goto __continue29
                end
                if now < state.ejectIgnoreUntil and name == state.ejectIgnoreType then
                    goto __continue29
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
            ::__continue29::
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
        state.ejectedItemIds:add(item:entindex())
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
