local ____lualib = require("lualib_bundle")
local Set = ____lualib.Set
local __TS__New = ____lualib.__TS__New
local Map = ____lualib.Map
local __TS__StringStartsWith = ____lualib.__TS__StringStartsWith
local __TS__StringSplit = ____lualib.__TS__StringSplit
local __TS__ArrayPush = ____lualib.__TS__ArrayPush
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["11"] = 2,["12"] = 2,["13"] = 2,["14"] = 2,["15"] = 68,["16"] = 69,["17"] = 70,["18"] = 71,["19"] = 72,["20"] = 73,["21"] = 74,["22"] = 75,["23"] = 77,["24"] = 78,["25"] = 79,["26"] = 80,["27"] = 81,["28"] = 82,["29"] = 83,["30"] = 85,["31"] = 86,["32"] = 87,["33"] = 88,["34"] = 89,["35"] = 90,["36"] = 91,["37"] = 92,["38"] = 93,["39"] = 94,["40"] = 96,["41"] = 96,["42"] = 96,["43"] = 96,["44"] = 96,["45"] = 96,["46"] = 96,["47"] = 96,["48"] = 105,["49"] = 106,["50"] = 107,["51"] = 108,["52"] = 108,["53"] = 108,["54"] = 108,["55"] = 108,["56"] = 108,["57"] = 108,["58"] = 108,["59"] = 108,["60"] = 108,["61"] = 108,["62"] = 108,["63"] = 108,["64"] = 108,["65"] = 108,["66"] = 108,["67"] = 108,["68"] = 108,["69"] = 108,["70"] = 108,["71"] = 108,["72"] = 108,["73"] = 108,["74"] = 108,["75"] = 108,["76"] = 108,["77"] = 108,["78"] = 108,["79"] = 108,["80"] = 108,["81"] = 108,["82"] = 108,["83"] = 108,["84"] = 108,["85"] = 105,["86"] = 144,["87"] = 145,["88"] = 146,["89"] = 147,["90"] = 148,["91"] = 149,["92"] = 150,["93"] = 151,["94"] = 152,["95"] = 153,["96"] = 154,["97"] = 155,["98"] = 156,["99"] = 157,["100"] = 158,["101"] = 144,["102"] = 161,["103"] = 162,["104"] = 163,["105"] = 164,["106"] = 161,["107"] = 167,["108"] = 168,["109"] = 169,["110"] = 169,["111"] = 169,["112"] = 169,["113"] = 170,["114"] = 167,["115"] = 173,["116"] = 174,["117"] = 174,["119"] = 175,["120"] = 176,["121"] = 173,["122"] = 179,["123"] = 180,["124"] = 181,["126"] = 183,["127"] = 184,["129"] = 186,["130"] = 187,["132"] = 189,["133"] = 179,["134"] = 192,["135"] = 195,["136"] = 195,["138"] = 197,["139"] = 198,["140"] = 199,["143"] = 202,["144"] = 192,["145"] = 205,["146"] = 209,["147"] = 210,["149"] = 212,["150"] = 212,["151"] = 212,["152"] = 212,["153"] = 212,["154"] = 212,["155"] = 205,["156"] = 215,["157"] = 216,["158"] = 217,["159"] = 218,["160"] = 219,["161"] = 219,["162"] = 219,["163"] = 219,["164"] = 219,["165"] = 219,["166"] = 219,["168"] = 221,["171"] = 224,["172"] = 225,["173"] = 226,["174"] = 227,["175"] = 227,["176"] = 227,["177"] = 227,["178"] = 227,["179"] = 227,["180"] = 227,["183"] = 215,["184"] = 232,["185"] = 237,["186"] = 238,["187"] = 239,["188"] = 241,["189"] = 242,["190"] = 243,["193"] = 247,["194"] = 248,["195"] = 249,["198"] = 253,["200"] = 254,["201"] = 254,["203"] = 255,["204"] = 256,["205"] = 257,["206"] = 258,["207"] = 259,["208"] = 260,["209"] = 260,["210"] = 260,["211"] = 260,["212"] = 260,["217"] = 268,["218"] = 269,["219"] = 269,["220"] = 270,["221"] = 270,["222"] = 270,["223"] = 270,["224"] = 269,["225"] = 271,["226"] = 271,["227"] = 271,["228"] = 271,["229"] = 269,["230"] = 272,["231"] = 272,["232"] = 272,["233"] = 272,["234"] = 269,["235"] = 273,["236"] = 273,["237"] = 273,["238"] = 273,["239"] = 269,["240"] = 269,["242"] = 277,["243"] = 278,["244"] = 279,["245"] = 280,["249"] = 284,["250"] = 285,["251"] = 285,["252"] = 285,["253"] = 285,["254"] = 285,["256"] = 288,["257"] = 232,["258"] = 291,["259"] = 291,["260"] = 291,["262"] = 292,["263"] = 292,["264"] = 292,["265"] = 292,["266"] = 292,["267"] = 292,["268"] = 292,["269"] = 292,["270"] = 292,["271"] = 292,["272"] = 292,["273"] = 303,["274"] = 304,["276"] = 305,["277"] = 305,["279"] = 306,["280"] = 306,["282"] = 307,["283"] = 307,["285"] = 308,["289"] = 310,["290"] = 291});
local ____exports = {}
local ____game_constants = require("data.game_constants")
local EVO_CONSTANTS = ____game_constants.EVO_CONSTANTS
local EVO_MAP_ENTITIES = ____game_constants.EVO_MAP_ENTITIES
local EVO_PLAYABLE_TEAMS = ____game_constants.EVO_PLAYABLE_TEAMS
____exports.BOSS_TEAM = 10
____exports.BOSS_AI_TICK_SECONDS = 0.25
____exports.BOSS_PASSIVE_XP_PER_SEC = 5
____exports.BOSS_PASSIVE_GOLD_PER_SEC = 13
____exports.BOSS_DEAD_PASSIVE_RATIO = 0.6
____exports.BOSS_CREEP_XP_MULTIPLIER = 1.75
____exports.BOSS_HERO_KILL_XP = 650
____exports.BOSS_HERO_KILL_GOLD = 400
____exports.DEFAULT_FARM_MANA_RESERVE = 0.45
____exports.RETREAT_HP_THRESHOLD = 0.28
____exports.RECOVER_HP_THRESHOLD = 0.62
____exports.HEAL_POTION_HP_THRESHOLD = 0.65
____exports.HEAL_POTION_COST = 100
____exports.COMBINED_POTION_COST = 350
____exports.HEAL_POTION_BUY_COOLDOWN = 14
____exports.BOSS_HERO_AGGRO_RADIUS = 1100
____exports.BOSS_THREAT_MEMORY_SECONDS = 7
____exports.BOSS_FOW_CHASE_SECONDS = 4.5
____exports.BOSS_HOTSPOT_MEMORY_SECONDS = 18
____exports.BOSS_HOTSPOT_MAX_DIST = 3600
____exports.BOSS_WAYPOINT_COOLDOWN_SECONDS = 40
____exports.BOSS_MINIMAP_PULSE_INTERVAL = 8
____exports.BOSS_MINIMAP_PULSE_DURATION = 2
____exports.BOSS_PVP_WINDOW_SECONDS = 60
____exports.BOSS_PLAYSTYLE_SWITCH_COOLDOWN = 50
____exports.IGNORED_BOSS_ABILITIES = __TS__New(Set, {
    "generic_hidden",
    "ability_capture",
    "ability_lamp_use",
    "twin_gate_portal_warp",
    "abyssal_underlord_portal_warp",
    "ability_pluck_famango"
})
function ____exports.createBossRuntime(self, def, now)
    local builds = def.itemBuilds
    local chosenBuild = #builds > 0 and builds[RandomInt(0, #builds - 1) + 1] or ({})
    return {
        definition = def,
        level = 1,
        xp = 0,
        gold = 0,
        itemBuild = chosenBuild,
        purchasedItems = {},
        lockedT5Items = __TS__New(Set),
        grantedMutations = {},
        spentGold = 0,
        lastCatchupTime = -999,
        lastT5LockTime = 0,
        healingAtFountain = false,
        nextItemIndex = 0,
        lastHealBuyTime = -999,
        spawnTime = now,
        inCourage = false,
        playstyle = "FARMER",
        lastPlaystyleSwitchTime = -999,
        pvpActivityTimestamps = {},
        lastPvpRecordTime = -999,
        retreating = false,
        retreatStartTime = -999,
        corneredUntilTime = -999,
        lastMoveOrderTime = -999,
        lastAttackOrderTime = -999,
        lastKnownTargetTime = -999,
        lastHeroDamageTime = -999,
        lastMinimapRevealTime = -999,
        lastStuckCheckTime = -999,
        hotspotTime = -999,
        threatTable = __TS__New(Map),
        visitedWaypoints = __TS__New(Map)
    }
