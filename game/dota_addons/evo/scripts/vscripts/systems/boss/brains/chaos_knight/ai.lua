local ____lualib = require("lualib_bundle")
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter
local __TS__ArraySort = ____lualib.__TS__ArraySort
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["9"] = 2,["10"] = 4,["11"] = 6,["12"] = 7,["13"] = 8,["14"] = 9,["15"] = 11,["16"] = 11,["17"] = 13,["18"] = 13,["19"] = 13,["20"] = 15,["21"] = 16,["22"] = 18,["23"] = 25,["24"] = 25,["25"] = 25,["26"] = 25,["27"] = 31,["28"] = 31,["30"] = 33,["31"] = 33,["32"] = 33,["33"] = 33,["34"] = 36,["35"] = 36,["36"] = 36,["37"] = 36,["38"] = 37,["39"] = 18,["40"] = 40,["41"] = 41,["42"] = 41,["43"] = 41,["44"] = 41,["45"] = 41,["46"] = 41,["47"] = 42,["48"] = 44,["49"] = 44,["50"] = 44,["51"] = 44,["52"] = 44,["53"] = 44,["54"] = 44,["55"] = 44,["56"] = 44,["57"] = 44,["58"] = 44,["59"] = 56,["60"] = 57,["62"] = 58,["63"] = 58,["65"] = 59,["66"] = 59,["68"] = 60,["69"] = 60,["71"] = 61,["75"] = 63,["78"] = 65,["79"] = 74,["80"] = 74,["81"] = 74,["82"] = 74,["84"] = 76,["85"] = 76,["87"] = 77,["88"] = 78,["89"] = 79,["90"] = 81,["91"] = 82,["92"] = 83,["93"] = 84,["94"] = 84,["95"] = 84,["96"] = 84,["97"] = 84,["98"] = 84,["100"] = 91,["102"] = 94,["103"] = 95,["104"] = 95,["105"] = 95,["106"] = 95,["107"] = 95,["108"] = 95,["109"] = 95,["110"] = 95,["111"] = 95,["112"] = 95,["113"] = 95,["114"] = 95,["115"] = 95,["116"] = 95,["117"] = 107,["118"] = 108,["119"] = 109,["120"] = 110,["121"] = 110,["122"] = 110,["123"] = 110,["124"] = 110,["125"] = 110,["127"] = 117,["129"] = 120,["130"] = 121,["131"] = 122,["132"] = 128,["133"] = 129,["134"] = 132,["135"] = 132,["136"] = 132,["137"] = 132,["138"] = 132,["139"] = 132,["140"] = 132,["141"] = 133,["142"] = 134,["143"] = 135,["144"] = 136,["146"] = 143,["147"] = 144,["148"] = 145,["149"] = 146,["155"] = 76,["158"] = 40,["159"] = 158,["160"] = 158,["161"] = 161,["162"] = 167,["163"] = 167,["165"] = 168,["166"] = 169,["167"] = 170,["169"] = 172,["170"] = 173,["171"] = 174,["173"] = 176,["174"] = 177,["176"] = 179,["177"] = 158,["178"] = 182,["179"] = 188,["180"] = 189,["181"] = 190,["183"] = 192,["184"] = 193,["185"] = 194,["187"] = 196,["188"] = 158,["189"] = 199,["190"] = 200,["191"] = 201,["192"] = 202,["193"] = 202,["194"] = 202,["195"] = 202,["196"] = 202,["197"] = 202,["198"] = 202,["200"] = 204,["201"] = 158,["202"] = 158,["203"] = 158,["204"] = 158,["205"] = 158});
local ____exports = {}
local ____boss_types = require("systems.boss.boss_types")
local BOSS_TEAM = ____boss_types.BOSS_TEAM
local distance2D = ____boss_types.distance2D
local isCampUnlockedForBoss = ____boss_types.isCampUnlockedForBoss
local isHeroProtectedByFountain = ____boss_types.isHeroProtectedByFountain
local isNearAnyFountain = ____boss_types.isNearAnyFountain
local ____boss_tactics = require("systems.boss.boss_tactics")
local countLiveNeutralsNear = ____boss_tactics.countLiveNeutralsNear
local ____use_abilities = require("systems.boss.brains.chaos_knight.use_abilities")
local useChaosKnightCombatAbilities = ____use_abilities.useChaosKnightCombatAbilities
local useChaosKnightFarmAbilities = ____use_abilities.useChaosKnightFarmAbilities
local illusionLastOrderTime = __TS__New(Map)
local illusionTargetSpot = __TS__New(Map)
local function pickIllusionFarmSpot(self, illuOrigin, slotOffset, matchTime, patrolWaypoints, fountainPositions)
    local populated = __TS__ArrayFilter(
        patrolWaypoints,
        function(____, wp) return isCampUnlockedForBoss(nil, wp.campSize, matchTime) and not isNearAnyFountain(nil, wp.position, fountainPositions, 1550) and countLiveNeutralsNear(nil, wp.position, 600) > 0 end
    )
    if #populated == 0 then
        return nil
    end
    local sorted = __TS__ArraySort(
        {unpack(populated)},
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
                local currentSpot = illusionTargetSpot:get(illuIdx)
                local spotStillPopulated = currentSpot ~= nil and countLiveNeutralsNear(nil, currentSpot, 600) > 0
                local needsNewSpot = not spotStillPopulated or distance2D(nil, illuPos, currentSpot) <= 240 or not illu:IsAttacking() and not illu:IsMoving() or now - lastOrder >= 1.5
                if not illu:IsAttacking() and needsNewSpot then
                    local farmSpot = spotStillPopulated and currentSpot ~= nil and distance2D(nil, illuPos, currentSpot) > 240 and currentSpot or pickIllusionFarmSpot(
                        nil,
                        illuPos,
                        i,
                        now,
                        patrolWaypoints,
                        fountainPositions
                    )
                    if farmSpot then
                        illusionTargetSpot:set(illuIdx, farmSpot)
                        illusionLastOrderTime:set(illuIdx, now)
                        ExecuteOrderFromTable({UnitIndex = illuIdx, OrderType = 3, Position = farmSpot, Queue = false})
                    else
                        illusionTargetSpot:delete(illuIdx)
                        if distance2D(nil, illuPos, ctx.origin) > 450 and now - lastOrder >= 1.2 then
                            illusionLastOrderTime:set(illuIdx, now)
                            ExecuteOrderFromTable({UnitIndex = illuIdx, OrderType = 3, Position = ctx.origin, Queue = false})
                        end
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
