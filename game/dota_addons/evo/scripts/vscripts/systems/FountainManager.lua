local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local Set = ____lualib.Set
local __TS__ArrayMap = ____lualib.__TS__ArrayMap
local __TS__SparseArrayNew = ____lualib.__TS__SparseArrayNew
local __TS__SparseArrayPush = ____lualib.__TS__SparseArrayPush
local __TS__SparseArraySpread = ____lualib.__TS__SparseArraySpread
local __TS__StringStartsWith = ____lualib.__TS__StringStartsWith
local __TS__StringSplit = ____lualib.__TS__StringSplit
local __TS__ArrayIncludes = ____lualib.__TS__ArrayIncludes
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["17"] = 2,["18"] = 2,["19"] = 2,["20"] = 2,["21"] = 2,["22"] = 3,["23"] = 3,["24"] = 4,["25"] = 4,["26"] = 15,["27"] = 16,["28"] = 18,["29"] = 18,["30"] = 18,["31"] = 37,["32"] = 37,["33"] = 38,["34"] = 19,["35"] = 20,["36"] = 21,["37"] = 22,["38"] = 24,["39"] = 25,["40"] = 26,["41"] = 27,["42"] = 28,["43"] = 29,["44"] = 31,["45"] = 32,["46"] = 33,["47"] = 34,["48"] = 36,["49"] = 41,["50"] = 42,["51"] = 43,["52"] = 45,["53"] = 45,["54"] = 45,["55"] = 45,["56"] = 45,["57"] = 46,["58"] = 46,["59"] = 46,["60"] = 46,["61"] = 46,["62"] = 47,["63"] = 47,["64"] = 47,["65"] = 47,["66"] = 47,["67"] = 49,["68"] = 49,["69"] = 49,["70"] = 50,["71"] = 49,["72"] = 49,["73"] = 53,["74"] = 53,["75"] = 53,["76"] = 54,["77"] = 55,["78"] = 53,["79"] = 53,["80"] = 58,["81"] = 58,["82"] = 58,["83"] = 58,["84"] = 58,["85"] = 58,["86"] = 58,["87"] = 59,["88"] = 60,["90"] = 58,["91"] = 58,["92"] = 41,["93"] = 65,["94"] = 66,["95"] = 67,["96"] = 68,["97"] = 69,["98"] = 70,["100"] = 72,["101"] = 73,["102"] = 74,["103"] = 75,["104"] = 75,["105"] = 75,["106"] = 75,["107"] = 75,["110"] = 65,["111"] = 84,["112"] = 85,["113"] = 85,["115"] = 86,["116"] = 87,["117"] = 84,["118"] = 90,["119"] = 91,["120"] = 92,["122"] = 93,["123"] = 93,["125"] = 94,["126"] = 95,["127"] = 97,["128"] = 98,["129"] = 99,["131"] = 101,["132"] = 102,["133"] = 103,["134"] = 104,["138"] = 107,["139"] = 107,["140"] = 107,["141"] = 107,["142"] = 108,["143"] = 109,["144"] = 109,["145"] = 109,["146"] = 109,["147"] = 111,["148"] = 112,["149"] = 112,["150"] = 112,["151"] = 113,["152"] = 114,["153"] = 115,["154"] = 116,["155"] = 116,["157"] = 117,["158"] = 112,["159"] = 112,["160"] = 120,["161"] = 90,["162"] = 123,["163"] = 124,["166"] = 125,["167"] = 127,["168"] = 127,["169"] = 127,["170"] = 128,["171"] = 129,["172"] = 130,["173"] = 130,["174"] = 130,["175"] = 130,["176"] = 130,["177"] = 130,["178"] = 130,["179"] = 130,["180"] = 131,["181"] = 132,["185"] = 123,["186"] = 138,["187"] = 139,["188"] = 139,["190"] = 140,["191"] = 141,["192"] = 146,["193"] = 146,["194"] = 146,["195"] = 146,["196"] = 146,["197"] = 147,["198"] = 149,["199"] = 150,["200"] = 151,["201"] = 153,["202"] = 158,["203"] = 158,["204"] = 158,["205"] = 158,["206"] = 158,["207"] = 159,["208"] = 160,["209"] = 138,["210"] = 163,["211"] = 164,["212"] = 164,["214"] = 165,["215"] = 166,["216"] = 167,["218"] = 168,["219"] = 168,["220"] = 169,["222"] = 170,["223"] = 170,["224"] = 171,["225"] = 172,["226"] = 173,["227"] = 174,["228"] = 175,["229"] = 176,["230"] = 177,["231"] = 178,["233"] = 170,["236"] = 168,["239"] = 182,["240"] = 163,["241"] = 185,["242"] = 186,["243"] = 187,["244"] = 191,["245"] = 194,["247"] = 195,["248"] = 195,["250"] = 196,["251"] = 197,["252"] = 197,["254"] = 198,["255"] = 198,["256"] = 198,["257"] = 198,["258"] = 199,["259"] = 200,["260"] = 201,["261"] = 202,["262"] = 202,["267"] = 206,["269"] = 207,["270"] = 207,["272"] = 208,["273"] = 208,["274"] = 208,["275"] = 208,["276"] = 209,["277"] = 210,["278"] = 210,["283"] = 214,["284"] = 215,["286"] = 216,["287"] = 216,["288"] = 217,["289"] = 218,["290"] = 219,["291"] = 219,["292"] = 219,["293"] = 219,["294"] = 218,["295"] = 218,["296"] = 218,["297"] = 222,["298"] = 223,["299"] = 223,["301"] = 216,["305"] = 185,["306"] = 229,["307"] = 230,["308"] = 230,["310"] = 231,["311"] = 232,["312"] = 233,["313"] = 234,["314"] = 234,["317"] = 236,["318"] = 237,["319"] = 238,["320"] = 239,["321"] = 239,["324"] = 241,["325"] = 229,["326"] = 244,["327"] = 245,["330"] = 247,["332"] = 248,["333"] = 248,["335"] = 249,["336"] = 250,["337"] = 250,["339"] = 251,["340"] = 251,["341"] = 251,["342"] = 251,["343"] = 251,["345"] = 252,["346"] = 253,["350"] = 248,["354"] = 257,["355"] = 257,["356"] = 258,["357"] = 259,["358"] = 260,["359"] = 261,["360"] = 257,["363"] = 264,["364"] = 265,["366"] = 244,["367"] = 269,["368"] = 270,["369"] = 271,["370"] = 271,["372"] = 273,["373"] = 274,["374"] = 275,["375"] = 275,["376"] = 276,["378"] = 279,["379"] = 280,["380"] = 281,["381"] = 282,["382"] = 283,["384"] = 285,["386"] = 288,["387"] = 289,["388"] = 289,["389"] = 290,["390"] = 269,["391"] = 293,["392"] = 294,["393"] = 295,["395"] = 297,["396"] = 298,["397"] = 299,["398"] = 300,["399"] = 301,["400"] = 301,["401"] = 301,["402"] = 301,["403"] = 301,["404"] = 306,["405"] = 293,["406"] = 309,["407"] = 310,["408"] = 311,["411"] = 312,["414"] = 314,["415"] = 315,["418"] = 316,["419"] = 316,["420"] = 316,["421"] = 316,["424"] = 318,["425"] = 319,["426"] = 320,["427"] = 322,["428"] = 323,["429"] = 324,["430"] = 325,["431"] = 326,["432"] = 327,["433"] = 328,["434"] = 329,["436"] = 331,["438"] = 334,["439"] = 309,["440"] = 337,["441"] = 338,["444"] = 339,["445"] = 340,["448"] = 341,["449"] = 342,["450"] = 343,["451"] = 344,["453"] = 337,["454"] = 348,["455"] = 349,["456"] = 350,["459"] = 351,["462"] = 352,["465"] = 354,["466"] = 355,["469"] = 356,["470"] = 357,["471"] = 358,["472"] = 348,["473"] = 361,["474"] = 362,["475"] = 361,["476"] = 365,["477"] = 366,["480"] = 367,["481"] = 368,["484"] = 369,["487"] = 370,["490"] = 372,["491"] = 373,["492"] = 374,["495"] = 376,["496"] = 377,["497"] = 379,["498"] = 384,["499"] = 384,["500"] = 384,["501"] = 384,["502"] = 384,["503"] = 385,["504"] = 387,["505"] = 388,["506"] = 389,["507"] = 391,["508"] = 396,["509"] = 396,["510"] = 396,["511"] = 396,["512"] = 396,["513"] = 397,["514"] = 399,["515"] = 400,["516"] = 365,["517"] = 403,["518"] = 404,["519"] = 405,["521"] = 408,["522"] = 409,["523"] = 409,["524"] = 409,["525"] = 409,["526"] = 412,["527"] = 414,["529"] = 415,["530"] = 415,["532"] = 416,["533"] = 417,["534"] = 417,["536"] = 418,["537"] = 418,["539"] = 419,["540"] = 420,["541"] = 420,["543"] = 421,["546"] = 415,["549"] = 424,["550"] = 425,["551"] = 425,["552"] = 425,["553"] = 426,["554"] = 427,["555"] = 428,["556"] = 429,["557"] = 429,["560"] = 431,["561"] = 425,["562"] = 425,["563"] = 434,["564"] = 435,["565"] = 403,["566"] = 438,["567"] = 439,["568"] = 439,["569"] = 439,["570"] = 439,["571"] = 439,["572"] = 439,["573"] = 438,["574"] = 442,["575"] = 443,["576"] = 443,["578"] = 444,["579"] = 445,["580"] = 446,["581"] = 447,["582"] = 448,["583"] = 449,["584"] = 450,["586"] = 452,["587"] = 442,["588"] = 455,["589"] = 456,["590"] = 457,["592"] = 459,["593"] = 459,["595"] = 460,["596"] = 461,["597"] = 461,["599"] = 462,["600"] = 463,["601"] = 470,["602"] = 471,["603"] = 475,["606"] = 459,["609"] = 478,["610"] = 479,["613"] = 480,["614"] = 482,["615"] = 455});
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
    self.anchorsSpawned = false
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
    self:spawnTeamTpAnchors()
