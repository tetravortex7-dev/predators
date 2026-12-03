local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local __TS__ArrayIncludes = ____lualib.__TS__ArrayIncludes
local __TS__Iterator = ____lualib.__TS__Iterator
local __TS__ArrayMap = ____lualib.__TS__ArrayMap
local __TS__ArraySplice = ____lualib.__TS__ArraySplice
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["13"] = 2,["14"] = 2,["15"] = 2,["16"] = 3,["17"] = 3,["18"] = 4,["19"] = 4,["20"] = 5,["21"] = 5,["22"] = 5,["23"] = 6,["24"] = 7,["25"] = 7,["26"] = 7,["27"] = 7,["28"] = 8,["29"] = 8,["30"] = 8,["31"] = 9,["32"] = 9,["33"] = 11,["34"] = 12,["35"] = 12,["36"] = 13,["37"] = 13,["38"] = 15,["39"] = 16,["40"] = 16,["41"] = 17,["42"] = 17,["43"] = 17,["44"] = 18,["45"] = 18,["46"] = 18,["47"] = 19,["48"] = 19,["49"] = 20,["50"] = 20,["51"] = 20,["52"] = 20,["53"] = 23,["54"] = 23,["55"] = 23,["56"] = 33,["57"] = 33,["58"] = 24,["59"] = 25,["60"] = 26,["61"] = 27,["62"] = 28,["63"] = 29,["64"] = 30,["65"] = 31,["66"] = 33,["67"] = 35,["68"] = 36,["69"] = 37,["70"] = 38,["71"] = 39,["72"] = 41,["73"] = 41,["74"] = 41,["75"] = 41,["76"] = 41,["77"] = 42,["78"] = 42,["79"] = 42,["80"] = 42,["81"] = 42,["82"] = 43,["83"] = 43,["84"] = 43,["85"] = 43,["86"] = 43,["87"] = 45,["88"] = 45,["89"] = 45,["90"] = 45,["91"] = 45,["92"] = 45,["93"] = 45,["94"] = 46,["95"] = 47,["96"] = 47,["98"] = 45,["99"] = 45,["100"] = 50,["101"] = 50,["102"] = 50,["103"] = 50,["104"] = 50,["105"] = 51,["106"] = 51,["108"] = 50,["109"] = 50,["110"] = 53,["111"] = 53,["112"] = 53,["113"] = 53,["114"] = 53,["115"] = 53,["116"] = 53,["117"] = 54,["118"] = 54,["120"] = 53,["121"] = 53,["122"] = 35,["123"] = 58,["124"] = 59,["125"] = 60,["126"] = 61,["128"] = 58,["129"] = 65,["130"] = 66,["131"] = 67,["133"] = 68,["134"] = 69,["135"] = 69,["137"] = 70,["138"] = 71,["143"] = 74,["144"] = 65,["145"] = 77,["146"] = 78,["147"] = 79,["148"] = 79,["150"] = 80,["151"] = 81,["152"] = 81,["154"] = 83,["155"] = 84,["156"] = 86,["157"] = 86,["158"] = 86,["159"] = 86,["160"] = 86,["161"] = 86,["162"] = 86,["163"] = 87,["164"] = 88,["166"] = 90,["167"] = 90,["168"] = 91,["169"] = 92,["170"] = 92,["172"] = 90,["176"] = 94,["177"] = 94,["178"] = 95,["179"] = 96,["180"] = 96,["182"] = 94,["185"] = 99,["186"] = 100,["187"] = 101,["188"] = 102,["189"] = 103,["190"] = 77,["191"] = 106,["192"] = 107,["193"] = 108,["196"] = 109,["197"] = 110,["200"] = 112,["201"] = 112,["202"] = 112,["203"] = 112,["204"] = 112,["205"] = 112,["206"] = 113,["207"] = 114,["208"] = 116,["209"] = 117,["210"] = 122,["212"] = 106,["213"] = 126,["214"] = 127,["215"] = 128,["216"] = 129,["217"] = 130,["218"] = 130,["220"] = 132,["221"] = 132,["222"] = 132,["223"] = 132,["224"] = 133,["225"] = 134,["226"] = 135,["227"] = 135,["231"] = 139,["232"] = 140,["233"] = 142,["235"] = 143,["236"] = 144,["237"] = 144,["239"] = 146,["240"] = 147,["241"] = 148,["242"] = 149,["244"] = 151,["245"] = 152,["250"] = 156,["251"] = 157,["252"] = 158,["253"] = 158,["254"] = 158,["255"] = 158,["256"] = 158,["258"] = 126,["259"] = 166,["260"] = 167,["261"] = 168,["262"] = 168,["264"] = 169,["265"] = 170,["266"] = 170,["268"] = 171,["269"] = 171,["270"] = 171,["271"] = 171,["272"] = 171,["273"] = 171,["274"] = 171,["275"] = 171,["276"] = 172,["277"] = 166,["278"] = 175,["279"] = 176,["280"] = 177,["281"] = 178,["282"] = 180,["283"] = 181,["284"] = 182,["285"] = 183,["288"] = 187,["289"] = 187,["290"] = 187,["291"] = 187,["292"] = 187,["293"] = 187,["294"] = 187,["295"] = 194,["296"] = 195,["299"] = 196,["300"] = 187,["301"] = 187,["302"] = 175,["303"] = 201,["304"] = 207,["305"] = 208,["306"] = 209,["307"] = 210,["308"] = 211,["309"] = 211,["310"] = 211,["311"] = 211,["312"] = 211,["313"] = 211,["314"] = 212,["315"] = 212,["316"] = 212,["317"] = 212,["318"] = 212,["319"] = 212,["320"] = 212,["321"] = 212,["322"] = 219,["323"] = 219,["324"] = 219,["325"] = 219,["326"] = 221,["327"] = 222,["328"] = 223,["329"] = 223,["330"] = 223,["331"] = 223,["333"] = 225,["335"] = 228,["336"] = 229,["337"] = 230,["338"] = 230,["340"] = 231,["341"] = 232,["342"] = 233,["343"] = 234,["344"] = 234,["346"] = 235,["348"] = 238,["349"] = 238,["351"] = 239,["352"] = 240,["353"] = 241,["354"] = 242,["355"] = 243,["356"] = 243,["358"] = 245,["359"] = 246,["360"] = 247,["361"] = 247,["362"] = 247,["363"] = 247,["364"] = 247,["366"] = 201,["367"] = 255,["368"] = 261,["369"] = 261,["370"] = 261,["371"] = 261,["372"] = 261,["373"] = 261,["374"] = 261,["375"] = 268,["376"] = 255,["377"] = 274,["378"] = 275,["379"] = 277,["381"] = 278,["382"] = 279,["383"] = 280,["384"] = 280,["385"] = 280,["386"] = 280,["387"] = 280,["388"] = 280,["389"] = 280,["390"] = 286,["391"] = 287,["393"] = 289,["395"] = 292,["396"] = 297,["397"] = 299,["398"] = 300,["400"] = 303,["401"] = 303,["402"] = 303,["403"] = 303,["404"] = 303,["405"] = 303,["406"] = 304,["407"] = 304,["408"] = 304,["409"] = 304,["410"] = 304,["411"] = 304,["412"] = 304,["413"] = 304,["414"] = 304,["418"] = 314,["419"] = 274,["420"] = 317,["421"] = 318,["424"] = 319,["425"] = 320,["426"] = 322,["427"] = 323,["428"] = 324,["430"] = 327,["431"] = 328,["432"] = 329,["434"] = 317,["435"] = 333,["436"] = 334,["437"] = 335,["438"] = 336,["441"] = 338,["442"] = 339,["443"] = 340,["444"] = 341,["445"] = 342,["446"] = 343,["447"] = 344,["448"] = 344,["449"] = 344,["450"] = 344,["451"] = 344,["452"] = 344,["453"] = 344,["457"] = 349,["458"] = 351,["459"] = 355,["460"] = 356,["461"] = 356,["464"] = 333,["465"] = 360,["466"] = 361,["467"] = 362,["468"] = 363,["469"] = 365,["470"] = 366,["471"] = 367,["472"] = 368,["473"] = 370,["474"] = 376,["475"] = 377,["476"] = 378,["477"] = 379,["483"] = 385,["484"] = 385,["487"] = 388,["488"] = 389,["489"] = 390,["490"] = 391,["491"] = 392,["492"] = 393,["493"] = 393,["494"] = 393,["495"] = 393,["496"] = 393,["497"] = 393,["498"] = 393,["499"] = 393,["504"] = 397,["505"] = 399,["506"] = 400,["509"] = 402,["510"] = 403,["511"] = 406,["512"] = 407,["513"] = 408,["514"] = 409,["515"] = 410,["516"] = 411,["517"] = 412,["518"] = 413,["519"] = 413,["523"] = 417,["524"] = 419,["525"] = 420,["526"] = 421,["527"] = 422,["528"] = 423,["529"] = 423,["530"] = 423,["531"] = 423,["532"] = 423,["533"] = 423,["534"] = 423,["537"] = 427,["538"] = 428,["540"] = 430,["541"] = 431,["542"] = 432,["543"] = 433,["544"] = 435,["545"] = 436,["546"] = 437,["548"] = 360,["549"] = 445,["550"] = 446,["551"] = 447,["552"] = 448,["555"] = 450,["556"] = 451,["557"] = 452,["558"] = 453,["559"] = 454,["560"] = 454,["561"] = 456,["562"] = 456,["563"] = 456,["564"] = 456,["565"] = 456,["566"] = 456,["567"] = 454,["568"] = 454,["571"] = 466,["572"] = 466,["573"] = 466,["574"] = 466,["575"] = 467,["576"] = 467,["577"] = 467,["578"] = 467,["579"] = 468,["581"] = 445,["582"] = 472,["583"] = 473,["584"] = 474,["585"] = 475,["586"] = 475,["590"] = 478,["591"] = 479,["592"] = 479,["593"] = 479,["594"] = 479,["595"] = 479,["596"] = 479,["597"] = 479,["598"] = 480,["599"] = 481,["600"] = 482,["601"] = 482,["602"] = 482,["603"] = 482,["604"] = 482,["605"] = 482,["609"] = 486,["610"] = 472});
local ____exports = {}
local ____bosses_catalog = require("data.bosses_catalog")
local EVO_BOSSES_CATALOG = ____bosses_catalog.EVO_BOSSES_CATALOG
local getBossDefinition = ____bosses_catalog.getBossDefinition
local ____game_constants = require("data.game_constants")
local EVO_CONSTANTS = ____game_constants.EVO_CONSTANTS
local ____HeroAppearance = require("lib.HeroAppearance")
local HeroAppearance = ____HeroAppearance.HeroAppearance
local ____boss_combat = require("systems.boss.boss_combat")
local pickRandomBossSpawnOrigin = ____boss_combat.pickRandomBossSpawnOrigin
local tickBossRoamingAI = ____boss_combat.tickBossRoamingAI
local ____boss_progression = require("systems.boss.boss_progression")
local applyBossMutations = ____boss_progression.applyBossMutations
local computeLobbyPowerIndex = ____boss_progression.computeLobbyPowerIndex
local dropBossCore = ____boss_progression.dropBossCore
local equipPurchasedItems = ____boss_progression.equipPurchasedItems
local grantBossProgress = ____boss_progression.grantBossProgress
local syncBossAbilitiesLevel = ____boss_progression.syncBossAbilitiesLevel
local syncBossCatchupOnSpawn = ____boss_progression.syncBossCatchupOnSpawn
local tickBossLiveCatchup = ____boss_progression.tickBossLiveCatchup
local upgradeBossHeroAbilities = ____boss_progression.upgradeBossHeroAbilities
local ____boss_tactics = require("systems.boss.boss_tactics")
local applyBossPlaystyleAppearance = ____boss_tactics.applyBossPlaystyleAppearance
local pickSmartWaypoint = ____boss_tactics.pickSmartWaypoint
local recordBossIncomingThreat = ____boss_tactics.recordBossIncomingThreat
local recordBossMapHotspot = ____boss_tactics.recordBossMapHotspot
local ____boss_types = require("systems.boss.boss_types")
local BOSS_AI_TICK_SECONDS = ____boss_types.BOSS_AI_TICK_SECONDS
local BOSS_CREEP_XP_MULTIPLIER = ____boss_types.BOSS_CREEP_XP_MULTIPLIER
local BOSS_DEAD_PASSIVE_RATIO = ____boss_types.BOSS_DEAD_PASSIVE_RATIO
local BOSS_HERO_KILL_GOLD = ____boss_types.BOSS_HERO_KILL_GOLD
local BOSS_HERO_KILL_XP = ____boss_types.BOSS_HERO_KILL_XP
local BOSS_PASSIVE_GOLD_PER_SEC = ____boss_types.BOSS_PASSIVE_GOLD_PER_SEC
local BOSS_PASSIVE_XP_PER_SEC = ____boss_types.BOSS_PASSIVE_XP_PER_SEC
local BOSS_TEAM = ____boss_types.BOSS_TEAM
local computeBossScale = ____boss_types.computeBossScale
local createBossRuntime = ____boss_types.createBossRuntime
local discoverBossMapPositions = ____boss_types.discoverBossMapPositions
local getBossRequiredXp = ____boss_types.getBossRequiredXp
local resetBossCombatState = ____boss_types.resetBossCombatState
local updateBossMinimapVision = ____boss_types.updateBossMinimapVision
____exports.BossManager = __TS__Class()
local BossManager = ____exports.BossManager
BossManager.name = "BossManager"
function BossManager.prototype.____constructor(self, eventBus)
    self.eventBus = eventBus
    self.bosses = __TS__New(Map)
    self.entIndexToBossId = __TS__New(Map)
    self.patrolWaypoints = {}
    self.bossSpawnPoints = {}
    self.fountainPositions = {}
    self.activeBossIds = {}
    self.thinkerStarted = false
    self.devSpawned = false