end
function ____exports.resetBossCombatState(self, runtime, origin, now)
    runtime.retreating = false
    runtime.healingAtFountain = false
    runtime.retreatPosition = nil
    runtime.retreatStartTime = -999
    runtime.corneredUntilTime = -999
    runtime.lastMoveOrderTime = -999
    runtime.lastAttackTargetIndex = nil
    runtime.lastAttackOrderTime = -999
    runtime.lastKnownTargetPos = nil
    runtime.lastKnownTargetTime = -999
    runtime.lastHeroDamageTime = -999
    runtime.lastStuckCheckPos = origin
    runtime.lastStuckCheckTime = now or -999
    runtime.threatTable:clear()
end
function ____exports.distance2D(self, a, b)
    local dx = a.x - b.x
    local dy = a.y - b.y
    return math.sqrt(dx * dx + dy * dy)
end
function ____exports.computeBossScale(self, def, level)
    local denom = math.max(1, EVO_CONSTANTS.BOSS_MAX_LEVEL - 1)
    local t = math.min(
        1,
        math.max(0, (level - 1) / denom)
    )
    return def.modelScaleMin + (def.modelScaleMax - def.modelScaleMin) * t
end
function ____exports.getBossRequiredXp(self, level)
    if level <= 1 then
        return 0
    end
    local n = level - 1
    return math.floor(n * 280 + n * n * 4.5)
