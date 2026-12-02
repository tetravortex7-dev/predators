local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local Set = ____lualib.Set
local __TS__ArrayMap = ____lualib.__TS__ArrayMap
local __TS__StringStartsWith = ____lualib.__TS__StringStartsWith
local __TS__StringSplit = ____lualib.__TS__StringSplit
local __TS__ArrayIncludes = ____lualib.__TS__ArrayIncludes
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["14"] = 2,["15"] = 2,["16"] = 2,["17"] = 2,["18"] = 2,["19"] = 3,["20"] = 3,["21"] = 4,["22"] = 4,["23"] = 15,["24"] = 16,["25"] = 18,["26"] = 18,["27"] = 18,["28"] = 36,["29"] = 36,["30"] = 37,["31"] = 19,["32"] = 20,["33"] = 21,["34"] = 22,["35"] = 24,["36"] = 25,["37"] = 26,["38"] = 27,["39"] = 28,["40"] = 29,["41"] = 31,["42"] = 32,["43"] = 33,["44"] = 35,["45"] = 40,["46"] = 41,["47"] = 42,["48"] = 44,["49"] = 44,["50"] = 44,["51"] = 44,["52"] = 44,["53"] = 45,["54"] = 45,["55"] = 45,["56"] = 45,["57"] = 45,["58"] = 46,["59"] = 46,["60"] = 46,["61"] = 46,["62"] = 46,["63"] = 48,["64"] = 48,["65"] = 48,["66"] = 49,["67"] = 48,["68"] = 48,["69"] = 52,["70"] = 52,["71"] = 52,["72"] = 53,["73"] = 54,["74"] = 52,["75"] = 52,["76"] = 57,["77"] = 57,["78"] = 57,["79"] = 57,["80"] = 57,["81"] = 57,["82"] = 57,["83"] = 58,["84"] = 59,["86"] = 57,["87"] = 57,["88"] = 40,["89"] = 64,["90"] = 65,["91"] = 66,["92"] = 67,["93"] = 68,["94"] = 69,["96"] = 71,["97"] = 72,["98"] = 73,["99"] = 74,["100"] = 74,["101"] = 74,["102"] = 74,["103"] = 74,["106"] = 64,["107"] = 83,["108"] = 84,["109"] = 84,["111"] = 85,["112"] = 86,["113"] = 83,["114"] = 89,["115"] = 90,["116"] = 91,["118"] = 92,["119"] = 92,["121"] = 93,["122"] = 94,["123"] = 96,["124"] = 97,["125"] = 98,["127"] = 100,["128"] = 101,["129"] = 102,["130"] = 103,["134"] = 106,["135"] = 106,["136"] = 106,["137"] = 106,["138"] = 107,["139"] = 108,["140"] = 108,["141"] = 108,["142"] = 108,["143"] = 110,["144"] = 111,["145"] = 111,["146"] = 111,["147"] = 112,["148"] = 113,["149"] = 114,["150"] = 115,["151"] = 115,["153"] = 116,["154"] = 111,["155"] = 111,["156"] = 89,["157"] = 120,["158"] = 121,["159"] = 121,["161"] = 122,["162"] = 123,["163"] = 124,["165"] = 125,["166"] = 125,["167"] = 126,["169"] = 127,["170"] = 127,["171"] = 128,["172"] = 129,["173"] = 130,["174"] = 131,["175"] = 132,["176"] = 133,["177"] = 134,["178"] = 135,["180"] = 127,["183"] = 125,["186"] = 139,["187"] = 120,["188"] = 142,["189"] = 143,["190"] = 144,["191"] = 148,["192"] = 151,["194"] = 152,["195"] = 152,["197"] = 153,["198"] = 154,["199"] = 154,["201"] = 155,["202"] = 155,["203"] = 155,["204"] = 155,["205"] = 156,["206"] = 157,["207"] = 158,["208"] = 159,["209"] = 159,["214"] = 163,["216"] = 164,["217"] = 164,["219"] = 165,["220"] = 165,["221"] = 165,["222"] = 165,["223"] = 166,["224"] = 167,["225"] = 167,["230"] = 171,["231"] = 172,["233"] = 173,["234"] = 173,["235"] = 174,["236"] = 175,["237"] = 176,["238"] = 176,["239"] = 176,["240"] = 176,["241"] = 175,["242"] = 175,["243"] = 175,["244"] = 179,["245"] = 180,["246"] = 180,["248"] = 173,["252"] = 142,["253"] = 186,["254"] = 187,["255"] = 187,["257"] = 188,["258"] = 189,["259"] = 190,["260"] = 191,["261"] = 191,["264"] = 193,["265"] = 194,["266"] = 195,["267"] = 196,["268"] = 196,["271"] = 198,["272"] = 186,["273"] = 201,["274"] = 202,["277"] = 204,["279"] = 205,["280"] = 205,["282"] = 206,["283"] = 207,["284"] = 207,["286"] = 208,["287"] = 208,["288"] = 208,["289"] = 208,["290"] = 208,["292"] = 209,["293"] = 210,["297"] = 205,["301"] = 214,["302"] = 214,["303"] = 215,["304"] = 216,["305"] = 217,["306"] = 218,["307"] = 214,["310"] = 221,["311"] = 222,["313"] = 201,["314"] = 226,["315"] = 227,["316"] = 228,["317"] = 228,["319"] = 230,["320"] = 231,["321"] = 232,["322"] = 232,["323"] = 233,["325"] = 236,["326"] = 237,["327"] = 238,["328"] = 239,["329"] = 240,["331"] = 242,["333"] = 245,["334"] = 246,["335"] = 246,["336"] = 247,["337"] = 226,["338"] = 250,["339"] = 251,["340"] = 252,["342"] = 254,["343"] = 255,["344"] = 256,["345"] = 257,["346"] = 258,["347"] = 258,["348"] = 258,["349"] = 258,["350"] = 258,["351"] = 263,["352"] = 250,["353"] = 266,["354"] = 267,["355"] = 268,["358"] = 269,["361"] = 271,["362"] = 272,["365"] = 273,["366"] = 273,["367"] = 273,["368"] = 273,["371"] = 275,["372"] = 276,["373"] = 277,["374"] = 279,["375"] = 280,["376"] = 281,["377"] = 282,["378"] = 283,["379"] = 284,["380"] = 285,["381"] = 286,["383"] = 288,["385"] = 291,["386"] = 266,["387"] = 294,["388"] = 295,["391"] = 296,["392"] = 297,["395"] = 298,["396"] = 299,["397"] = 300,["398"] = 301,["400"] = 294,["401"] = 305,["402"] = 306,["403"] = 307,["406"] = 308,["409"] = 309,["412"] = 311,["413"] = 312,["416"] = 313,["417"] = 314,["418"] = 315,["419"] = 305,["420"] = 318,["421"] = 319,["422"] = 318,["423"] = 322,["424"] = 323,["427"] = 324,["428"] = 325,["431"] = 326,["434"] = 327,["437"] = 329,["438"] = 330,["439"] = 331,["442"] = 333,["443"] = 334,["444"] = 336,["445"] = 341,["446"] = 341,["447"] = 341,["448"] = 341,["449"] = 341,["450"] = 342,["451"] = 344,["452"] = 345,["453"] = 346,["454"] = 348,["455"] = 353,["456"] = 353,["457"] = 353,["458"] = 353,["459"] = 353,["460"] = 354,["461"] = 356,["462"] = 357,["463"] = 322,["464"] = 360,["465"] = 361,["466"] = 362,["468"] = 365,["469"] = 366,["470"] = 366,["471"] = 366,["472"] = 366,["473"] = 369,["474"] = 371,["476"] = 372,["477"] = 372,["479"] = 373,["480"] = 374,["481"] = 374,["483"] = 375,["484"] = 375,["486"] = 376,["487"] = 377,["488"] = 377,["490"] = 378,["493"] = 372,["496"] = 381,["497"] = 382,["498"] = 382,["499"] = 382,["500"] = 383,["501"] = 384,["502"] = 385,["503"] = 386,["504"] = 386,["507"] = 388,["508"] = 382,["509"] = 382,["510"] = 391,["511"] = 392,["512"] = 360,["513"] = 395,["514"] = 396,["515"] = 396,["516"] = 396,["517"] = 396,["518"] = 396,["519"] = 396,["520"] = 395,["521"] = 399,["522"] = 400,["523"] = 400,["525"] = 401,["526"] = 402,["527"] = 403,["528"] = 404,["529"] = 405,["530"] = 406,["531"] = 407,["533"] = 409,["534"] = 399,["535"] = 412,["536"] = 413,["537"] = 414,["539"] = 416,["540"] = 416,["542"] = 417,["543"] = 418,["544"] = 418,["546"] = 419,["547"] = 420,["548"] = 427,["549"] = 428,["550"] = 432,["553"] = 416,["556"] = 435,["557"] = 436,["560"] = 437,["561"] = 439,["562"] = 412});
local ____exports = {}
local ____game_constants = require("data.game_constants")
local EVO_CONSTANTS = ____game_constants.EVO_CONSTANTS
local EVO_MAP_ENTITIES = ____game_constants.EVO_MAP_ENTITIES
local EVO_PLAYABLE_TEAMS = ____game_constants.EVO_PLAYABLE_TEAMS
local isCampSizeAllowedAtTime = ____game_constants.isCampSizeAllowedAtTime
local ____fountain_combat_guard = require("lib.fountain_combat_guard")
local clearFountainCombatLock = ____fountain_combat_guard.clearFountainCombatLock
local ____unit_helpers = require("lib.unit_helpers")
local focusPlayerCamera = ____unit_helpers.focusPlayerCamera
local PARTICLE_BLINK_START = "particles/items_fx/blink_dagger_start.vpcf"
local PARTICLE_BLINK_END = "particles/items_fx/blink_dagger_end.vpcf"
____exports.FountainManager = __TS__Class()
local FountainManager = ____exports.FountainManager
FountainManager.name = "FountainManager"
function FountainManager.prototype.____constructor(self, eventBus, isActiveDuelist)
    self.eventBus = eventBus
    self.isActiveDuelist = isActiveDuelist
    self.basePositions = {}
    self.baseDirections = {}
    self.allFountainPositions = {}
    self.teleportTargets = {}
    self.playerBaseIndex = __TS__New(Map)
    self.baseCounts = {0, 0}
    self.initialSpawnDone = __TS__New(Set)
    self.courierSpawned = __TS__New(Set)
    self.pendingRespawn = __TS__New(Set)
    self.lastTeleportTime = __TS__New(Map)
    self.started = false
    self.matchEnded = false
    self.lastSyncedSignature = ""
