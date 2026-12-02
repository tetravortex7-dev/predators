local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local __TS__ArrayIncludes = ____lualib.__TS__ArrayIncludes
local __TS__Iterator = ____lualib.__TS__Iterator
local __TS__ArraySlice = ____lualib.__TS__ArraySlice
local __TS__ArrayMap = ____lualib.__TS__ArrayMap
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["13"] = 2,["14"] = 2,["15"] = 2,["16"] = 3,["17"] = 3,["18"] = 4,["19"] = 4,["20"] = 5,["21"] = 5,["22"] = 5,["23"] = 6,["24"] = 7,["25"] = 8,["26"] = 9,["27"] = 10,["28"] = 11,["29"] = 12,["30"] = 13,["31"] = 14,["32"] = 15,["33"] = 17,["34"] = 18,["35"] = 19,["36"] = 20,["37"] = 21,["38"] = 23,["39"] = 25,["40"] = 26,["41"] = 27,["42"] = 28,["43"] = 29,["44"] = 30,["45"] = 31,["46"] = 32,["47"] = 35,["48"] = 36,["49"] = 37,["50"] = 38,["51"] = 39,["52"] = 40,["53"] = 43,["54"] = 43,["55"] = 43,["56"] = 53,["57"] = 53,["58"] = 44,["59"] = 45,["60"] = 46,["61"] = 47,["62"] = 48,["63"] = 49,["64"] = 50,["65"] = 51,["66"] = 53,["67"] = 55,["68"] = 56,["69"] = 57,["70"] = 58,["71"] = 59,["72"] = 61,["73"] = 61,["74"] = 61,["75"] = 61,["76"] = 61,["77"] = 62,["78"] = 62,["79"] = 62,["80"] = 62,["81"] = 62,["82"] = 63,["83"] = 63,["84"] = 63,["85"] = 63,["86"] = 63,["87"] = 65,["88"] = 65,["89"] = 65,["90"] = 65,["91"] = 65,["92"] = 65,["93"] = 65,["94"] = 66,["95"] = 67,["96"] = 67,["98"] = 65,["99"] = 65,["100"] = 70,["101"] = 70,["102"] = 70,["103"] = 70,["104"] = 70,["105"] = 71,["106"] = 71,["108"] = 70,["109"] = 70,["110"] = 73,["111"] = 73,["112"] = 73,["113"] = 73,["114"] = 73,["115"] = 73,["116"] = 73,["117"] = 74,["118"] = 74,["120"] = 73,["121"] = 73,["122"] = 55,["123"] = 78,["124"] = 79,["125"] = 80,["126"] = 81,["128"] = 78,["129"] = 85,["130"] = 86,["131"] = 87,["133"] = 88,["134"] = 89,["135"] = 89,["137"] = 90,["138"] = 91,["143"] = 94,["144"] = 85,["145"] = 97,["146"] = 98,["147"] = 99,["148"] = 99,["150"] = 100,["151"] = 101,["152"] = 101,["154"] = 103,["155"] = 104,["156"] = 106,["157"] = 106,["158"] = 106,["159"] = 106,["160"] = 106,["161"] = 106,["162"] = 106,["163"] = 107,["164"] = 108,["166"] = 110,["167"] = 110,["168"] = 111,["169"] = 112,["170"] = 112,["172"] = 110,["176"] = 114,["177"] = 114,["178"] = 115,["179"] = 116,["180"] = 116,["182"] = 114,["185"] = 119,["186"] = 120,["187"] = 121,["188"] = 122,["189"] = 123,["190"] = 97,["191"] = 126,["192"] = 127,["193"] = 128,["196"] = 129,["197"] = 130,["200"] = 132,["201"] = 132,["202"] = 132,["203"] = 132,["204"] = 132,["205"] = 132,["206"] = 133,["207"] = 134,["208"] = 136,["209"] = 137,["210"] = 142,["212"] = 126,["213"] = 146,["214"] = 147,["215"] = 150,["216"] = 150,["217"] = 150,["218"] = 151,["219"] = 153,["221"] = 154,["222"] = 155,["223"] = 155,["225"] = 157,["226"] = 158,["227"] = 159,["228"] = 160,["230"] = 162,["231"] = 163,["236"] = 167,["237"] = 168,["238"] = 169,["239"] = 169,["240"] = 169,["241"] = 169,["242"] = 169,["244"] = 146,["245"] = 177,["246"] = 178,["247"] = 179,["248"] = 179,["250"] = 180,["251"] = 181,["252"] = 181,["254"] = 182,["255"] = 182,["256"] = 182,["257"] = 182,["258"] = 182,["259"] = 182,["260"] = 182,["261"] = 182,["262"] = 183,["263"] = 177,["264"] = 186,["265"] = 187,["266"] = 188,["267"] = 189,["268"] = 191,["269"] = 192,["270"] = 193,["271"] = 194,["274"] = 198,["275"] = 198,["276"] = 198,["277"] = 198,["278"] = 198,["279"] = 198,["280"] = 198,["281"] = 205,["282"] = 206,["285"] = 207,["286"] = 198,["287"] = 198,["288"] = 186,["289"] = 212,["290"] = 218,["291"] = 219,["292"] = 220,["293"] = 221,["294"] = 222,["295"] = 222,["296"] = 222,["297"] = 222,["298"] = 222,["299"] = 222,["300"] = 223,["301"] = 223,["302"] = 223,["303"] = 223,["304"] = 223,["305"] = 223,["306"] = 223,["307"] = 223,["308"] = 230,["309"] = 230,["310"] = 230,["311"] = 230,["312"] = 232,["313"] = 233,["314"] = 234,["315"] = 234,["316"] = 234,["317"] = 234,["319"] = 236,["321"] = 239,["322"] = 240,["323"] = 241,["324"] = 241,["326"] = 242,["327"] = 243,["328"] = 244,["329"] = 245,["330"] = 245,["332"] = 246,["334"] = 249,["335"] = 249,["337"] = 250,["338"] = 251,["339"] = 252,["340"] = 253,["341"] = 254,["342"] = 254,["344"] = 256,["345"] = 257,["346"] = 258,["347"] = 258,["348"] = 258,["349"] = 258,["350"] = 258,["352"] = 212,["353"] = 266,["354"] = 272,["355"] = 272,["356"] = 272,["357"] = 272,["358"] = 272,["359"] = 272,["360"] = 272,["361"] = 279,["362"] = 266,["363"] = 285,["364"] = 286,["365"] = 288,["367"] = 289,["368"] = 290,["369"] = 291,["370"] = 291,["371"] = 291,["372"] = 291,["373"] = 291,["374"] = 291,["375"] = 291,["376"] = 297,["377"] = 298,["379"] = 300,["381"] = 303,["382"] = 308,["383"] = 310,["384"] = 311,["386"] = 314,["387"] = 314,["388"] = 314,["389"] = 314,["390"] = 314,["391"] = 314,["392"] = 315,["393"] = 315,["394"] = 315,["395"] = 315,["396"] = 315,["397"] = 315,["398"] = 315,["399"] = 315,["400"] = 315,["404"] = 325,["405"] = 285,["406"] = 328,["407"] = 329,["410"] = 330,["411"] = 331,["412"] = 333,["413"] = 334,["414"] = 335,["416"] = 338,["417"] = 339,["418"] = 340,["420"] = 328,["421"] = 344,["422"] = 345,["423"] = 346,["424"] = 347,["427"] = 349,["428"] = 350,["429"] = 351,["430"] = 352,["431"] = 353,["432"] = 354,["433"] = 355,["434"] = 355,["435"] = 355,["436"] = 355,["437"] = 355,["438"] = 355,["439"] = 355,["443"] = 360,["444"] = 362,["445"] = 366,["446"] = 367,["447"] = 367,["450"] = 344,["451"] = 371,["452"] = 372,["453"] = 373,["454"] = 374,["455"] = 376,["456"] = 377,["457"] = 378,["458"] = 379,["459"] = 381,["460"] = 387,["461"] = 388,["462"] = 389,["463"] = 390,["469"] = 396,["470"] = 396,["473"] = 399,["474"] = 400,["475"] = 401,["476"] = 402,["477"] = 403,["478"] = 404,["479"] = 404,["480"] = 404,["481"] = 404,["482"] = 404,["483"] = 404,["484"] = 404,["485"] = 404,["490"] = 408,["491"] = 410,["492"] = 411,["495"] = 413,["496"] = 414,["497"] = 417,["498"] = 418,["499"] = 419,["500"] = 420,["501"] = 421,["502"] = 422,["503"] = 423,["504"] = 424,["505"] = 424,["509"] = 428,["510"] = 430,["511"] = 431,["512"] = 432,["513"] = 433,["514"] = 434,["515"] = 434,["516"] = 434,["517"] = 434,["518"] = 434,["519"] = 434,["520"] = 434,["523"] = 438,["524"] = 439,["526"] = 441,["527"] = 442,["528"] = 443,["529"] = 444,["530"] = 446,["531"] = 447,["532"] = 448,["534"] = 371,["535"] = 456,["536"] = 457,["537"] = 458,["538"] = 459,["541"] = 461,["542"] = 462,["543"] = 463,["544"] = 464,["545"] = 465,["546"] = 465,["547"] = 467,["548"] = 467,["549"] = 467,["550"] = 467,["551"] = 467,["552"] = 467,["553"] = 465,["554"] = 465,["557"] = 477,["558"] = 477,["559"] = 477,["560"] = 477,["561"] = 478,["562"] = 478,["563"] = 478,["564"] = 478,["565"] = 479,["567"] = 456,["568"] = 483,["569"] = 484,["570"] = 485,["571"] = 486,["572"] = 486,["576"] = 489,["577"] = 490,["578"] = 490,["579"] = 490,["580"] = 490,["581"] = 490,["582"] = 490,["583"] = 490,["584"] = 491,["585"] = 492,["586"] = 493,["587"] = 493,["588"] = 493,["589"] = 493,["590"] = 493,["591"] = 493,["595"] = 497,["596"] = 483});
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
    local idsToSpawn = #self.activeBossIds > 0 and self.activeBossIds or __TS__ArrayMap(
        __TS__ArraySlice(EVO_BOSSES_CATALOG, 0, EVO_CONSTANTS.BOSS_COUNT_PER_MATCH),
        function(____, b) return b.id end
    )
    local now = GameRules:GetDOTATime(false, false)
    for ____, bossId in ipairs(idsToSpawn) do
        do
            local def = getBossDefinition(nil, bossId)
            if not def then
                goto __continue33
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
        ::__continue33::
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
        upgradeBossHeroAbilities(nil, unit, runtime.definition)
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
                goto __continue59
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
        ::__continue59::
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