end
function BossManager.prototype.init(self)
    local discovered = discoverBossMapPositions(nil)
    self.fountainPositions = discovered.fountainPositions
    self.bossSpawnPoints = discovered.bossSpawnPoints
    self.patrolWaypoints = discovered.patrolWaypoints
    ListenToGameEvent(
        "game_rules_state_change",
        function() return self:onGameStateChange() end,
        nil
    )
    ListenToGameEvent(
        "entity_killed",
        function(event) return self:onEntityKilled(event) end,
        nil
    )
    ListenToGameEvent(
        "entity_hurt",
        function(event) return self:onEntityHurt(event) end,
        nil
    )
    self.eventBus:on(
        "boss_event",
        function(____, ____bindingPattern0)
            local event
            local bossId
            bossId = ____bindingPattern0.bossId
            event = ____bindingPattern0.event
            if event == "announced" and not __TS__ArrayIncludes(self.activeBossIds, bossId) then
                local ____self_activeBossIds_0 = self.activeBossIds
                ____self_activeBossIds_0[#____self_activeBossIds_0 + 1] = bossId
            end
        end
    )
    self.eventBus:on(
        "phase_changed",
        function(____, ____bindingPattern0)
            local newPhase
            newPhase = ____bindingPattern0.newPhase
            if newPhase == "SURFACE" then
                self:spawnMatchBosses()
            end
        end
    )
    self.eventBus:on(
        "dev_command",
        function(____, ____bindingPattern0)
            local args
            local command
            command = ____bindingPattern0.command
            args = ____bindingPattern0.args
            if command == "-evo_boss" then
                self:onDevBossCommand(args)
            end
        end
    )
end
function BossManager.prototype.onGameStateChange(self)
    if GameRules:State_Get() == 10 and IsInToolsMode() and not self.devSpawned then
        self.devSpawned = true
        self:spawnMatchBosses()
    end
end
function BossManager.prototype.getStrongestAliveBoss(self)
    local best
    for ____, runtime in __TS__Iterator(self.bosses:values()) do
        do
            local unit = runtime.unit
            if not unit or unit:IsNull() or not IsValidEntity(unit) or not unit:IsAlive() then
                goto __continue16
            end
            if not best or runtime.level > best.level then
                best = {bossId = runtime.definition.id, unit = unit, level = runtime.level}
            end
        end
        ::__continue16::
    end
    return best
end
function BossManager.prototype.prepareBossForArena(self, bossId, spawnPos, lookTarget)
    local runtime = self.bosses:get(bossId)
    if not runtime then
        return nil
    end
    local unit = runtime.unit
    if not unit or unit:IsNull() or not IsValidEntity(unit) or not unit:IsAlive() then
        return nil
    end
    local returnPos = unit:GetAbsOrigin()
    resetBossCombatState(nil, runtime)
    unit:Purge(
        false,
        true,
        false,
        true,
        true
    )
    unit:SetHealth(unit:GetMaxHealth())
    unit:SetMana(unit:GetMaxMana())
    do
        local i = 0
        while i < unit:GetAbilityCount() do
            local ability = unit:GetAbilityByIndex(i)
            if ability and not ability:IsNull() then
                ability:EndCooldown()
            end
            i = i + 1
        end
    end
    do
        local slot = 0
        while slot < 9 do
            local item = unit:GetItemInSlot(slot)
            if item and not item:IsNull() then
                item:EndCooldown()
            end
            slot = slot + 1
        end
    end
    FindClearSpaceForUnit(unit, spawnPos, true)
    unit:Stop()
    local dir = Vector(lookTarget.x - spawnPos.x, lookTarget.y - spawnPos.y, 0):Normalized()
    unit:SetForwardVector(dir)
    return returnPos
end
function BossManager.prototype.returnBossFromArena(self, bossId, returnPos, bossWon)
    local runtime = self.bosses:get(bossId)
    if not runtime then
        return
    end
    local unit = runtime.unit
    if not unit or unit:IsNull() or not IsValidEntity(unit) or not unit:IsAlive() then
        return
    end
    resetBossCombatState(
        nil,
        runtime,
        returnPos,
        GameRules:GetDOTATime(false, false)
    )
    FindClearSpaceForUnit(unit, returnPos, true)
    unit:Stop()
    if bossWon then
        grantBossProgress(nil, runtime, EVO_CONSTANTS.BOSS_DUEL_DEFEAT_BONUS_XP, EVO_CONSTANTS.BOSS_DUEL_DEFEAT_BONUS_GOLD)
        self:triggerCourage(runtime)
    end
end
function BossManager.prototype.spawnMatchBosses(self)
    if #self.activeBossIds == 0 and #EVO_BOSSES_CATALOG > 0 then
        local forcedBossId = EVO_CONSTANTS.DEV_FORCE_BOSS_ID
        if IsInToolsMode() and forcedBossId ~= "" and getBossDefinition(nil, forcedBossId) then
            local ____self_activeBossIds_1 = self.activeBossIds
            ____self_activeBossIds_1[#____self_activeBossIds_1 + 1] = forcedBossId
        else
            local pool = __TS__ArrayMap(
                EVO_BOSSES_CATALOG,
                function(____, b) return b.id end
            )
            while #self.activeBossIds < EVO_CONSTANTS.BOSS_COUNT_PER_MATCH and #pool > 0 do
                local pick = RandomInt(0, #pool - 1)
                local ____self_activeBossIds_2 = self.activeBossIds
                ____self_activeBossIds_2[#____self_activeBossIds_2 + 1] = __TS__ArraySplice(pool, pick, 1)[1]
            end
        end
    end
    local idsToSpawn = self.activeBossIds
    local now = GameRules:GetDOTATime(false, false)
    for ____, bossId in ipairs(idsToSpawn) do
        do
            local def = getBossDefinition(nil, bossId)
            if not def then
                goto __continue37
            end
            local runtime = self.bosses:get(bossId)
            if not runtime then
                runtime = createBossRuntime(nil, def, now)
                self.bosses:set(bossId, runtime)
            end
            if not runtime.unit or runtime.unit:IsNull() or not IsValidEntity(runtime.unit) or not runtime.unit:IsAlive() then
                self:spawnBossUnit(runtime)
            end
        end
        ::__continue37::
    end
    if not self.thinkerStarted then
        self.thinkerStarted = true
        GameRules:GetGameModeEntity():SetContextThink(
            "EvoBossManagerThink",
            function() return self:onThink() end,
            BOSS_AI_TICK_SECONDS
        )
    end
end
function BossManager.prototype.setBossWearables(self, bossId, preset)
    local runtime = self.bosses:get(bossId)
    if not runtime then
        return false
    end
    local unit = runtime.unit
    if not unit or unit:IsNull() or not IsValidEntity(unit) then
        return false
    end
    HeroAppearance:applyPreset(
        unit,
        __TS__ObjectAssign(
            {},
            preset,
            {scale = computeBossScale(nil, runtime.definition, runtime.level)}
        )
    )
    return true
end
function BossManager.prototype.spawnBossUnit(self, runtime)
    local spawnOrigin = pickRandomBossSpawnOrigin(nil, runtime, self.bossSpawnPoints, self.fountainPositions)
    local now = GameRules:GetDOTATime(false, false)
    syncBossCatchupOnSpawn(nil, runtime, now)
    if runtime.unit and not runtime.unit:IsNull() and IsValidEntity(runtime.unit) and runtime.unit:IsHero() then
        runtime.unit:RespawnHero(false, false)
        FindClearSpaceForUnit(runtime.unit, spawnOrigin, true)
        self:finalizeSpawnedBoss(runtime, runtime.unit, now, false)
        return
    end
    CreateUnitByNameAsync(
        runtime.definition.unitName,
        spawnOrigin,
        true,
        nil,
        nil,
        BOSS_TEAM,
        function(unit)
            if not unit or unit:IsNull() or not IsValidEntity(unit) then
                return
            end
            self:finalizeSpawnedBoss(runtime, unit, now, true)
        end
    )
end
function BossManager.prototype.finalizeSpawnedBoss(self, runtime, unit, now, isFreshSpawn)
    runtime.unit = unit
    runtime.entIndex = unit:entindex()
    runtime.spawnTime = now
    runtime.respawnAtTime = nil
    resetBossCombatState(
        nil,
        runtime,
        unit:GetAbsOrigin(),
        now
    )
    runtime.targetWaypoint = pickSmartWaypoint(
        nil,
        runtime,
        unit:GetAbsOrigin(),
        now,
        self.patrolWaypoints,
        self.fountainPositions
    )
    self.entIndexToBossId:set(
        unit:entindex(),
        runtime.definition.id
    )
    local targetScale = computeBossScale(nil, runtime.definition, runtime.level)
    if runtime.definition.appearance then
        HeroAppearance:applyPreset(
            unit,
            __TS__ObjectAssign({}, runtime.definition.appearance, {scale = targetScale})
        )
    else
        unit:SetModelScale(targetScale)
    end
    if unit:IsHero() then
        unit:SetRespawnsDisabled(true)
        while unit:GetLevel() < runtime.level do
            unit:HeroLevelUp(false)
        end
        upgradeBossHeroAbilities(nil, unit, runtime.definition, runtime)
    elseif unit:IsCreature() then
        local delta = runtime.level - unit:GetLevel()
        if delta > 0 then
            unit:CreatureLevelUp(delta)
        end
        syncBossAbilitiesLevel(nil, unit, runtime.level)
    end
    if isFreshSpawn then
        equipPurchasedItems(nil, unit, runtime)
    end
    applyBossPlaystyleAppearance(nil, runtime, unit)
    local lobbyIndex = computeLobbyPowerIndex(nil)
    unit:AddNewModifier(unit, nil, "modifier_evo_boss_resilience", {lobby_tier = lobbyIndex.targetTier})
    applyBossMutations(nil, runtime, unit, lobbyIndex.targetTier)
    if runtime.inCourage then
        unit:AddNewModifier(unit, nil, "modifier_evo_boss_courage", {})
    end
    self:emitBossAnnouncement(runtime, "spawned")
    if IsInToolsMode() then
        GameRules:SendCustomMessage(
            ((("[Evo] Third-Party Boss spawned: " .. runtime.definition.id) .. " (Lv.") .. tostring(runtime.level)) .. ")",
            0,
            0
        )
    end
end
function BossManager.prototype.emitBossAnnouncement(self, runtime, event, killerTeam, killerPlayerId)
    self.eventBus:emit("boss_event", {
        bossId = runtime.definition.id,
        level = runtime.level,
        event = event,
        killerTeam = killerTeam,
        killerPlayerId = killerPlayerId
    })
    CustomGameEventManager:Send_ServerToAllClients("evo_boss_announcement", {boss_id = runtime.definition.id, level = runtime.level, event = event})
end
function BossManager.prototype.onThink(self)
    local now = GameRules:GetDOTATime(false, false)
    for ____, runtime in __TS__Iterator(self.bosses:values()) do
        do
            local unit = runtime.unit
            if not unit or unit:IsNull() or not IsValidEntity(unit) or not unit:IsAlive() then
                grantBossProgress(
                    nil,
                    runtime,
                    BOSS_PASSIVE_XP_PER_SEC * BOSS_AI_TICK_SECONDS * BOSS_DEAD_PASSIVE_RATIO,
                    BOSS_PASSIVE_GOLD_PER_SEC * BOSS_AI_TICK_SECONDS * BOSS_DEAD_PASSIVE_RATIO,
                    true
                )
                if runtime.respawnAtTime ~= nil and now >= runtime.respawnAtTime then
                    self:spawnBossUnit(runtime)
                end
                goto __continue63
            end
            grantBossProgress(nil, runtime, BOSS_PASSIVE_XP_PER_SEC * BOSS_AI_TICK_SECONDS, BOSS_PASSIVE_GOLD_PER_SEC * BOSS_AI_TICK_SECONDS)
            tickBossLiveCatchup(nil, runtime, unit, now)
            if not runtime.inCourage and now - runtime.spawnTime >= EVO_CONSTANTS.BOSS_COURAGE_TIME_SECONDS then
                self:triggerCourage(runtime)
            end
            updateBossMinimapVision(
                nil,
                runtime,
                unit:GetAbsOrigin(),
                now
            )
            tickBossRoamingAI(
                nil,
                runtime,
                unit,
                now,
                self.fountainPositions,
                self.bossSpawnPoints,
                self.patrolWaypoints
            )
        end
        ::__continue63::
    end
    return BOSS_AI_TICK_SECONDS
end
function BossManager.prototype.triggerCourage(self, runtime)
    if runtime.inCourage then
        return
    end
    runtime.inCourage = true
    runtime.retreating = false
    local unit = runtime.unit
    if unit and not unit:IsNull() and IsValidEntity(unit) and unit:IsAlive() then
        unit:AddNewModifier(unit, nil, "modifier_evo_boss_courage", {})
    end
    self:emitBossAnnouncement(runtime, "courage")
    if IsInToolsMode() then
        GameRules:SendCustomMessage(("[Evo] " .. runtime.definition.id) .. " entered COURAGE mode!", 0, 0)
    end
end
function BossManager.prototype.onEntityHurt(self, event)
    local victimIndex = event.entindex_killed
    local attackerIndex = event.entindex_attacker
    if victimIndex == nil or attackerIndex == nil then
        return
    end
    local now = GameRules:GetDOTATime(false, false)
    local bossId = self.entIndexToBossId:get(victimIndex)
    local attacker = EntIndexToHScript(attackerIndex)
    if bossId ~= nil then
        local runtime = self.bosses:get(bossId)
        if runtime and attacker and not attacker:IsNull() and IsValidEntity(attacker) and attacker:IsBaseNPC() then
            recordBossIncomingThreat(
                nil,
                runtime,
                attacker,
                event.damage or 1,
                now
            )
        end
        return
    end
    local victim = EntIndexToHScript(victimIndex)
    if victim and not victim:IsNull() and IsValidEntity(victim) and victim:IsBaseNPC() and victim:IsRealHero() and attacker and not attacker:IsNull() and IsValidEntity(attacker) and attacker:IsBaseNPC() and attacker:IsRealHero() and victim:GetTeamNumber() ~= attacker:GetTeamNumber() then
        local fightPos = victim:GetAbsOrigin()
        for ____, runtime in __TS__Iterator(self.bosses:values()) do
            recordBossMapHotspot(nil, runtime, fightPos, now)
        end
    end
end
function BossManager.prototype.onEntityKilled(self, event)
    local killedIndex = event.entindex_killed
    local killerIndex = event.entindex_attacker
    local now = GameRules:GetDOTATime(false, false)
    if killerIndex ~= nil then
        local killerBossId = self.entIndexToBossId:get(killerIndex)
        if killerBossId == nil then
            local attackerEnt = EntIndexToHScript(killerIndex)
            if attackerEnt and not attackerEnt:IsNull() and IsValidEntity(attackerEnt) and attackerEnt:IsBaseNPC() and attackerEnt:GetTeamNumber() == BOSS_TEAM then
                local attackerName = attackerEnt:GetUnitName()
                for ____, runtime in __TS__Iterator(self.bosses:values()) do
                    if runtime.definition.unitName == attackerName then
                        killerBossId = runtime.definition.id
                        break
                    end
                end
            end
        end
        if killerBossId ~= nil then
            self:handleBossScoredKill(killerBossId, killedIndex)
        end
    end
    local deadBossId = self.entIndexToBossId:get(killedIndex)
    if deadBossId == nil then
        local killedEnt = EntIndexToHScript(killedIndex)
        if killedEnt and not killedEnt:IsNull() and IsValidEntity(killedEnt) and killedEnt:IsBaseNPC() and killedEnt:IsRealHero() then
            local deathPos = killedEnt:GetAbsOrigin()
            for ____, runtime in __TS__Iterator(self.bosses:values()) do
                recordBossMapHotspot(
                    nil,
                    runtime,
                    deathPos,
                    now,
                    2
                )
            end
        end
        return
    end
    self.entIndexToBossId:delete(killedIndex)
    local runtime = self.bosses:get(deadBossId)
    if not runtime then
        return
    end
    local deadUnit = EntIndexToHScript(killedIndex)
    local dropOrigin = deadUnit and not deadUnit:IsNull() and IsValidEntity(deadUnit) and deadUnit:GetAbsOrigin() or Vector(0, 0, 128)
    local killerTeam
    local killerPlayerId
    if killerIndex ~= nil then
        local attacker = EntIndexToHScript(killerIndex)
        if attacker and not attacker:IsNull() and IsValidEntity(attacker) and attacker:IsBaseNPC() then
            killerTeam = attacker:GetTeamNumber()
            local ownerId = attacker:GetPlayerOwnerID()
            if PlayerResource:IsValidPlayerID(ownerId) then
                killerPlayerId = ownerId
            end
        end
    end
    dropBossCore(nil, runtime.definition, dropOrigin, killerPlayerId)
    if killerPlayerId ~= nil and PlayerResource:IsValidPlayerID(killerPlayerId) then
        local killerHero = PlayerResource:GetSelectedHeroEntity(killerPlayerId)
        if killerHero and not killerHero:IsNull() and IsValidEntity(killerHero) then
            killerHero:ModifyGold(380 + runtime.level * 15, true, 12)
            killerHero:AddExperience(
                450 + runtime.level * 35,
                1,
                false,
                true,
                0
            )
        end
    end
    if not deadUnit or deadUnit:IsNull() or not IsValidEntity(deadUnit) or not deadUnit:IsBaseNPC() or not deadUnit:IsHero() then
        runtime.unit = nil
    end
    runtime.entIndex = nil
    runtime.inCourage = false
    resetBossCombatState(nil, runtime)
    runtime.respawnAtTime = now + EVO_CONSTANTS.BOSS_RESPAWN_SECONDS
    self:emitBossAnnouncement(runtime, "killed", killerTeam, killerPlayerId)
    if IsInToolsMode() then
        GameRules:SendCustomMessage(("[Evo] Boss " .. runtime.definition.id) .. " slain! Aghanim's Shard & Boss Reward Chest dropped!", 0, 0)
    end
end
function BossManager.prototype.handleBossScoredKill(self, killerBossId, killedIndex)
    local killerBoss = self.bosses:get(killerBossId)
    local victim = EntIndexToHScript(killedIndex)
    if not killerBoss or not victim or victim:IsNull() or not IsValidEntity(victim) or not victim:IsBaseNPC() then
        return
    end
    if victim:IsRealHero() then
        grantBossProgress(nil, killerBoss, BOSS_HERO_KILL_XP, BOSS_HERO_KILL_GOLD)
        local victimPid = victim:GetPlayerOwnerID()
        if PlayerResource:IsValidPlayerID(victimPid) then
            CustomGameEventManager:Send_ServerToAllClients(
                "evo_boss_killed_hero",
                {
                    boss_id = killerBossId,
                    boss_unit = killerBoss.definition.unitName,
                    victim_player_id = victimPid,
                    victim_hero = victim:GetUnitName(),
                    gold = BOSS_HERO_KILL_GOLD
                }
            )
        end
    else
        local creepXp = math.max(
            15,
            math.floor(victim:GetDeathXP() * BOSS_CREEP_XP_MULTIPLIER)
        )
        local creepGold = math.max(
            15,
            victim:GetGoldBounty()
        )
        grantBossProgress(nil, killerBoss, creepXp, creepGold)
    end
end
function BossManager.prototype.onDevBossCommand(self, args)
    local sub = string.lower(args[1] or "")
    if sub == "courage" then
        for ____, runtime in __TS__Iterator(self.bosses:values()) do
            self:triggerCourage(runtime)
        end
        return
    end
    if sub == "lvl" then
        local targetLvl = math.min(
            EVO_CONSTANTS.BOSS_MAX_LEVEL,
            math.max(
                1,
                tonumber(args[2]) or 50
            )
        )
        local targetXp = getBossRequiredXp(nil, targetLvl)
        for ____, runtime in __TS__Iterator(self.bosses:values()) do
            grantBossProgress(
                nil,
                runtime,
                math.max(0, targetXp - runtime.xp),
                5000
            )
        end
        return
    end
    self:spawnMatchBosses()
end
return ____exports
