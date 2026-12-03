local ____lualib = require("lualib_bundle")
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign
local __TS__Iterator = ____lualib.__TS__Iterator
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local __TS__ArrayFrom = ____lualib.__TS__ArrayFrom
local __TS__ArrayIncludes = ____lualib.__TS__ArrayIncludes
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter
local __TS__ArrayMap = ____lualib.__TS__ArrayMap
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["13"] = 2,["14"] = 2,["15"] = 3,["16"] = 3,["17"] = 4,["18"] = 4,["19"] = 5,["20"] = 7,["21"] = 8,["22"] = 9,["23"] = 10,["24"] = 11,["25"] = 12,["26"] = 13,["27"] = 14,["28"] = 17,["29"] = 18,["30"] = 19,["31"] = 20,["32"] = 21,["33"] = 22,["34"] = 23,["35"] = 26,["36"] = 28,["37"] = 34,["40"] = 35,["43"] = 37,["44"] = 38,["45"] = 39,["46"] = 40,["47"] = 42,["48"] = 43,["49"] = 44,["50"] = 45,["51"] = 46,["52"] = 47,["54"] = 49,["55"] = 49,["56"] = 49,["57"] = 49,["58"] = 49,["59"] = 49,["60"] = 49,["61"] = 49,["62"] = 49,["63"] = 49,["65"] = 28,["66"] = 59,["67"] = 59,["68"] = 59,["70"] = 60,["71"] = 61,["72"] = 62,["75"] = 63,["77"] = 64,["78"] = 64,["79"] = 65,["80"] = 65,["81"] = 64,["84"] = 59,["85"] = 69,["86"] = 70,["87"] = 70,["88"] = 71,["91"] = 72,["92"] = 73,["93"] = 74,["94"] = 74,["95"] = 74,["96"] = 74,["97"] = 69,["98"] = 77,["99"] = 79,["100"] = 82,["102"] = 85,["103"] = 86,["104"] = 87,["105"] = 88,["106"] = 89,["110"] = 94,["113"] = 98,["114"] = 99,["115"] = 100,["116"] = 102,["117"] = 103,["118"] = 104,["119"] = 105,["120"] = 106,["121"] = 107,["123"] = 110,["124"] = 111,["125"] = 112,["127"] = 115,["128"] = 116,["129"] = 117,["130"] = 118,["131"] = 119,["132"] = 120,["133"] = 120,["134"] = 120,["135"] = 120,["136"] = 120,["139"] = 77,["140"] = 129,["141"] = 130,["142"] = 130,["144"] = 131,["145"] = 131,["147"] = 132,["148"] = 132,["150"] = 133,["151"] = 129,["152"] = 136,["153"] = 137,["154"] = 137,["156"] = 138,["157"] = 138,["159"] = 139,["160"] = 136,["161"] = 142,["162"] = 143,["163"] = 143,["164"] = 143,["166"] = 145,["167"] = 148,["168"] = 149,["170"] = 151,["171"] = 152,["172"] = 153,["177"] = 142,["178"] = 158,["179"] = 165,["180"] = 167,["181"] = 168,["182"] = 168,["183"] = 168,["184"] = 168,["185"] = 168,["186"] = 168,["187"] = 168,["188"] = 168,["189"] = 168,["190"] = 168,["191"] = 168,["192"] = 180,["193"] = 181,["195"] = 182,["196"] = 182,["198"] = 183,["199"] = 183,["201"] = 184,["202"] = 184,["204"] = 185,["205"] = 185,["206"] = 185,["207"] = 185,["211"] = 188,["212"] = 188,["213"] = 188,["215"] = 189,["216"] = 190,["217"] = 191,["218"] = 192,["219"] = 193,["221"] = 195,["223"] = 197,["224"] = 197,["226"] = 198,["227"] = 199,["228"] = 199,["230"] = 200,["231"] = 200,["233"] = 201,["234"] = 201,["236"] = 202,["237"] = 202,["238"] = 202,["239"] = 202,["240"] = 202,["241"] = 202,["243"] = 203,["247"] = 206,["248"] = 158,["249"] = 209,["250"] = 216,["251"] = 216,["253"] = 218,["254"] = 219,["255"] = 221,["256"] = 222,["257"] = 223,["258"] = 223,["259"] = 223,["260"] = 223,["261"] = 223,["262"] = 224,["263"] = 225,["264"] = 226,["265"] = 228,["266"] = 229,["267"] = 230,["268"] = 231,["269"] = 232,["270"] = 233,["271"] = 234,["273"] = 236,["274"] = 237,["276"] = 239,["277"] = 240,["279"] = 242,["280"] = 243,["282"] = 245,["283"] = 246,["285"] = 248,["286"] = 249,["287"] = 250,["289"] = 252,["290"] = 254,["291"] = 255,["292"] = 256,["295"] = 260,["296"] = 209,["297"] = 263,["298"] = 267,["299"] = 268,["301"] = 270,["302"] = 270,["304"] = 271,["305"] = 272,["306"] = 272,["308"] = 273,["309"] = 273,["310"] = 273,["311"] = 273,["312"] = 273,["314"] = 274,["315"] = 275,["316"] = 275,["318"] = 276,["319"] = 276,["321"] = 278,["322"] = 279,["323"] = 280,["324"] = 281,["325"] = 282,["326"] = 283,["330"] = 270,["333"] = 287,["334"] = 263,["335"] = 290,["336"] = 291,["337"] = 292,["338"] = 293,["340"] = 295,["341"] = 296,["342"] = 296,["343"] = 296,["344"] = 296,["345"] = 297,["346"] = 290,["347"] = 300,["348"] = 308,["349"] = 309,["350"] = 310,["351"] = 311,["353"] = 312,["354"] = 312,["356"] = 313,["357"] = 314,["358"] = 315,["359"] = 316,["363"] = 319,["364"] = 320,["365"] = 321,["366"] = 322,["367"] = 323,["368"] = 324,["369"] = 325,["370"] = 326,["371"] = 327,["374"] = 331,["375"] = 332,["376"] = 333,["377"] = 334,["380"] = 337,["381"] = 338,["382"] = 339,["385"] = 343,["386"] = 344,["387"] = 346,["389"] = 347,["390"] = 348,["391"] = 348,["393"] = 350,["394"] = 351,["395"] = 352,["396"] = 353,["398"] = 355,["399"] = 356,["401"] = 357,["402"] = 357,["404"] = 358,["405"] = 358,["406"] = 358,["407"] = 358,["408"] = 358,["409"] = 359,["410"] = 359,["415"] = 361,["416"] = 363,["417"] = 364,["418"] = 365,["423"] = 369,["424"] = 369,["426"] = 370,["427"] = 371,["429"] = 373,["430"] = 373,["431"] = 300,["432"] = 376,["433"] = 383,["434"] = 383,["435"] = 383,["436"] = 383,["437"] = 386,["438"] = 388,["439"] = 389,["440"] = 390,["441"] = 391,["442"] = 391,["443"] = 391,["444"] = 391,["445"] = 391,["448"] = 400,["449"] = 405,["450"] = 406,["451"] = 407,["452"] = 407,["453"] = 407,["454"] = 407,["455"] = 407,["458"] = 415,["459"] = 416,["461"] = 419,["462"] = 420,["463"] = 421,["464"] = 422,["465"] = 423,["468"] = 427,["469"] = 427,["470"] = 427,["471"] = 427,["472"] = 428,["473"] = 429,["474"] = 431,["475"] = 431,["476"] = 431,["477"] = 432,["478"] = 433,["479"] = 434,["480"] = 436,["481"] = 437,["482"] = 438,["484"] = 440,["485"] = 440,["487"] = 441,["488"] = 442,["489"] = 443,["490"] = 444,["492"] = 446,["495"] = 450,["496"] = 451,["497"] = 451,["498"] = 452,["499"] = 452,["500"] = 453,["501"] = 453,["503"] = 455,["504"] = 456,["505"] = 457,["508"] = 461,["509"] = 376,["510"] = 464,["511"] = 465,["512"] = 466,["513"] = 467,["514"] = 468,["516"] = 470,["517"] = 471,["519"] = 473,["520"] = 474,["521"] = 475,["522"] = 476,["523"] = 464});
local ____exports = {}
local ____game_constants = require("data.game_constants")
local EVO_PLAYABLE_TEAMS = ____game_constants.EVO_PLAYABLE_TEAMS
local ____HeroAppearance = require("lib.HeroAppearance")
local HeroAppearance = ____HeroAppearance.HeroAppearance
local ____boss_brain_registry = require("systems.boss.brains.boss_brain_registry")
local getBossBrain = ____boss_brain_registry.getBossBrain
local ____boss_types = require("systems.boss.boss_types")
local BOSS_HERO_AGGRO_RADIUS = ____boss_types.BOSS_HERO_AGGRO_RADIUS
local BOSS_HOTSPOT_MAX_DIST = ____boss_types.BOSS_HOTSPOT_MAX_DIST
local BOSS_HOTSPOT_MEMORY_SECONDS = ____boss_types.BOSS_HOTSPOT_MEMORY_SECONDS
local BOSS_PLAYSTYLE_SWITCH_COOLDOWN = ____boss_types.BOSS_PLAYSTYLE_SWITCH_COOLDOWN
local BOSS_PVP_WINDOW_SECONDS = ____boss_types.BOSS_PVP_WINDOW_SECONDS
local BOSS_TEAM = ____boss_types.BOSS_TEAM
local BOSS_THREAT_MEMORY_SECONDS = ____boss_types.BOSS_THREAT_MEMORY_SECONDS
local BOSS_WAYPOINT_COOLDOWN_SECONDS = ____boss_types.BOSS_WAYPOINT_COOLDOWN_SECONDS
local RETREAT_HP_THRESHOLD = ____boss_types.RETREAT_HP_THRESHOLD
local computeBossScale = ____boss_types.computeBossScale
local countLiveNeutralsNear = ____boss_types.countLiveNeutralsNear
local distance2D = ____boss_types.distance2D
local isCampUnlockedForBoss = ____boss_types.isCampUnlockedForBoss
local isHeroProtectedByFountain = ____boss_types.isHeroProtectedByFountain
local isNearAnyFountain = ____boss_types.isNearAnyFountain
____exports.countLiveNeutralsNear = countLiveNeutralsNear
function ____exports.recordBossIncomingThreat(self, runtime, attacker, damage, now)
    if not attacker or attacker:IsNull() or not IsValidEntity(attacker) or not attacker:IsRealHero() then
        return
    end
    if attacker:GetTeamNumber() == BOSS_TEAM then
        return
    end
    runtime.lastHeroDamageTime = now
    local idx = attacker:entindex()
    local existing = runtime.threatTable:get(idx)
    local pos = attacker:GetAbsOrigin()
    if existing then
        local decayed = now - existing.lastDamageTime > 4 and existing.damageDealt * 0.4 or existing.damageDealt
        existing.damageDealt = decayed + math.max(1, damage)
        existing.lastDamageTime = now
        existing.lastSeenTime = now
        existing.lastSeenPos = pos
    else
        runtime.threatTable:set(
            idx,
            {
                entIndex = idx,
                lastDamageTime = now,
                lastSeenTime = now,
                lastSeenPos = pos,
                damageDealt = math.max(1, damage)
            }
        )
    end