end
function ____exports.isCampUnlockedForBoss(self, campSize, elapsedTimeSeconds)
    if campSize == "small" then
        return true
    end
    if campSize == "medium" then
        return elapsedTimeSeconds >= EVO_CONSTANTS.CAMP_TIER_MEDIUM_UNLOCK_SECONDS
    end
    if campSize == "hard" then
        return elapsedTimeSeconds >= EVO_CONSTANTS.CAMP_HARD_SPAWN_UNLOCK_SECONDS
    end
    return elapsedTimeSeconds >= EVO_CONSTANTS.CAMP_TIER_STRONG_UNLOCK_SECONDS
end
function ____exports.isNearAnyFountain(self, pos, fountainPositions, radius)
    if radius == nil then
        radius = 1600
    end
    for ____, fPos in ipairs(fountainPositions) do
        if ____exports.distance2D(nil, pos, fPos) <= radius then
            return true
        end
    end
    return false
end
function ____exports.isHeroProtectedByFountain(self, hero, fountainPositions)
    if hero:HasModifier("modifier_fountain_buff_lua") or hero:HasModifier("modifier_fountain_aura_buff") then
        return true
    end
    return ____exports.isNearAnyFountain(
        nil,
        hero:GetAbsOrigin(),
        fountainPositions,
        1600
    )