end
function FountainManager.prototype.spawnTeamTpAnchors(self)
    if self.anchorsSpawned or #self.allFountainPositions == 0 then
        return
    end
    self.anchorsSpawned = true
    local ____array_0 = __TS__SparseArrayNew(unpack(EVO_PLAYABLE_TEAMS))
    __TS__SparseArrayPush(____array_0, 10)
    local teams = {__TS__SparseArraySpread(____array_0)}
    for ____, fPos in ipairs(self.allFountainPositions) do
        for ____, team in ipairs(teams) do
            local anchor = CreateUnitByName(
                "npc_evo_tp_anchor",
                fPos,
                false,
                nil,
                nil,
                team
            )
            if anchor and not anchor:IsNull() and IsValidEntity(anchor) then
                anchor:AddNewModifier(anchor, nil, "modifier_evo_tp_anchor", {})
            end
        end
    end
end
function FountainManager.prototype.teleportNonPlayerFromFountain(self, unit)
    if self.matchEnded or not unit or unit:IsNull() or not IsValidEntity(unit) or not unit:IsAlive() then
        return false
    end
    local targetPos = self:pickRandomSafeDestination(unit:GetTeamNumber())
    local startPfx = ParticleManager:CreateParticle(PARTICLE_BLINK_START, 8, nil)
    ParticleManager:SetParticleControl(
        startPfx,
        0,
        unit:GetAbsOrigin()
    )
    ParticleManager:ReleaseParticleIndex(startPfx)
    unit:RemoveModifierByName("modifier_fountain_buff_lua")
    FindClearSpaceForUnit(unit, targetPos, true)
    unit:Stop()
    local endPfx = ParticleManager:CreateParticle(PARTICLE_BLINK_END, 8, nil)
    ParticleManager:SetParticleControl(
        endPfx,
        0,
        unit:GetAbsOrigin()
    )
    ParticleManager:ReleaseParticleIndex(endPfx)
    return true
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
                goto __continue42
            end
            local name = trigger:GetName()
            if not __TS__StringStartsWith(name, "neutralcamp_") then
                goto __continue42
            end
            local pos = GetGroundPosition(
                trigger:GetAbsOrigin(),
                nil
            )
            if self:isSafeTeleportPoint(pos, duelCenter) then
                local parts = __TS__StringSplit(name, "_")
                local campSize = parts[2] or "small"
                local ____self_teleportTargets_1 = self.teleportTargets
                ____self_teleportTargets_1[#____self_teleportTargets_1 + 1] = {position = pos, campSize = campSize}
            end
        end
        ::__continue42::
    end
    for ____, ent in ipairs(Entities:FindAllByName("dota_rune_spawner_*")) do
        do
            if not ent or ent:IsNull() or not IsValidEntity(ent) then
                goto __continue47
            end
            local pos = GetGroundPosition(
                ent:GetAbsOrigin(),
                nil
            )
            if self:isSafeTeleportPoint(pos, duelCenter) then
                local ____self_teleportTargets_2 = self.teleportTargets
                ____self_teleportTargets_2[#____self_teleportTargets_2 + 1] = {position = pos}
            end
        end
        ::__continue47::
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
                    local ____self_teleportTargets_3 = self.teleportTargets
                    ____self_teleportTargets_3[#____self_teleportTargets_3 + 1] = {position = probe}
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
                    goto __continue63
                end
                if not __TS__ArrayIncludes(
                    EVO_PLAYABLE_TEAMS,
                    PlayerResource:GetTeam(pid)
                ) then
                    goto __continue63
                end
                if not self.playerBaseIndex:has(pid) then
                    unassigned[#unassigned + 1] = pid
                end
            end
            ::__continue63::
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
        local ____self_baseCounts_4, ____1_5 = self.baseCounts, 1
        ____self_baseCounts_4[____1_5] = ____self_baseCounts_4[____1_5] + 1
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
    local ____self_baseCounts_6, ____temp_7 = self.baseCounts, chosen + 1
    ____self_baseCounts_6[____temp_7] = ____self_baseCounts_6[____temp_7] + 1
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
                    goto __continue104
                end
                if PlayerResource:GetTeam(pid) == myTeam then
                    goto __continue104
                end
                local enemy = PlayerResource:GetSelectedHeroEntity(pid)
                if not enemy or enemy:IsNull() or not IsValidEntity(enemy) or not enemy:IsAlive() then
                    goto __continue104
                end
                enemyPositions[#enemyPositions + 1] = enemy:GetAbsOrigin()
            end
            ::__continue104::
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
                    goto __continue118
                end
                local hero = PlayerResource:GetSelectedHeroEntity(pid)
                local onFountain = not self.matchEnded and hero ~= nil and not hero:IsNull() and IsValidEntity(hero) and hero:IsAlive() and hero:HasModifier("modifier_fountain_buff_lua")
                local baseIdx = self.playerBaseIndex:get(pid) or 0
                payload[tostring(pid)] = {on_fountain = onFountain, base_index = baseIdx}
                sigParts[#sigParts + 1] = (((tostring(pid) .. ":") .. tostring(onFountain and 1 or 0)) .. ":") .. tostring(baseIdx)
            end
            ::__continue118::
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
