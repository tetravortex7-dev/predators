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
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["13"] = 2,["14"] = 2,["15"] = 3,["16"] = 3,["17"] = 4,["18"] = 4,["19"] = 5,["20"] = 7,["21"] = 8,["22"] = 9,["23"] = 10,["24"] = 11,["25"] = 12,["26"] = 13,["27"] = 14,["28"] = 17,["29"] = 18,["30"] = 19,["31"] = 20,["32"] = 21,["33"] = 22,["34"] = 25,["35"] = 31,["38"] = 32,["41"] = 34,["42"] = 35,["43"] = 36,["44"] = 37,["45"] = 39,["46"] = 40,["47"] = 41,["48"] = 42,["49"] = 43,["50"] = 44,["52"] = 46,["53"] = 46,["54"] = 46,["55"] = 46,["56"] = 46,["57"] = 46,["58"] = 46,["59"] = 46,["60"] = 46,["61"] = 46,["63"] = 25,["64"] = 56,["65"] = 56,["66"] = 56,["68"] = 57,["69"] = 58,["70"] = 59,["73"] = 60,["75"] = 61,["76"] = 61,["77"] = 62,["78"] = 62,["79"] = 61,["82"] = 56,["83"] = 66,["84"] = 67,["85"] = 67,["86"] = 68,["89"] = 69,["90"] = 70,["91"] = 71,["92"] = 71,["93"] = 71,["94"] = 71,["95"] = 66,["96"] = 74,["97"] = 76,["98"] = 79,["100"] = 82,["101"] = 83,["102"] = 84,["103"] = 85,["104"] = 86,["108"] = 91,["111"] = 95,["112"] = 96,["113"] = 97,["114"] = 99,["115"] = 100,["116"] = 101,["117"] = 102,["118"] = 103,["119"] = 104,["121"] = 107,["122"] = 108,["123"] = 109,["125"] = 112,["126"] = 113,["127"] = 114,["128"] = 115,["129"] = 116,["130"] = 117,["131"] = 117,["132"] = 117,["133"] = 117,["134"] = 117,["137"] = 74,["138"] = 126,["139"] = 127,["140"] = 127,["142"] = 128,["143"] = 128,["145"] = 129,["146"] = 129,["148"] = 130,["149"] = 126,["150"] = 133,["151"] = 134,["152"] = 134,["154"] = 135,["155"] = 135,["157"] = 136,["158"] = 133,["159"] = 139,["160"] = 140,["161"] = 140,["162"] = 140,["164"] = 142,["165"] = 145,["166"] = 146,["168"] = 148,["169"] = 149,["170"] = 150,["175"] = 139,["176"] = 155,["177"] = 162,["178"] = 164,["179"] = 165,["180"] = 165,["181"] = 165,["182"] = 165,["183"] = 165,["184"] = 165,["185"] = 165,["186"] = 165,["187"] = 165,["188"] = 165,["189"] = 165,["190"] = 177,["191"] = 178,["193"] = 179,["194"] = 179,["196"] = 180,["197"] = 180,["199"] = 181,["200"] = 181,["202"] = 182,["203"] = 182,["204"] = 182,["205"] = 182,["209"] = 185,["210"] = 185,["211"] = 185,["213"] = 186,["214"] = 187,["215"] = 188,["216"] = 189,["217"] = 190,["219"] = 192,["221"] = 194,["222"] = 194,["224"] = 195,["225"] = 196,["226"] = 196,["228"] = 197,["229"] = 197,["231"] = 198,["232"] = 198,["234"] = 199,["235"] = 199,["236"] = 199,["237"] = 199,["238"] = 199,["239"] = 199,["241"] = 200,["245"] = 203,["246"] = 155,["247"] = 206,["248"] = 213,["249"] = 213,["251"] = 215,["252"] = 216,["253"] = 218,["254"] = 219,["255"] = 220,["256"] = 220,["257"] = 220,["258"] = 220,["259"] = 220,["260"] = 221,["261"] = 222,["262"] = 223,["263"] = 225,["264"] = 226,["265"] = 227,["266"] = 228,["267"] = 229,["268"] = 230,["269"] = 231,["271"] = 233,["272"] = 234,["274"] = 236,["275"] = 237,["277"] = 239,["278"] = 240,["280"] = 242,["281"] = 243,["283"] = 245,["284"] = 246,["285"] = 247,["287"] = 249,["288"] = 251,["289"] = 252,["290"] = 253,["293"] = 257,["294"] = 206,["295"] = 260,["296"] = 264,["297"] = 265,["299"] = 267,["300"] = 267,["302"] = 268,["303"] = 269,["304"] = 269,["306"] = 270,["307"] = 270,["308"] = 270,["309"] = 270,["310"] = 270,["312"] = 271,["313"] = 272,["314"] = 272,["316"] = 273,["317"] = 273,["319"] = 275,["320"] = 276,["321"] = 277,["322"] = 278,["323"] = 279,["324"] = 280,["328"] = 267,["331"] = 284,["332"] = 260,["333"] = 287,["334"] = 288,["335"] = 289,["336"] = 290,["338"] = 292,["339"] = 293,["340"] = 293,["341"] = 293,["342"] = 293,["343"] = 294,["344"] = 287,["345"] = 297,["346"] = 305,["347"] = 306,["348"] = 307,["349"] = 308,["351"] = 309,["352"] = 309,["354"] = 310,["355"] = 311,["356"] = 312,["357"] = 313,["361"] = 316,["362"] = 317,["363"] = 318,["364"] = 319,["365"] = 320,["366"] = 321,["367"] = 322,["368"] = 323,["369"] = 324,["372"] = 328,["373"] = 329,["374"] = 330,["375"] = 331,["378"] = 334,["379"] = 335,["380"] = 336,["383"] = 340,["384"] = 341,["385"] = 343,["387"] = 344,["388"] = 345,["389"] = 345,["391"] = 347,["392"] = 348,["393"] = 349,["394"] = 350,["396"] = 352,["397"] = 353,["399"] = 354,["400"] = 354,["402"] = 355,["403"] = 355,["404"] = 355,["405"] = 355,["406"] = 355,["407"] = 356,["408"] = 356,["413"] = 358,["414"] = 360,["415"] = 361,["416"] = 362,["421"] = 366,["422"] = 366,["424"] = 367,["425"] = 368,["427"] = 370,["428"] = 370,["429"] = 297,["430"] = 373,["431"] = 373,["432"] = 373,["434"] = 374,["435"] = 374,["436"] = 374,["437"] = 374,["438"] = 374,["439"] = 374,["440"] = 374,["441"] = 374,["442"] = 374,["443"] = 374,["444"] = 374,["445"] = 385,["446"] = 386,["448"] = 387,["449"] = 387,["451"] = 388,["452"] = 388,["454"] = 389,["455"] = 389,["457"] = 390,["461"] = 392,["462"] = 373,["463"] = 395,["464"] = 402,["465"] = 402,["466"] = 402,["467"] = 402,["468"] = 405,["469"] = 407,["470"] = 408,["471"] = 409,["472"] = 410,["473"] = 410,["474"] = 410,["475"] = 410,["476"] = 410,["479"] = 419,["480"] = 424,["481"] = 425,["482"] = 426,["483"] = 426,["484"] = 426,["485"] = 426,["486"] = 426,["489"] = 434,["490"] = 435,["492"] = 438,["493"] = 439,["494"] = 440,["495"] = 441,["496"] = 442,["499"] = 446,["500"] = 446,["501"] = 446,["502"] = 446,["503"] = 447,["504"] = 448,["505"] = 450,["506"] = 450,["507"] = 450,["508"] = 451,["509"] = 452,["510"] = 453,["511"] = 455,["512"] = 456,["513"] = 457,["515"] = 459,["516"] = 459,["518"] = 460,["519"] = 461,["520"] = 462,["521"] = 463,["523"] = 465,["526"] = 469,["527"] = 470,["528"] = 470,["529"] = 471,["530"] = 471,["531"] = 472,["532"] = 472,["534"] = 474,["535"] = 475,["536"] = 476,["539"] = 480,["540"] = 395,["541"] = 483,["542"] = 484,["543"] = 485,["544"] = 486,["545"] = 487,["547"] = 489,["548"] = 490,["550"] = 492,["551"] = 493,["552"] = 494,["553"] = 495,["554"] = 483});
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
function ____exports.countLiveNeutralsNear(self, pos, radius)
    if radius == nil then
        radius = 600
    end
    local units = FindUnitsInRadius(
        BOSS_TEAM,
        pos,
        nil,
        radius,
        2,
        18,
        0,
        0,
        false
    )
    local count = 0
    for ____, u in ipairs(units) do
        do
            if not u or u:IsNull() or not IsValidEntity(u) or not u:IsAlive() then
                goto __continue95
            end
            if u:GetTeamNumber() ~= 4 then
                goto __continue95
            end
            if u:IsInvulnerable() or u:IsOutOfGame() then
                goto __continue95
            end
            count = count + 1
        end
        ::__continue95::
    end
    return count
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
        local count = ____exports.countLiveNeutralsNear(nil, wp.position, 600)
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
