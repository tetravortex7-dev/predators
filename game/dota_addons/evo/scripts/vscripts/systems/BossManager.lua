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
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["13"] = 2,["14"] = 2,["15"] = 2,["16"] = 3,["17"] = 3,["18"] = 4,["19"] = 4,["20"] = 5,["21"] = 5,["22"] = 5,["23"] = 6,["24"] = 7,["25"] = 7,["26"] = 7,["27"] = 7,["28"] = 8,["29"] = 8,["30"] = 8,["31"] = 9,["32"] = 9,["33"] = 11,["34"] = 12,["35"] = 12,["36"] = 13,["37"] = 13,["38"] = 15,["39"] = 16,["40"] = 16,["41"] = 17,["42"] = 17,["43"] = 17,["44"] = 18,["45"] = 18,["46"] = 18,["47"] = 19,["48"] = 19,["49"] = 20,["50"] = 20,["51"] = 20,["52"] = 20,["53"] = 23,["54"] = 23,["55"] = 23,["56"] = 33,["57"] = 33,["58"] = 24,["59"] = 25,["60"] = 26,["61"] = 27,["62"] = 28,["63"] = 29,["64"] = 30,["65"] = 31,["66"] = 33,["67"] = 35,["68"] = 36,["69"] = 37,["70"] = 38,["71"] = 39,["72"] = 41,["73"] = 41,["74"] = 41,["75"] = 41,["76"] = 41,["77"] = 42,["78"] = 42,["79"] = 42,["80"] = 42,["81"] = 42,["82"] = 43,["83"] = 43,["84"] = 43,["85"] = 43,["86"] = 43,["87"] = 45,["88"] = 45,["89"] = 45,["90"] = 45,["91"] = 45,["92"] = 45,["93"] = 45,["94"] = 46,["95"] = 47,["96"] = 47,["98"] = 45,["99"] = 45,["100"] = 50,["101"] = 50,["102"] = 50,["103"] = 50,["104"] = 50,["105"] = 51,["106"] = 51,["108"] = 50,["109"] = 50,["110"] = 53,["111"] = 53,["112"] = 53,["113"] = 53,["114"] = 53,["115"] = 53,["116"] = 53,["117"] = 54,["118"] = 54,["120"] = 53,["121"] = 53,["122"] = 35,["123"] = 58,["124"] = 59,["125"] = 60,["126"] = 61,["128"] = 58,["129"] = 65,["130"] = 66,["131"] = 67,["132"] = 68,["133"] = 69,["136"] = 72,["137"] = 73,["138"] = 74,["139"] = 75,["140"] = 76,["141"] = 77,["145"] = 81,["146"] = 65,["147"] = 84,["148"] = 85,["149"] = 86,["151"] = 87,["152"] = 88,["153"] = 88,["155"] = 89,["156"] = 90,["161"] = 93,["162"] = 84,["163"] = 96,["164"] = 97,["165"] = 98,["166"] = 98,["168"] = 99,["169"] = 100,["170"] = 100,["172"] = 102,["173"] = 103,["174"] = 105,["175"] = 105,["176"] = 105,["177"] = 105,["178"] = 105,["179"] = 105,["180"] = 105,["181"] = 106,["182"] = 107,["184"] = 109,["185"] = 109,["186"] = 110,["187"] = 111,["188"] = 111,["190"] = 109,["194"] = 113,["195"] = 113,["196"] = 114,["197"] = 115,["198"] = 115,["200"] = 113,["203"] = 118,["204"] = 119,["205"] = 120,["206"] = 121,["207"] = 122,["208"] = 96,["209"] = 125,["210"] = 126,["211"] = 127,["214"] = 128,["215"] = 129,["218"] = 131,["219"] = 131,["220"] = 131,["221"] = 131,["222"] = 131,["223"] = 131,["224"] = 132,["225"] = 133,["226"] = 135,["227"] = 136,["228"] = 141,["230"] = 125,["231"] = 145,["232"] = 146,["233"] = 147,["234"] = 148,["235"] = 149,["236"] = 149,["238"] = 151,["239"] = 151,["240"] = 151,["241"] = 151,["242"] = 152,["243"] = 153,["244"] = 154,["245"] = 154,["249"] = 158,["250"] = 159,["251"] = 161,["253"] = 162,["254"] = 163,["255"] = 163,["257"] = 165,["258"] = 166,["259"] = 167,["260"] = 168,["262"] = 170,["263"] = 171,["268"] = 175,["269"] = 176,["270"] = 177,["271"] = 177,["272"] = 177,["273"] = 177,["274"] = 177,["276"] = 145,["277"] = 185,["278"] = 186,["279"] = 187,["280"] = 187,["282"] = 188,["283"] = 189,["284"] = 189,["286"] = 190,["287"] = 190,["288"] = 190,["289"] = 190,["290"] = 190,["291"] = 190,["292"] = 190,["293"] = 190,["294"] = 191,["295"] = 185,["296"] = 194,["297"] = 195,["298"] = 196,["299"] = 197,["300"] = 199,["301"] = 200,["302"] = 201,["303"] = 202,["306"] = 206,["307"] = 206,["308"] = 206,["309"] = 206,["310"] = 206,["311"] = 206,["312"] = 206,["313"] = 213,["314"] = 214,["317"] = 215,["318"] = 206,["319"] = 206,["320"] = 194,["321"] = 220,["322"] = 226,["323"] = 227,["324"] = 228,["325"] = 229,["326"] = 230,["327"] = 230,["328"] = 230,["329"] = 230,["330"] = 230,["331"] = 230,["332"] = 231,["333"] = 231,["334"] = 231,["335"] = 231,["336"] = 231,["337"] = 231,["338"] = 231,["339"] = 231,["340"] = 238,["341"] = 238,["342"] = 238,["343"] = 238,["344"] = 240,["345"] = 241,["346"] = 242,["347"] = 242,["348"] = 242,["349"] = 242,["351"] = 244,["353"] = 247,["354"] = 248,["355"] = 249,["356"] = 249,["358"] = 250,["359"] = 251,["360"] = 252,["361"] = 253,["362"] = 253,["364"] = 254,["366"] = 257,["367"] = 257,["369"] = 258,["370"] = 259,["371"] = 260,["372"] = 261,["373"] = 262,["374"] = 262,["376"] = 264,["377"] = 265,["378"] = 266,["379"] = 266,["380"] = 266,["381"] = 266,["382"] = 266,["384"] = 220,["385"] = 274,["386"] = 280,["387"] = 280,["388"] = 280,["389"] = 280,["390"] = 280,["391"] = 280,["392"] = 280,["393"] = 287,["394"] = 274,["395"] = 293,["396"] = 294,["397"] = 296,["399"] = 297,["400"] = 298,["401"] = 299,["402"] = 299,["403"] = 299,["404"] = 299,["405"] = 299,["406"] = 299,["407"] = 299,["408"] = 305,["409"] = 306,["411"] = 308,["413"] = 311,["414"] = 316,["415"] = 318,["416"] = 319,["418"] = 322,["419"] = 322,["420"] = 322,["421"] = 322,["422"] = 322,["423"] = 322,["424"] = 323,["425"] = 323,["426"] = 323,["427"] = 323,["428"] = 323,["429"] = 323,["430"] = 323,["431"] = 323,["432"] = 323,["436"] = 333,["437"] = 293,["438"] = 336,["439"] = 337,["442"] = 338,["443"] = 339,["444"] = 341,["445"] = 342,["446"] = 343,["448"] = 346,["449"] = 347,["450"] = 348,["452"] = 336,["453"] = 352,["454"] = 353,["455"] = 354,["456"] = 355,["459"] = 357,["460"] = 358,["461"] = 359,["462"] = 360,["463"] = 361,["464"] = 362,["465"] = 363,["466"] = 363,["467"] = 363,["468"] = 363,["469"] = 363,["470"] = 363,["471"] = 363,["475"] = 368,["476"] = 370,["477"] = 374,["478"] = 375,["479"] = 375,["482"] = 352,["483"] = 379,["484"] = 380,["485"] = 381,["486"] = 382,["487"] = 384,["488"] = 385,["489"] = 386,["490"] = 387,["491"] = 389,["492"] = 395,["493"] = 396,["494"] = 397,["495"] = 398,["501"] = 404,["502"] = 404,["505"] = 407,["506"] = 408,["507"] = 409,["508"] = 410,["509"] = 411,["510"] = 412,["511"] = 412,["512"] = 412,["513"] = 412,["514"] = 412,["515"] = 412,["516"] = 412,["517"] = 412,["522"] = 416,["523"] = 418,["524"] = 419,["527"] = 421,["528"] = 422,["529"] = 425,["530"] = 426,["531"] = 427,["532"] = 428,["533"] = 429,["534"] = 430,["535"] = 431,["536"] = 432,["537"] = 432,["541"] = 436,["542"] = 438,["543"] = 439,["544"] = 440,["545"] = 441,["546"] = 442,["547"] = 442,["548"] = 442,["549"] = 442,["550"] = 442,["551"] = 442,["552"] = 442,["555"] = 446,["556"] = 447,["558"] = 449,["559"] = 450,["560"] = 451,["561"] = 452,["562"] = 454,["563"] = 455,["564"] = 456,["566"] = 379,["567"] = 464,["568"] = 465,["569"] = 466,["570"] = 467,["573"] = 469,["574"] = 470,["576"] = 472,["577"] = 472,["578"] = 472,["579"] = 472,["580"] = 473,["581"] = 473,["582"] = 473,["583"] = 473,["584"] = 474,["586"] = 464,["587"] = 478,["588"] = 479,["589"] = 480,["590"] = 481,["591"] = 481,["595"] = 484,["596"] = 485,["597"] = 485,["598"] = 485,["599"] = 485,["600"] = 485,["601"] = 485,["602"] = 485,["603"] = 486,["604"] = 487,["605"] = 488,["606"] = 488,["607"] = 488,["608"] = 488,["609"] = 488,["610"] = 488,["614"] = 492,["615"] = 478});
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
function BossManager.prototype.getBossInfoByEntity(self, entity)
    local entIndex = entity:entindex()
    for ____, runtime in __TS__Iterator(self.bosses:values()) do
        if runtime.entIndex == entIndex then
            return {bossId = runtime.definition.id, unitName = runtime.definition.unitName}
        end
    end
    local owner = entity:GetOwner()
    if owner and not owner:IsNull() and IsValidEntity(owner) then
        local ownerIdx = owner:entindex()
        for ____, runtime in __TS__Iterator(self.bosses:values()) do
            if runtime.entIndex == ownerIdx then
                return {bossId = runtime.definition.id, unitName = runtime.definition.unitName}
            end
        end
    end
    return nil
end
function BossManager.prototype.getStrongestAliveBoss(self)
    local best
    for ____, runtime in __TS__Iterator(self.bosses:values()) do
        do
            local unit = runtime.unit
            if not unit or unit:IsNull() or not IsValidEntity(unit) or not unit:IsAlive() then
                goto __continue24
            end
            if not best or runtime.level > best.level then
                best = {bossId = runtime.definition.id, unit = unit, level = runtime.level}
            end
        end
        ::__continue24::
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
                goto __continue45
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
        ::__continue45::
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
                goto __continue71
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
        ::__continue71::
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
