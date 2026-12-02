local ____lualib = require("lualib_bundle")
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign
local __TS__Iterator = ____lualib.__TS__Iterator
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local __TS__ArrayFrom = ____lualib.__TS__ArrayFrom
local __TS__ArrayIncludes = ____lualib.__TS__ArrayIncludes
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["12"] = 2,["13"] = 2,["14"] = 3,["15"] = 3,["16"] = 4,["17"] = 4,["18"] = 5,["19"] = 7,["20"] = 8,["21"] = 9,["22"] = 10,["23"] = 11,["24"] = 12,["25"] = 13,["26"] = 14,["27"] = 17,["28"] = 18,["29"] = 19,["30"] = 20,["31"] = 21,["32"] = 22,["33"] = 25,["34"] = 31,["37"] = 32,["40"] = 34,["41"] = 35,["42"] = 36,["43"] = 37,["44"] = 39,["45"] = 40,["46"] = 41,["47"] = 42,["48"] = 43,["49"] = 44,["51"] = 46,["52"] = 46,["53"] = 46,["54"] = 46,["55"] = 46,["56"] = 46,["57"] = 46,["58"] = 46,["59"] = 46,["60"] = 46,["62"] = 25,["63"] = 56,["64"] = 56,["65"] = 56,["67"] = 57,["68"] = 58,["69"] = 59,["72"] = 60,["74"] = 61,["75"] = 61,["76"] = 62,["77"] = 62,["78"] = 61,["81"] = 56,["82"] = 66,["83"] = 67,["84"] = 67,["85"] = 68,["88"] = 69,["89"] = 70,["90"] = 71,["91"] = 71,["92"] = 71,["93"] = 71,["94"] = 66,["95"] = 74,["96"] = 76,["97"] = 79,["99"] = 82,["100"] = 83,["101"] = 84,["102"] = 85,["103"] = 86,["107"] = 91,["110"] = 95,["111"] = 96,["112"] = 97,["113"] = 99,["114"] = 100,["115"] = 101,["116"] = 102,["117"] = 103,["118"] = 104,["120"] = 107,["121"] = 108,["122"] = 109,["124"] = 112,["125"] = 113,["126"] = 114,["127"] = 115,["128"] = 116,["129"] = 117,["130"] = 117,["131"] = 117,["132"] = 117,["133"] = 117,["136"] = 74,["137"] = 126,["138"] = 127,["139"] = 127,["141"] = 128,["142"] = 128,["144"] = 129,["145"] = 129,["147"] = 130,["148"] = 126,["149"] = 133,["150"] = 134,["151"] = 134,["153"] = 135,["154"] = 135,["156"] = 136,["157"] = 133,["158"] = 139,["159"] = 140,["160"] = 140,["161"] = 140,["163"] = 142,["164"] = 145,["165"] = 146,["167"] = 148,["168"] = 149,["169"] = 150,["174"] = 139,["175"] = 155,["176"] = 162,["177"] = 164,["178"] = 165,["179"] = 165,["180"] = 165,["181"] = 165,["182"] = 165,["183"] = 165,["184"] = 165,["185"] = 165,["186"] = 165,["187"] = 165,["188"] = 165,["189"] = 177,["190"] = 178,["192"] = 179,["193"] = 179,["195"] = 180,["196"] = 180,["198"] = 181,["199"] = 181,["201"] = 182,["202"] = 182,["203"] = 182,["204"] = 182,["208"] = 185,["209"] = 185,["210"] = 185,["212"] = 186,["213"] = 187,["214"] = 188,["215"] = 189,["216"] = 190,["218"] = 192,["220"] = 194,["221"] = 194,["223"] = 195,["224"] = 196,["225"] = 196,["227"] = 197,["228"] = 197,["230"] = 198,["231"] = 198,["233"] = 199,["234"] = 199,["235"] = 199,["236"] = 199,["237"] = 199,["238"] = 199,["240"] = 200,["244"] = 203,["245"] = 155,["246"] = 206,["247"] = 213,["248"] = 213,["250"] = 215,["251"] = 216,["252"] = 218,["253"] = 219,["254"] = 220,["255"] = 220,["256"] = 220,["257"] = 220,["258"] = 220,["259"] = 221,["260"] = 222,["261"] = 223,["262"] = 225,["263"] = 226,["264"] = 227,["265"] = 228,["266"] = 229,["267"] = 230,["268"] = 231,["270"] = 233,["271"] = 234,["273"] = 236,["274"] = 237,["276"] = 239,["277"] = 240,["279"] = 242,["280"] = 243,["282"] = 245,["283"] = 246,["284"] = 247,["286"] = 249,["287"] = 251,["288"] = 252,["289"] = 253,["292"] = 257,["293"] = 206,["294"] = 260,["295"] = 264,["296"] = 265,["298"] = 267,["299"] = 267,["301"] = 268,["302"] = 269,["303"] = 269,["305"] = 270,["306"] = 270,["307"] = 270,["308"] = 270,["309"] = 270,["311"] = 271,["312"] = 272,["313"] = 272,["315"] = 273,["316"] = 273,["318"] = 275,["319"] = 276,["320"] = 277,["321"] = 278,["322"] = 279,["323"] = 280,["327"] = 267,["330"] = 284,["331"] = 260,["332"] = 287,["333"] = 288,["334"] = 289,["335"] = 290,["337"] = 292,["338"] = 293,["339"] = 293,["340"] = 293,["341"] = 293,["342"] = 294,["343"] = 287,["344"] = 297,["345"] = 305,["346"] = 306,["347"] = 307,["348"] = 308,["350"] = 309,["351"] = 309,["353"] = 310,["354"] = 311,["355"] = 312,["356"] = 313,["360"] = 316,["361"] = 317,["362"] = 318,["363"] = 319,["364"] = 320,["365"] = 321,["366"] = 322,["367"] = 323,["368"] = 324,["371"] = 328,["372"] = 329,["373"] = 330,["374"] = 331,["377"] = 334,["378"] = 335,["379"] = 336,["382"] = 340,["383"] = 341,["384"] = 343,["386"] = 344,["387"] = 345,["388"] = 345,["390"] = 347,["391"] = 348,["392"] = 349,["393"] = 350,["395"] = 352,["396"] = 353,["398"] = 354,["399"] = 354,["401"] = 355,["402"] = 355,["403"] = 355,["404"] = 355,["405"] = 355,["406"] = 356,["407"] = 356,["412"] = 358,["413"] = 360,["414"] = 361,["415"] = 362,["420"] = 366,["421"] = 366,["423"] = 367,["424"] = 368,["426"] = 370,["427"] = 370,["428"] = 297,["429"] = 373,["430"] = 380,["431"] = 380,["432"] = 380,["433"] = 380,["434"] = 383,["435"] = 385,["436"] = 386,["437"] = 387,["438"] = 388,["439"] = 388,["440"] = 388,["441"] = 388,["442"] = 388,["445"] = 397,["446"] = 402,["447"] = 403,["448"] = 404,["449"] = 404,["450"] = 404,["451"] = 404,["452"] = 404,["455"] = 412,["456"] = 413,["458"] = 416,["459"] = 417,["460"] = 419,["461"] = 420,["462"] = 421,["463"] = 422,["464"] = 424,["465"] = 425,["466"] = 425,["468"] = 426,["469"] = 427,["470"] = 428,["471"] = 429,["473"] = 431,["475"] = 434,["476"] = 435,["477"] = 435,["478"] = 436,["479"] = 436,["480"] = 437,["481"] = 437,["483"] = 439,["484"] = 440,["485"] = 441,["488"] = 445,["489"] = 373,["490"] = 448,["491"] = 449,["492"] = 450,["493"] = 451,["494"] = 452,["496"] = 454,["497"] = 455,["499"] = 457,["500"] = 458,["501"] = 459,["502"] = 460,["503"] = 448});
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
local distance2D = ____boss_types.distance2D
local isCampUnlockedForBoss = ____boss_types.isCampUnlockedForBoss
local isHeroProtectedByFountain = ____boss_types.isHeroProtectedByFountain
local isNearAnyFountain = ____boss_types.isNearAnyFountain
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
    local best = pool[RandomInt(0, #pool - 1) + 1]
    local bestScore = -999999
    for ____, wp in ipairs(pool) do
        local dist = distance2D(nil, currentPos, wp.position)
        local lastVisited = runtime.visitedWaypoints:get(wp.key)
        local recentlyVisited = lastVisited ~= nil and matchTime - lastVisited < BOSS_WAYPOINT_COOLDOWN_SECONDS
        local score = RandomFloat(0, 320)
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