end
function FountainManager.prototype.init(self)
    self:initFountains()
    self:discoverTeleportTargets()
    ListenToGameEvent(
        "game_rules_state_change",
        function() return self:onGameStateChange() end,
        nil
    )
    ListenToGameEvent(
        "npc_spawned",
        function(event) return self:onNpcSpawned(event) end,
        nil
    )
    ListenToGameEvent(
        "entity_killed",
        function(event) return self:onEntityKilled(event) end,
        nil
    )
    CustomGameEventManager:RegisterListener(
        "evo_fountain_teleport",
        function(_, event)
            self:onTeleportRequest(event)
        end
    )
    self.eventBus:on(
        "match_ended",
        function()
            self.matchEnded = true
            self:syncFountainHudState(true)
        end
    )
    self.eventBus:on(
        "dev_command",
        function(____, ____bindingPattern0)
            local command
            local playerId
            playerId = ____bindingPattern0.playerId
            command = ____bindingPattern0.command
            if command == "-evo_tp" then
                self:teleportFromFountain(playerId, true)
            end
        end
    )
end
function FountainManager.prototype.onGameStateChange(self)
    local state = GameRules:State_Get()
    if state == 8 or state == 10 then
        if #self.basePositions == 0 then
            self:initFountains()
            self:discoverTeleportTargets()
        end
        self:assignAllPlayersToBases()
        if not self.started then
            self.started = true
            GameRules:GetGameModeEntity():SetContextThink(
                "EvoFountainHudThink",
                function() return self:onThink() end,
                0.25
            )
        end
    end