end
function ____exports.updateBossMinimapVision(self, runtime, origin, now)
    local inCombat = now - runtime.lastHeroDamageTime <= 4
    if runtime.inCourage or inCombat then
        for ____, team in ipairs(EVO_PLAYABLE_TEAMS) do
            AddFOWViewer(
                team,
                origin,
                260,
                ____exports.BOSS_AI_TICK_SECONDS + 0.2,
                false
            )
        end
        runtime.lastMinimapRevealTime = now
        return
    end
    if now - runtime.lastMinimapRevealTime >= ____exports.BOSS_MINIMAP_PULSE_INTERVAL then
        runtime.lastMinimapRevealTime = now
        for ____, team in ipairs(EVO_PLAYABLE_TEAMS) do
            AddFOWViewer(
                team,
                origin,
                220,
                ____exports.BOSS_MINIMAP_PULSE_DURATION,
                false
            )
        end
    end
end
function ____exports.discoverBossMapPositions(self)
    local fountainPositions = {}
    local bossSpawnPoints = {}
    local patrolWaypoints = {}
    for ____, fountain in ipairs(Entities:FindAllByClassname("ent_dota_fountain")) do
        if fountain and not fountain:IsNull() and IsValidEntity(fountain) then
            fountainPositions[#fountainPositions + 1] = fountain:GetAbsOrigin()
        end
    end
    for ____, ent in ipairs(Entities:FindAllByName(EVO_MAP_ENTITIES.BOSS_SPAWN_PREFIX .. "*")) do
        if ent and not ent:IsNull() and IsValidEntity(ent) then
            bossSpawnPoints[#bossSpawnPoints + 1] = {position = ent:GetAbsOrigin()}
        end
    end
    for ____, trigger in ipairs(Entities:FindAllByClassname("trigger_multiple")) do
        do
            if not trigger or trigger:IsNull() or not IsValidEntity(trigger) then
                goto __continue32
            end
            local name = trigger:GetName()
            if __TS__StringStartsWith(name, "neutralcamp_") then
                local parts = __TS__StringSplit(name, "_")
                local campSize = parts[2] or "small"
                local pos = trigger:GetAbsOrigin()
                patrolWaypoints[#patrolWaypoints + 1] = {
                    position = pos,
                    campSize = campSize,
                    key = (((name .. "_") .. tostring(math.floor(pos.x))) .. "_") .. tostring(math.floor(pos.y))
                }
            end
        end
        ::__continue32::
    end
    if #patrolWaypoints == 0 then
        __TS__ArrayPush(
            patrolWaypoints,
            {
                position = Vector(-2500, 2500, 128),
                campSize = "small",
                key = "fallback_nw"
            },
            {
                position = Vector(2500, 2500, 128),
                campSize = "small",
                key = "fallback_ne"
            },
            {
                position = Vector(-2500, -2500, 128),
                campSize = "medium",
                key = "fallback_sw"
            },
            {
                position = Vector(2500, -2500, 128),
                campSize = "medium",
                key = "fallback_se"
            }
        )
    end
    if #bossSpawnPoints < 4 then
        for ____, wp in ipairs(patrolWaypoints) do
            if not ____exports.isNearAnyFountain(nil, wp.position, fountainPositions, 1600) then
                bossSpawnPoints[#bossSpawnPoints + 1] = {position = wp.position, campSize = wp.campSize}
            end
        end
    end
    if #bossSpawnPoints == 0 then
        __TS__ArrayPush(
            bossSpawnPoints,
            {position = Vector(-1800, 1800, 128)},
            {position = Vector(1800, -1800, 128)}
        )
    end
    return {fountainPositions = fountainPositions, bossSpawnPoints = bossSpawnPoints, patrolWaypoints = patrolWaypoints}
end
function ____exports.countLiveNeutralsNear(self, pos, radius)
    if radius == nil then
        radius = 600
    end
    local units = FindUnitsInRadius(
        ____exports.BOSS_TEAM,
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
                goto __continue43
            end
            if u:GetTeamNumber() ~= 4 then
                goto __continue43
            end
            if u:IsInvulnerable() or u:IsOutOfGame() then
                goto __continue43
            end
            count = count + 1
        end
        ::__continue43::
    end
    return count
end
return ____exports
