local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local Set = ____lualib.Set
local __TS__StringStartsWith = ____lualib.__TS__StringStartsWith
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["10"] = 1,["11"] = 1,["12"] = 2,["13"] = 2,["14"] = 4,["15"] = 5,["16"] = 7,["17"] = 7,["18"] = 7,["20"] = 8,["21"] = 9,["22"] = 10,["23"] = 11,["24"] = 12,["25"] = 7,["26"] = 14,["27"] = 15,["28"] = 16,["29"] = 14,["30"] = 19,["31"] = 20,["34"] = 21,["37"] = 22,["38"] = 24,["39"] = 25,["40"] = 25,["41"] = 27,["42"] = 28,["43"] = 29,["45"] = 31,["46"] = 32,["47"] = 33,["48"] = 33,["49"] = 33,["50"] = 33,["51"] = 33,["52"] = 33,["53"] = 34,["54"] = 35,["56"] = 37,["57"] = 25,["58"] = 25,["59"] = 25,["60"] = 19,["61"] = 43,["62"] = 44,["63"] = 44,["64"] = 44,["65"] = 44,["67"] = 44,["68"] = 43,["69"] = 47,["70"] = 48,["71"] = 49,["74"] = 53,["75"] = 54,["76"] = 55,["77"] = 56,["79"] = 59,["80"] = 60,["81"] = 61,["84"] = 65,["85"] = 66,["86"] = 66,["87"] = 68,["88"] = 69,["89"] = 70,["90"] = 71,["91"] = 72,["93"] = 74,["94"] = 76,["95"] = 76,["96"] = 77,["98"] = 77,["100"] = 78,["101"] = 79,["103"] = 66,["104"] = 66,["105"] = 66,["106"] = 47,["107"] = 86,["108"] = 87,["109"] = 88,["110"] = 89,["111"] = 90,["112"] = 92,["114"] = 93,["115"] = 93,["117"] = 94,["118"] = 95,["119"] = 96,["124"] = 100,["125"] = 101,["126"] = 102,["127"] = 103,["129"] = 106,["130"] = 111,["131"] = 112,["134"] = 116,["135"] = 117,["136"] = 86,["137"] = 120,["139"] = 121,["140"] = 121,["141"] = 122,["142"] = 123,["143"] = 124,["145"] = 121,["148"] = 127,["149"] = 120,["150"] = 130,["151"] = 131,["154"] = 132,["155"] = 133,["156"] = 133,["157"] = 135,["158"] = 136,["159"] = 136,["161"] = 137,["162"] = 138,["163"] = 138,["165"] = 139,["166"] = 140,["167"] = 141,["168"] = 141,["169"] = 141,["170"] = 141,["171"] = 141,["172"] = 141,["173"] = 142,["174"] = 133,["175"] = 133,["176"] = 133,["177"] = 130});
local ____exports = {}
local ____bodies_catalog = require("data.bodies_catalog")
local EVO_BODIES_CATALOG = ____bodies_catalog.EVO_BODIES_CATALOG
local ____bosses_catalog = require("data.bosses_catalog")
local EVO_BOSSES_CATALOG = ____bosses_catalog.EVO_BOSSES_CATALOG
local INITIAL_DELAY_SECONDS = 0.4
local STEP_INTERVAL_SECONDS = 0.9
____exports.LazyPrecacheManager = __TS__Class()
local LazyPrecacheManager = ____exports.LazyPrecacheManager
LazyPrecacheManager.name = "LazyPrecacheManager"
function LazyPrecacheManager.prototype.____constructor(self)
    self.heroUnits = {}
    self.bossUnits = {}
    self.readyByPlayer = __TS__New(Map)
    self.inFlightByPlayer = __TS__New(Map)
    self.startedPlayers = __TS__New(Set)
end
function LazyPrecacheManager.prototype.init(self)
    self:collectUnits()
    self:startBossPrecache()
end
function LazyPrecacheManager.prototype.precacheForPlayer(self, playerId)
    if not PlayerResource:IsValidPlayerID(playerId) then
        return
    end
    if self.startedPlayers:has(playerId) then
        return
    end
    self.startedPlayers:add(playerId)
    local cursor = 0
    GameRules:GetGameModeEntity():SetContextThink(
        "EvoLazyPrecacheP" .. tostring(playerId),
        function()
            if cursor >= #self.heroUnits then
                return nil
            end
            local unitName = self.heroUnits[cursor + 1]
            cursor = cursor + 1
            self:ensureHeroReady(
                playerId,
                unitName,
                function()
                end
            )
            if cursor >= #self.heroUnits then
                return nil
            end
            return STEP_INTERVAL_SECONDS
        end,
        INITIAL_DELAY_SECONDS
    )
