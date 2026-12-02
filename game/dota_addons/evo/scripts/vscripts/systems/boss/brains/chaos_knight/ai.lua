local ____lualib = require("lualib_bundle")
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter
local __TS__ArraySort = ____lualib.__TS__ArraySort
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["9"] = 2,["10"] = 4,["11"] = 6,["12"] = 7,["13"] = 8,["14"] = 9,["15"] = 12,["16"] = 12,["17"] = 12,["18"] = 14,["19"] = 16,["20"] = 23,["21"] = 23,["22"] = 23,["23"] = 23,["24"] = 28,["25"] = 28,["27"] = 30,["28"] = 30,["29"] = 30,["30"] = 30,["31"] = 33,["32"] = 33,["33"] = 33,["34"] = 33,["35"] = 34,["36"] = 16,["37"] = 37,["38"] = 38,["39"] = 38,["40"] = 38,["41"] = 38,["42"] = 38,["43"] = 38,["44"] = 39,["45"] = 41,["46"] = 41,["47"] = 41,["48"] = 41,["49"] = 41,["50"] = 41,["51"] = 41,["52"] = 41,["53"] = 41,["54"] = 41,["55"] = 41,["56"] = 53,["57"] = 54,["59"] = 55,["60"] = 55,["62"] = 56,["63"] = 56,["65"] = 57,["66"] = 57,["68"] = 58,["72"] = 60,["75"] = 62,["76"] = 71,["77"] = 71,["78"] = 71,["79"] = 71,["81"] = 73,["82"] = 73,["84"] = 74,["85"] = 75,["86"] = 76,["87"] = 78,["88"] = 79,["89"] = 80,["90"] = 81,["91"] = 81,["92"] = 81,["93"] = 81,["94"] = 81,["95"] = 81,["97"] = 88,["99"] = 91,["100"] = 92,["101"] = 92,["102"] = 92,["103"] = 92,["104"] = 92,["105"] = 92,["106"] = 92,["107"] = 92,["108"] = 92,["109"] = 92,["110"] = 92,["111"] = 92,["112"] = 92,["113"] = 92,["114"] = 104,["115"] = 105,["116"] = 106,["117"] = 107,["118"] = 107,["119"] = 107,["120"] = 107,["121"] = 107,["122"] = 107,["124"] = 114,["126"] = 117,["127"] = 118,["128"] = 118,["129"] = 118,["130"] = 118,["131"] = 118,["132"] = 118,["133"] = 118,["134"] = 118,["135"] = 119,["136"] = 120,["137"] = 121,["142"] = 73,["145"] = 37,["146"] = 132,["147"] = 132,["148"] = 135,["149"] = 141,["150"] = 141,["152"] = 142,["153"] = 143,["154"] = 144,["156"] = 146,["157"] = 147,["158"] = 148,["160"] = 150,["161"] = 151,["163"] = 153,["164"] = 132,["165"] = 156,["166"] = 162,["167"] = 163,["168"] = 164,["170"] = 166,["171"] = 167,["172"] = 168,["174"] = 170,["175"] = 132,["176"] = 173,["177"] = 174,["178"] = 175,["179"] = 176,["180"] = 176,["181"] = 176,["182"] = 176,["183"] = 176,["184"] = 176,["185"] = 176,["187"] = 178,["188"] = 132,["189"] = 132,["190"] = 132,["191"] = 132,["192"] = 132});
local ____exports = {}
local ____boss_types = require("systems.boss.boss_types")
local BOSS_TEAM = ____boss_types.BOSS_TEAM
local distance2D = ____boss_types.distance2D
local isCampUnlockedForBoss = ____boss_types.isCampUnlockedForBoss
local isHeroProtectedByFountain = ____boss_types.isHeroProtectedByFountain
local isNearAnyFountain = ____boss_types.isNearAnyFountain
local ____use_abilities = require("systems.boss.brains.chaos_knight.use_abilities")
local useChaosKnightCombatAbilities = ____use_abilities.useChaosKnightCombatAbilities
local useChaosKnightFarmAbilities = ____use_abilities.useChaosKnightFarmAbilities
local illusionLastOrderTime = __TS__New(Map)
local function pickIllusionFarmSpot(self, illuOrigin, slotOffset, matchTime, patrolWaypoints, fountainPositions)
    local unlocked = __TS__ArrayFilter(
        patrolWaypoints,
        function(____, wp) return isCampUnlockedForBoss(nil, wp.campSize, matchTime) and not isNearAnyFountain(nil, wp.position, fountainPositions, 1550) end
    )
    if #unlocked == 0 then
        return nil
    end
    local sorted = __TS__ArraySort(
        {unpack(unlocked)},
        function(____, a, b) return distance2D(nil, illuOrigin, a.position) - distance2D(nil, illuOrigin, b.position) end
    )
    local pickIdx = math.min(
        #sorted - 1,
        slotOffset % math.min(3, #sorted)
    )
    return sorted[pickIdx + 1].position
end
local function controlChaosKnightIllusions(self, ctx)
    local ____ctx_0 = ctx
    local unit = ____ctx_0.unit
    local now = ____ctx_0.now
    local targetHero = ____ctx_0.targetHero
    local fountainPositions = ____ctx_0.fountainPositions
    local patrolWaypoints = ____ctx_0.patrolWaypoints
    local unitName = unit:GetUnitName()
    local allies = FindUnitsInRadius(
        BOSS_TEAM,
        ctx.origin,
        nil,
        FIND_UNITS_EVERYWHERE,
        1,
        1,
        0,
        0,
        false
    )
    local illusions = {}
    for ____, ally in ipairs(allies) do
        do
            if not ally or ally:IsNull() or not IsValidEntity(ally) or not ally:IsAlive() then
                goto __continue7
            end
            if ally == unit or not ally:IsIllusion() then
                goto __continue7
            end
            if ally:GetUnitName() ~= unitName then
                goto __continue7
            end
            illusions[#illusions + 1] = ally
        end
        ::__continue7::
    end
    if #illusions == 0 then
        return
    end
    local canFocusHero = targetHero ~= nil and not targetHero:IsNull() and IsValidEntity(targetHero) and targetHero:IsAlive() and not targetHero:IsInvisible() and not targetHero:IsInvulnerable() and unit:CanEntityBeSeenByMyTeam(targetHero) and not isHeroProtectedByFountain(nil, targetHero, fountainPositions) and distance2D(
        nil,
        ctx.origin,
        targetHero:GetAbsOrigin()
    ) <= 1400
    do
        local i = 0
        while i < #illusions do
            do
                local illu = illusions[i + 1]
                local illuIdx = illu:entindex()
                local lastOrder = illusionLastOrderTime:get(illuIdx) or -999
                if canFocusHero and targetHero ~= nil then
                    if not illu:IsAttacking() or now - lastOrder >= 0.75 then
                        illusionLastOrderTime:set(illuIdx, now)
                        ExecuteOrderFromTable({
                            UnitIndex = illuIdx,
                            OrderType = 4,
                            TargetIndex = targetHero:entindex(),
                            Queue = false
                        })
                    end
                    goto __continue13
                end
                local illuPos = illu:GetAbsOrigin()
                local nearbyCreeps = __TS__ArrayFilter(
                    FindUnitsInRadius(
                        BOSS_TEAM,
                        illuPos,
                        nil,
                        850,
                        2,
                        18,
                        128,
                        1,
                        false
                    ),
                    function(____, c) return c and not c:IsNull() and IsValidEntity(c) and c:IsAlive() end
                )
                if #nearbyCreeps > 0 then
                    if not illu:IsAttacking() and (not illu:IsMoving() or now - lastOrder >= 1) then
                        illusionLastOrderTime:set(illuIdx, now)
                        ExecuteOrderFromTable({
                            UnitIndex = illuIdx,
                            OrderType = 3,
                            Position = nearbyCreeps[1]:GetAbsOrigin(),
                            Queue = false
                        })
                    end
                    goto __continue13
                end
                if not illu:IsAttacking() and (not illu:IsMoving() or now - lastOrder >= 1.5) then
                    local farmSpot = pickIllusionFarmSpot(
                        nil,
                        illuPos,
                        i,
                        now,
                        patrolWaypoints,
                        fountainPositions
                    )
                    if farmSpot then
                        illusionLastOrderTime:set(illuIdx, now)
                        ExecuteOrderFromTable({UnitIndex = illuIdx, OrderType = 3, Position = farmSpot, Queue = false})
                    end
                end
            end
            ::__continue13::
            i = i + 1
        end
    end
end
____exports.CHAOS_KNIGHT_BOSS_BRAIN = {
    bossId = "evo_boss_chaos_knight",
    resolvePlaystyle = function(self, runtime, unit, _now, suggested)
        if runtime.inCourage then
            return "BRUISER"
        end
        local phantasm = unit:FindAbilityByName("chaos_knight_phantasm")
        if not phantasm or phantasm:IsNull() or phantasm:GetLevel() <= 0 then
            return suggested
        end
        local hpRatio = unit:GetHealthPercent() / 100
        if phantasm:IsCooldownReady() and hpRatio >= 0.72 then
            return suggested == "FARMER" and "BRUISER" or "GANKER"
        end
        if phantasm:GetCooldownTimeRemaining() > 18 and hpRatio < 0.8 then
            return "FARMER"
        end
        return suggested
    end,
    scoreHeroTarget = function(self, _runtime, unit, hero, dist)
        local bonus = 0
        if hero:IsChanneling() and dist <= 650 then
            bonus = bonus + 550
        end
        local rift = unit:FindAbilityByName("chaos_knight_reality_rift")
        if rift and not rift:IsNull() and rift:GetLevel() > 0 and rift:IsFullyCastable() and dist <= 650 then
            bonus = bonus + 160
        end
        return bonus
    end,
    getPreferredEngageRange = function(self, _runtime, unit)
        local rift = unit:FindAbilityByName("chaos_knight_reality_rift")
        if rift and not rift:IsNull() and rift:GetLevel() > 0 and rift:IsFullyCastable() then
            return math.max(
                550,
                rift:GetCastRange(
                    unit:GetAbsOrigin(),
                    nil
                )
            )
        end
        return nil
    end,
    useCombatAbilities = useChaosKnightCombatAbilities,
    useFarmAbilities = useChaosKnightFarmAbilities,
    onPostTick = controlChaosKnightIllusions
}
return ____exports