end
function FountainManager.prototype.onThink(self)
    if self.matchEnded then
        return nil
    end
    self:syncFountainHudState(false)
    return 0.25
end
function FountainManager.prototype.initFountains(self)
    local fountains = {}
    for ____, ent in ipairs(Entities:FindAllByClassname("ent_dota_fountain")) do
        do
            if not ent or ent:IsNull() or not IsValidEntity(ent) or not ent:IsBaseNPC() then
                goto __continue19
            end
            ent:SetAttackCapability(0)
            ent:SetTeam(5)
            local atkAbility = ent:FindAbilityByName("fountain_attack_lua")
            if atkAbility and not atkAbility:IsNull() then
                ent:RemoveAbilityByHandle(atkAbility)
            end
            ent:RemoveModifierByName("modifier_fountain_attack_lua")
            ent:RemoveModifierByName("modifier_fountain_aura")
            ent:AddNewModifier(ent, nil, "modifier_fountain_aura_lua", {})
            fountains[#fountains + 1] = ent
        end
        ::__continue19::
    end
    self.allFountainPositions = __TS__ArrayMap(
        fountains,
        function(____, f) return f:GetAbsOrigin() end
    )
    local chosen = self:selectTwoBaseFountains(fountains)
    self.basePositions = __TS__ArrayMap(
        chosen,
        function(____, f) return f:GetAbsOrigin() end
    )
    local mapCenter = self:computeCentroid(self.basePositions)
    self.baseDirections = __TS__ArrayMap(
        self.basePositions,
        function(____, pos)
            local dx = mapCenter.x - pos.x
            local dy = mapCenter.y - pos.y
            local len = math.sqrt(dx * dx + dy * dy)
            if len < 1 then
                return Vector(1, 0, 0)
            end
            return Vector(dx / len, dy / len, 0)
        end
    )
end
function FountainManager.prototype.selectTwoBaseFountains(self, fountains)
    if #fountains <= 2 then
        return {unpack(fountains)}
    end
    local bestA = fountains[1]
    local bestB = fountains[2]
    local maxDistSq = -1
    do
        local i = 0
        while i < #fountains do
            local a = fountains[i + 1]:GetAbsOrigin()
            do
                local j = i + 1
                while j < #fountains do
                    local b = fountains[j + 1]:GetAbsOrigin()
                    local dx = a.x - b.x
                    local dy = a.y - b.y
                    local dSq = dx * dx + dy * dy
                    if dSq > maxDistSq then
                        maxDistSq = dSq
                        bestA = fountains[i + 1]
                        bestB = fountains[j + 1]
                    end
                    j = j + 1
                end
            end
            i = i + 1
        end
    end
    return {bestA, bestB}
end
function FountainManager.prototype.discoverTeleportTargets(self)
    self.teleportTargets = {}
    local duelEnt = Entities:FindByName(nil, EVO_MAP_ENTITIES.DUEL_ARENA_CENTER) or Entities:FindByName(nil, "duel_1") or Entities:FindByName(nil, "duel_trigger")
    local duelCenter = duelEnt and not duelEnt:IsNull() and IsValidEntity(duelEnt) and duelEnt:GetAbsOrigin() or nil
    for ____, trigger in ipairs(Entities:FindAllByClassname("trigger_multiple")) do
        do
            if not trigger or trigger:IsNull() or not IsValidEntity(trigger) then
                goto __continue33
            end
            local name = trigger:GetName()
            if not __TS__StringStartsWith(name, "neutralcamp_") then
                goto __continue33
            end
            local pos = GetGroundPosition(
                trigger:GetAbsOrigin(),
                nil
            )
            if self:isSafeTeleportPoint(pos, duelCenter) then
                local parts = __TS__StringSplit(name, "_")
                local campSize = parts[2] or "small"
                local ____self_teleportTargets_0 = self.teleportTargets
                ____self_teleportTargets_0[#____self_teleportTargets_0 + 1] = {position = pos, campSize = campSize}
            end
        end
        ::__continue33::
    end
    for ____, ent in ipairs(Entities:FindAllByName("dota_rune_spawner_*")) do
        do
            if not ent or ent:IsNull() or not IsValidEntity(ent) then
                goto __continue38
            end
            local pos = GetGroundPosition(
                ent:GetAbsOrigin(),
                nil
            )
            if self:isSafeTeleportPoint(pos, duelCenter) then
                local ____self_teleportTargets_1 = self.teleportTargets
                ____self_teleportTargets_1[#____self_teleportTargets_1 + 1] = {position = pos}
            end
        end
        ::__continue38::
    end
    if #self.teleportTargets == 0 then
        local centroid = self:computeCentroid(self.allFountainPositions)
        do
            local i = 0
            while i < 8 do
                local angle = i / 8 * math.pi * 2
                local probe = GetGroundPosition(
                    Vector(
                        centroid.x + math.cos(angle) * 900,
                        centroid.y + math.sin(angle) * 900,
                        centroid.z
                    ),
                    nil
                )
                if self:isSafeTeleportPoint(probe, duelCenter) then
                    local ____self_teleportTargets_2 = self.teleportTargets
                    ____self_teleportTargets_2[#____self_teleportTargets_2 + 1] = {position = probe}
                end
                i = i + 1
            end
        end
    end
end
function FountainManager.prototype.isSafeTeleportPoint(self, pos, duelCenter)
    if not GridNav:IsTraversable(pos) or GridNav:IsBlocked(pos) then
        return false
    end
    for ____, fPos in ipairs(self.allFountainPositions) do
        local dx = pos.x - fPos.x
        local dy = pos.y - fPos.y
        if dx * dx + dy * dy < 1400 * 1400 then
            return false
        end
    end
    if duelCenter ~= nil then
        local dx = pos.x - duelCenter.x
        local dy = pos.y - duelCenter.y
        if dx * dx + dy * dy < 900 * 900 then
            return false
        end
    end
    return true
end
function FountainManager.prototype.assignAllPlayersToBases(self)
    if #self.basePositions == 0 then
        return
    end
    local unassigned = {}
    do
        local i = 0
        while i < DOTA_MAX_TEAM_PLAYERS do
            do
                local pid = i
                if not PlayerResource:IsValidPlayerID(pid) then
                    goto __continue54
                end
                if not __TS__ArrayIncludes(
                    EVO_PLAYABLE_TEAMS,
                    PlayerResource:GetTeam(pid)
                ) then
                    goto __continue54
                end
                if not self.playerBaseIndex:has(pid) then
                    unassigned[#unassigned + 1] = pid
                end
            end
            ::__continue54::
            i = i + 1
        end
    end
    do
        local i = #unassigned - 1
        while i > 0 do
            local j = RandomInt(0, i)
            local tmp = unassigned[i + 1]
            unassigned[i + 1] = unassigned[j + 1]
            unassigned[j + 1] = tmp
            i = i - 1
        end
    end
    for ____, pid in ipairs(unassigned) do
        self:assignPlayerBase(pid)
    end
end
function FountainManager.prototype.assignPlayerBase(self, playerId)
    local existing = self.playerBaseIndex:get(playerId)
    if existing ~= nil then
        return existing
    end
    if #self.basePositions <= 1 then
        self.playerBaseIndex:set(playerId, 0)
        local ____self_baseCounts_3, ____1_4 = self.baseCounts, 1
        ____self_baseCounts_3[____1_4] = ____self_baseCounts_3[____1_4] + 1
        return 0
    end
    local chosen = 0
    if self.baseCounts[1] < self.baseCounts[2] then
        chosen = 0
    elseif self.baseCounts[2] < self.baseCounts[1] then
        chosen = 1
    else
        chosen = RandomInt(0, 1)
    end
    self.playerBaseIndex:set(playerId, chosen)
    local ____self_baseCounts_5, ____temp_6 = self.baseCounts, chosen + 1
    ____self_baseCounts_5[____temp_6] = ____self_baseCounts_5[____temp_6] + 1
    return chosen
end
function FountainManager.prototype.getHomeSpawnPosition(self, playerId)
    if #self.basePositions == 0 then
        return Vector(0, 0, 128)
    end
    local baseIdx = self:assignPlayerBase(playerId)
    local fountainPos = self.basePositions[baseIdx + 1] or self.basePositions[1]
    local dir = self.baseDirections[baseIdx + 1] or Vector(1, 0, 0)
    local angle = RandomFloat(0, math.pi * 2)
    local raw = Vector(
        fountainPos.x + dir.x * 180 + math.cos(angle) * 90,
        fountainPos.y + dir.y * 180 + math.sin(angle) * 90,
        fountainPos.z
    )
    return GetGroundPosition(raw, nil)
end
function FountainManager.prototype.onNpcSpawned(self, event)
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
    if not __TS__ArrayIncludes(
        EVO_PLAYABLE_TEAMS,
        PlayerResource:GetTeam(playerId)
    ) then
        return
    end
    local hero = unit
    local homePos = self:getHomeSpawnPosition(playerId)
    hero:SetRespawnPosition(homePos)
    local isInitial = not self.initialSpawnDone:has(playerId)
    local isDeathRespawn = self.pendingRespawn:delete(playerId)
    if isInitial or isDeathRespawn then
        self.initialSpawnDone:add(playerId)
        FindClearSpaceForUnit(hero, homePos, true)
        hero:Stop()
        if isInitial then
            self:spawnStartingFlyingCourier(playerId, homePos)
        end
        self:focusCameraBriefly(playerId, hero)
    end
    self:syncFountainHudState(false)
end
function FountainManager.prototype.spawnStartingFlyingCourier(self, playerId, homePos)
    if self.courierSpawned:has(playerId) then
        return
    end
    local player = PlayerResource:GetPlayer(playerId)
    if not player or player:IsNull() then
        return
    end
    self.courierSpawned:add(playerId)
    local courier = player:SpawnCourierAtPosition(homePos)
    if courier and not courier:IsNull() and IsValidEntity(courier) then
        courier:UpgradeCourier(3)
    end
end
function FountainManager.prototype.onEntityKilled(self, event)
    local victim = EntIndexToHScript(event.entindex_killed)
    if not victim or victim:IsNull() or not IsValidEntity(victim) or not victim:IsBaseNPC() then
        return
    end
    if not victim:IsRealHero() or victim:IsReincarnating() then
        return
    end
    if self:isActiveDuelist(victim) then
        return
    end
    local playerId = victim:GetPlayerOwnerID()
    if not PlayerResource:IsValidPlayerID(playerId) then
        return
    end
    clearFountainCombatLock(nil, playerId)
    self.pendingRespawn:add(playerId)
    self:syncFountainHudState(false)
end
function FountainManager.prototype.onTeleportRequest(self, event)
    self:teleportFromFountain(event.PlayerID, false)
end
function FountainManager.prototype.teleportFromFountain(self, playerId, bypassFountainCheck)
    if self.matchEnded or not PlayerResource:IsValidPlayerID(playerId) then
        return
    end
    local hero = PlayerResource:GetSelectedHeroEntity(playerId)
    if not hero or hero:IsNull() or not IsValidEntity(hero) or not hero:IsAlive() then
        return
    end
    if self:isActiveDuelist(hero) then
        return
    end
    if not bypassFountainCheck and not hero:HasModifier("modifier_fountain_buff_lua") then
        return
    end
    local now = GameRules:GetDOTATime(false, false)
    local lastTp = self.lastTeleportTime:get(playerId) or -999
    if not bypassFountainCheck and now - lastTp < EVO_CONSTANTS.FOUNTAIN_TELEPORT_COOLDOWN then
        return
    end
    local targetPos = self:pickRandomSafeDestination(hero:GetTeamNumber())
    self.lastTeleportTime:set(playerId, now)
    local startPfx = ParticleManager:CreateParticle(PARTICLE_BLINK_START, 8, nil)
    ParticleManager:SetParticleControl(
        startPfx,
        0,
        hero:GetAbsOrigin()
    )
    ParticleManager:ReleaseParticleIndex(startPfx)
    hero:RemoveModifierByName("modifier_fountain_buff_lua")
    FindClearSpaceForUnit(hero, targetPos, true)
    hero:Stop()
    local endPfx = ParticleManager:CreateParticle(PARTICLE_BLINK_END, 8, nil)
    ParticleManager:SetParticleControl(
        endPfx,
        0,
        hero:GetAbsOrigin()
    )
    ParticleManager:ReleaseParticleIndex(endPfx)
    self:focusCameraBriefly(playerId, hero)
    self:syncFountainHudState(true)
end
function FountainManager.prototype.pickRandomSafeDestination(self, myTeam)
    if #self.teleportTargets == 0 then
        return Vector(0, 0, 128)
    end
    local now = GameRules:GetDOTATime(false, false)
    local timeAllowed = __TS__ArrayFilter(
        self.teleportTargets,
        function(____, spot) return spot.campSize == nil or isCampSizeAllowedAtTime(nil, spot.campSize, now) end
    )
    local eligible = #timeAllowed > 0 and timeAllowed or self.teleportTargets
    local enemyPositions = {}
    do
        local i = 0
        while i < DOTA_MAX_TEAM_PLAYERS do
            do
                local pid = i
                if not PlayerResource:IsValidPlayerID(pid) then
                    goto __continue95
                end
                if PlayerResource:GetTeam(pid) == myTeam then
                    goto __continue95
                end
                local enemy = PlayerResource:GetSelectedHeroEntity(pid)
                if not enemy or enemy:IsNull() or not IsValidEntity(enemy) or not enemy:IsAlive() then
                    goto __continue95
                end
                enemyPositions[#enemyPositions + 1] = enemy:GetAbsOrigin()
            end
            ::__continue95::
            i = i + 1
        end
    end
    local minEnemyDistSq = 850 * 850
    local safe = __TS__ArrayFilter(
        eligible,
        function(____, spot)
            for ____, ePos in ipairs(enemyPositions) do
                local dx = spot.position.x - ePos.x
                local dy = spot.position.y - ePos.y
                if dx * dx + dy * dy < minEnemyDistSq then
                    return false
                end
            end
            return true
        end
    )
    local pool = #safe > 0 and safe or eligible
    return pool[RandomInt(0, #pool - 1) + 1].position
end
function FountainManager.prototype.focusCameraBriefly(self, playerId, hero)
    focusPlayerCamera(
        nil,
        playerId,
        hero,
        hero:GetAbsOrigin()
    )
end
function FountainManager.prototype.computeCentroid(self, points)
    if #points == 0 then
        return Vector(0, 0, 128)
    end
    local sx = 0
    local sy = 0
    local sz = 0
    for ____, p in ipairs(points) do
        sx = sx + p.x
        sy = sy + p.y
        sz = sz + p.z
    end
    return Vector(sx / #points, sy / #points, sz / #points)
end
function FountainManager.prototype.syncFountainHudState(self, force)
    local payload = {}
    local sigParts = {}
    do
        local i = 0
        while i < DOTA_MAX_TEAM_PLAYERS do
            do
                local pid = i
                if not PlayerResource:IsValidPlayerID(pid) then
                    goto __continue109
                end
                local hero = PlayerResource:GetSelectedHeroEntity(pid)
                local onFountain = not self.matchEnded and hero ~= nil and not hero:IsNull() and IsValidEntity(hero) and hero:IsAlive() and hero:HasModifier("modifier_fountain_buff_lua")
                local baseIdx = self.playerBaseIndex:get(pid) or 0
                payload[tostring(pid)] = {on_fountain = onFountain, base_index = baseIdx}
                sigParts[#sigParts + 1] = (((tostring(pid) .. ":") .. tostring(onFountain and 1 or 0)) .. ":") .. tostring(baseIdx)
            end
            ::__continue109::
            i = i + 1
        end
    end
    local sig = table.concat(sigParts, ";")
    if not force and sig == self.lastSyncedSignature then
        return
    end
    self.lastSyncedSignature = sig
    CustomNetTables:SetTableValue("match_state", "fountains", payload)
end
return ____exports