end
function LazyPrecacheManager.prototype.isHeroReady(self, playerId, heroClass)
    local ____opt_0 = self.readyByPlayer:get(playerId)
    local ____temp_2 = ____opt_0 and ____opt_0:has(heroClass)
    if ____temp_2 == nil then
        ____temp_2 = false
    end
    return ____temp_2
end
function LazyPrecacheManager.prototype.ensureHeroReady(self, playerId, heroClass, onReady)
    if self:isHeroReady(playerId, heroClass) then
        onReady(nil)
        return
    end
    local inFlightMap = self.inFlightByPlayer:get(playerId)
    if not inFlightMap then
        inFlightMap = __TS__New(Map)
        self.inFlightByPlayer:set(playerId, inFlightMap)
    end
    local existingCallbacks = inFlightMap:get(heroClass)
    if existingCallbacks then
        existingCallbacks[#existingCallbacks + 1] = onReady
        return
    end
    inFlightMap:set(heroClass, {onReady})
    PrecacheUnitByNameAsync(
        heroClass,
        function()
            local readySet = self.readyByPlayer:get(playerId)
            if not readySet then
                readySet = __TS__New(Set)
                self.readyByPlayer:set(playerId, readySet)
            end
            readySet:add(heroClass)
            local ____opt_3 = self.inFlightByPlayer:get(playerId)
            local callbacks = ____opt_3 and ____opt_3:get(heroClass) or ({})
            local ____opt_5 = self.inFlightByPlayer:get(playerId)
            if ____opt_5 ~= nil then
                ____opt_5:delete(heroClass)
            end
            for ____, cb in ipairs(callbacks) do
                cb(nil)
            end
        end,
        playerId
    )
end
function LazyPrecacheManager.prototype.collectUnits(self)
    local seenHeroes = __TS__New(Set)
    local heroes = {}
    local seenBoss = __TS__New(Set)
    local bosses = {}
    for ____, body in ipairs(EVO_BODIES_CATALOG) do
        do
            if body.tierIndex == 0 then
                goto __continue21
            end
            if body.heroClass and #body.heroClass > 0 and not seenHeroes:has(body.heroClass) then
                seenHeroes:add(body.heroClass)
                heroes[#heroes + 1] = body.heroClass
            end
        end
        ::__continue21::
    end
    for ____, boss in ipairs(EVO_BOSSES_CATALOG) do
        if __TS__StringStartsWith(boss.unitName, "npc_dota_hero_") and not seenBoss:has(boss.unitName) then
            seenBoss:add(boss.unitName)
            bosses[#bosses + 1] = boss.unitName
        end
        if boss.ownerHeroName and #boss.ownerHeroName > 0 and boss.ownerHeroName ~= boss.unitName and not seenBoss:has(boss.ownerHeroName) then
            seenBoss:add(boss.ownerHeroName)
            bosses[#bosses + 1] = boss.ownerHeroName
        end
    end
    self.heroUnits = heroes
    self.bossUnits = bosses
end
function LazyPrecacheManager.prototype.getFirstValidPlayerId(self)
    do
        local i = 0
        while i < DOTA_MAX_TEAM_PLAYERS do
            local pid = i
            if PlayerResource:IsValidPlayerID(pid) and PlayerResource:GetPlayer(pid) ~= nil then
                return pid
            end
            i = i + 1
        end
    end
    return nil
end
function LazyPrecacheManager.prototype.startBossPrecache(self)
    if #self.bossUnits == 0 then
        return
    end
    local idx = 0
    GameRules:GetGameModeEntity():SetContextThink(
        "EvoLazyBossPrecache",
        function()
            if idx >= #self.bossUnits then
                return nil
            end
            local playerId = self:getFirstValidPlayerId()
            if playerId == nil then
                return 1
            end
            local unitName = self.bossUnits[idx + 1]
            idx = idx + 1
            PrecacheUnitByNameAsync(
                unitName,
                function()
                end,
                playerId
            )
            return idx < #self.bossUnits and STEP_INTERVAL_SECONDS or nil
        end,
        2.5
    )
end
return ____exports