end
function ____exports.recordBossMapHotspot(self, runtime, pos, now, weight)
    if weight == nil then
        weight = 1
    end
    runtime.hotspotPos = pos
    runtime.hotspotTime = now
    if weight == 1 and now - runtime.lastPvpRecordTime < 1.5 then
        return
    end
    runtime.lastPvpRecordTime = now
    do
        local i = 0
        while i < weight do
            local ____runtime_pvpActivityTimestamps_0 = runtime.pvpActivityTimestamps
            ____runtime_pvpActivityTimestamps_0[#____runtime_pvpActivityTimestamps_0 + 1] = now
            i = i + 1
        end
    end
end
function ____exports.applyBossPlaystyleAppearance(self, runtime, unit)
    local ____opt_1 = runtime.definition.styleAppearances
    local presets = ____opt_1 and ____opt_1[runtime.playstyle]
    if not presets or #presets == 0 then
        return
    end
    local chosen = presets[RandomInt(0, #presets - 1) + 1]
    local scale = computeBossScale(nil, runtime.definition, runtime.level)
    HeroAppearance:applyPreset(
        unit,
        __TS__ObjectAssign({}, chosen, {scale = scale})
    )
end
function ____exports.evaluateBossPlaystyle(self, runtime, unit, now)
    while #runtime.pvpActivityTimestamps > 0 and now - runtime.pvpActivityTimestamps[1] > BOSS_PVP_WINDOW_SECONDS do
        table.remove(runtime.pvpActivityTimestamps, 1)
    end
    if runtime.inCourage then
        if runtime.playstyle ~= "BRUISER" then
            runtime.playstyle = "BRUISER"
            runtime.lastPlaystyleSwitchTime = now
            ____exports.applyBossPlaystyleAppearance(nil, runtime, unit)
        end
        return
    end
    if now - runtime.lastPlaystyleSwitchTime < BOSS_PLAYSTYLE_SWITCH_COOLDOWN then
        return
    end
    local pvpCount = #runtime.pvpActivityTimestamps
    local hpRatio = unit:GetHealthPercent() / 100
    local nextStyle = "BRUISER"
    if pvpCount <= 2 and now - runtime.spawnTime >= 35 then
        nextStyle = "GANKER"
    elseif pvpCount >= 7 or hpRatio < 0.55 and runtime.nextItemIndex < 3 then
        nextStyle = "FARMER"
    elseif runtime.nextItemIndex >= 3 and hpRatio >= 0.7 then
        nextStyle = "BRUISER"
    end
    local brain = getBossBrain(nil, runtime.definition.id)
    if (brain and brain.resolvePlaystyle) ~= nil then
        nextStyle = brain:resolvePlaystyle(runtime, unit, now, nextStyle)
    end
    if nextStyle ~= runtime.playstyle then
        runtime.playstyle = nextStyle
        runtime.lastPlaystyleSwitchTime = now
        ____exports.applyBossPlaystyleAppearance(nil, runtime, unit)
        if IsInToolsMode() then
            GameRules:SendCustomMessage(
                ((((("[Evo] " .. runtime.definition.id) .. " switched playstyle -> ") .. nextStyle) .. " (PvP=") .. tostring(pvpCount)) .. ")",
                0,
                0
            )
        end
    end
end
function ____exports.getPlaystyleAggroRadius(self, runtime)
    if runtime.inCourage then
        return FIND_UNITS_EVERYWHERE
    end
    if runtime.playstyle == "GANKER" then
        return 1700
    end
    if runtime.playstyle == "FARMER" then
        return 750
    end
    return math.max(BOSS_HERO_AGGRO_RADIUS, 1250)
end
function ____exports.getPlaystyleRetreatThreshold(self, runtime)
    if runtime.playstyle == "GANKER" then
        return 0.22
    end
    if runtime.playstyle == "FARMER" then
        return 0.34
    end
    return RETREAT_HP_THRESHOLD
end
function ____exports.pruneBossThreats(self, runtime, now)
    for ____, ____value in __TS__Iterator(runtime.threatTable:entries()) do
        local idx = ____value[1]
        local entry = ____value[2]
        do
            if now - entry.lastDamageTime > BOSS_THREAT_MEMORY_SECONDS and now - entry.lastSeenTime > BOSS_THREAT_MEMORY_SECONDS then
                runtime.threatTable:delete(idx)
                goto __continue31
            end
            local ent = EntIndexToHScript(idx)
            if not ent or ent:IsNull() or not IsValidEntity(ent) or not ent:IsBaseNPC() or not ent:IsAlive() then
                runtime.threatTable:delete(idx)
            end
        end
        ::__continue31::
    end
end
function ____exports.gatherBossHeroCandidates(self, runtime, unit, origin, now, fountainPositions)
    ____exports.pruneBossThreats(nil, runtime, now)
    local searchRadius = ____exports.getPlaystyleAggroRadius(nil, runtime)
    local found = FindUnitsInRadius(
        BOSS_TEAM,
        origin,
        nil,
        searchRadius,
        2,
        1,
        256,
        1,
        false
    )
    local byIndex = __TS__New(Map)
    for ____, h in ipairs(found) do
        do
            if not h or h:IsNull() or not IsValidEntity(h) or not h:IsAlive() then
                goto __continue36
            end
            if h:IsInvulnerable() or h:IsOutOfGame() then
                goto __continue36
            end
            if isHeroProtectedByFountain(nil, h, fountainPositions) then
                goto __continue36
            end
            byIndex:set(
                h:entindex(),
                h
            )
        end
        ::__continue36::
    end
    for ____, ____value in __TS__Iterator(runtime.threatTable:entries()) do
        local idx = ____value[1]
        local entry = ____value[2]
        do
            if byIndex:has(idx) then
                local h = byIndex:get(idx)
                if unit:CanEntityBeSeenByMyTeam(h) then
                    entry.lastSeenPos = h:GetAbsOrigin()
                    entry.lastSeenTime = now
                end
                goto __continue41
            end
            if now - entry.lastDamageTime > BOSS_THREAT_MEMORY_SECONDS then
                goto __continue41
            end
            local ent = EntIndexToHScript(idx)
            if not ent or ent:IsNull() or not IsValidEntity(ent) or not ent:IsBaseNPC() or not ent:IsAlive() then
                goto __continue41
            end
            if ent:IsInvulnerable() or ent:IsOutOfGame() then
                goto __continue41
            end
            if isHeroProtectedByFountain(nil, ent, fountainPositions) then
                goto __continue41
            end
            if distance2D(
                nil,
                origin,
                ent:GetAbsOrigin()
            ) > 2400 and not runtime.inCourage then
                goto __continue41
            end
            byIndex:set(idx, ent)
        end
        ::__continue41::
    end
    return __TS__ArrayFrom(byIndex:values())
end
function ____exports.selectSmartHeroTarget(self, runtime, origin, unit, heroes, now)
    if #heroes == 0 then
        return nil
    end
    local best
    local bestScore = -999999
    for ____, hero in ipairs(heroes) do
        local idx = hero:entindex()
        local dist = distance2D(
            nil,
            origin,
            hero:GetAbsOrigin()
        )
        local hpPct = hero:GetHealthPercent()
        local canSee = unit:CanEntityBeSeenByMyTeam(hero)
        local threat = runtime.threatTable:get(idx)
        local score = 0
        score = score + (canSee and 420 or 0)
        score = score + (100 - hpPct) * 8
        if hpPct <= 30 then
            score = score + 480
        elseif hpPct <= 50 then
            score = score + 180
        end
        if runtime.lastAttackTargetIndex == idx then
            score = score + 320
        end
        if threat and now - threat.lastDamageTime <= 5 then
            score = score + math.min(450, threat.damageDealt * 0.45)
        end
        if hero:IsIllusion() then
            score = score - 900
        end
        if hero:IsAttackImmune() then
            score = score - 550
        end
        local brain = getBossBrain(nil, runtime.definition.id)
        if (brain and brain.scoreHeroTarget) ~= nil then
            score = score + brain:scoreHeroTarget(runtime, unit, hero, dist)
        end
        score = score - dist * 0.45
        if score > bestScore then
            bestScore = score
            best = hero
        end
    end
    return best
end
function ____exports.pickGankTargetPosition(self, origin, fountainPositions)
    local bestPos
    local bestScore = -999999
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
                local hero = PlayerResource:GetSelectedHeroEntity(pid)
                if not hero or hero:IsNull() or not IsValidEntity(hero) or not hero:IsAlive() then
                    goto __continue63
                end
                if isHeroProtectedByFountain(nil, hero, fountainPositions) then
                    goto __continue63
                end
                local pos = hero:GetAbsOrigin()
                local dist = distance2D(nil, origin, pos)
                local score = (100 - hero:GetHealthPercent()) * 5 - dist * 0.35
                if score > bestScore then
                    bestScore = score
                    bestPos = pos
                end
            end
            ::__continue63::
            i = i + 1
        end
    end
    return bestPos
end
function ____exports.computeLeadPosition(self, origin, target, dist)
    local targetPos = target:GetAbsOrigin()
    if not target:IsMoving() or dist < 180 then
        return targetPos
    end
    local fwd = target:GetForwardVector()
    local leadDist = math.min(
        260,
        math.max(80, dist * 0.3)
    )
    return Vector(targetPos.x + fwd.x * leadDist, targetPos.y + fwd.y * leadDist, targetPos.z)
end
function ____exports.pickVectorRetreatPosition(self, origin, threats, matchTime, fountainPositions, bossSpawnPoints, patrolWaypoints)
    local threatX = 0
    local threatY = 0
    local threatCount = 0
    for ____, t in ipairs(threats) do
        do
            if not t or t:IsNull() or not IsValidEntity(t) or not t:IsAlive() then
                goto __continue72
            end
            local p = t:GetAbsOrigin()
            threatX = threatX + p.x
            threatY = threatY + p.y
            threatCount = threatCount + 1
        end
        ::__continue72::
    end
    local awayX = 0
    local awayY = 0
    if threatCount > 0 then
        local dx = origin.x - threatX / threatCount
        local dy = origin.y - threatY / threatCount
        local len = math.sqrt(dx * dx + dy * dy)
        if len > 1 then
            awayX = dx / len
            awayY = dy / len
        end
    end
    local candidates = {}
    for ____, wp in ipairs(patrolWaypoints) do
        if isCampUnlockedForBoss(nil, wp.campSize, matchTime) and not isNearAnyFountain(nil, wp.position, fountainPositions, 1600) then
            candidates[#candidates + 1] = wp.position
        end
    end
    for ____, sp in ipairs(bossSpawnPoints) do
        if not isNearAnyFountain(nil, sp.position, fountainPositions, 1600) then
            candidates[#candidates + 1] = sp.position
        end
    end
    local bestPos
    local bestScore = -999999
    for ____, pos in ipairs(candidates) do
        do
            local dist = distance2D(nil, origin, pos)
            if dist < 900 or dist > 3200 then
                goto __continue83
            end
            local score = 0
            if threatCount > 0 and (awayX ~= 0 or awayY ~= 0) then
                local dot = (pos.x - origin.x) / dist * awayX + (pos.y - origin.y) / dist * awayY
                score = score + dot * 1200
            end
            local minThreatDist = 99999
            for ____, t in ipairs(threats) do
                do
                    if not t or t:IsNull() or not IsValidEntity(t) or not t:IsAlive() then
                        goto __continue86
                    end
                    local td = distance2D(
                        nil,
                        pos,
                        t:GetAbsOrigin()
                    )
                    if td < minThreatDist then
                        minThreatDist = td
                    end
                end
                ::__continue86::
            end
            score = score + (math.min(2200, minThreatDist) * 0.5 - math.abs(dist - 1800) * 0.15)
            if score > bestScore then
                bestScore = score
                bestPos = pos
            end
        end
        ::__continue83::
    end
    if bestPos then
        return bestPos
    end
    if awayX ~= 0 or awayY ~= 0 then
        return Vector(origin.x + awayX * 1400, origin.y + awayY * 1400, origin.z)
    end
    local ____opt_7 = bossSpawnPoints[1]
    return ____opt_7 and ____opt_7.position or Vector(0, 0, 128)
end
function ____exports.pickSmartWaypoint(self, runtime, currentPos, matchTime, patrolWaypoints, fountainPositions)
    local unlocked = __TS__ArrayFilter(
        patrolWaypoints,
        function(____, w) return isCampUnlockedForBoss(nil, w.campSize, matchTime) and not isNearAnyFountain(nil, w.position, fountainPositions, 1550) end
    )
    local pool = #unlocked > 0 and unlocked or patrolWaypoints
    if runtime.playstyle == "GANKER" then
        local gankPos = ____exports.pickGankTargetPosition(nil, currentPos, fountainPositions)
        if gankPos then
            return {
                position = gankPos,
                campSize = "gank",
                key = "gank_" .. tostring(math.floor(matchTime))
            }
        end
    end
    if runtime.playstyle ~= "FARMER" and runtime.hotspotPos and matchTime - runtime.hotspotTime <= BOSS_HOTSPOT_MEMORY_SECONDS and not isNearAnyFountain(nil, runtime.hotspotPos, fountainPositions, 1650) then
        local hotspotDist = distance2D(nil, currentPos, runtime.hotspotPos)
        if hotspotDist >= 500 and hotspotDist <= BOSS_HOTSPOT_MAX_DIST then
            return {
                position = runtime.hotspotPos,
                campSize = "hotspot",
                key = "hotspot_" .. tostring(math.floor(runtime.hotspotTime))
            }
        end
    end
    if #pool == 1 then
        return pool[1]
    end
    local populated = {}
    for ____, wp in ipairs(pool) do
        local count = countLiveNeutralsNear(nil, wp.position, 600)
        if count > 0 then
            populated[#populated + 1] = {wp = wp, count = count}
        end
    end
    local candidates = #populated > 0 and populated or __TS__ArrayMap(
        pool,
        function(____, wp) return {wp = wp, count = 0} end
    )
    local best = candidates[1].wp
    local bestScore = -999999
    for ____, ____value in ipairs(candidates) do
        local wp = ____value.wp
        local count = ____value.count
        local dist = distance2D(nil, currentPos, wp.position)
        local lastVisited = runtime.visitedWaypoints:get(wp.key)
        local recentlyVisited = lastVisited ~= nil and matchTime - lastVisited < BOSS_WAYPOINT_COOLDOWN_SECONDS
        local score = RandomFloat(0, 180) + count * 70
        if count > 0 then
            score = score - dist * 0.22
        else
            if recentlyVisited then
                score = score - 1200
            end
            if dist < 600 then
                score = score - 900
            elseif dist <= 3000 then
                score = score + (450 - math.abs(dist - 1600) * 0.12)
            else
                score = score - (dist - 3000) * 0.2
            end
        end
        local farmBonus = runtime.playstyle == "FARMER" and 1.5 or 1
        if wp.campSize == "strong" then
            score = score + 260 * farmBonus
        elseif wp.campSize == "hard" then
            score = score + 200 * farmBonus
        elseif wp.campSize == "medium" then
            score = score + 120 * farmBonus
        end
        if score > bestScore then
            bestScore = score
            best = wp
        end
    end
    return best
end
function ____exports.detectBossStuck(self, runtime, origin, now)
    if not runtime.lastStuckCheckPos then
        runtime.lastStuckCheckPos = origin
        runtime.lastStuckCheckTime = now
        return false
    end
    if now - runtime.lastStuckCheckTime < 2.5 then
        return false
    end
    local moved = distance2D(nil, origin, runtime.lastStuckCheckPos)
    runtime.lastStuckCheckPos = origin
    runtime.lastStuckCheckTime = now
    return moved < 85
end
return ____exports
