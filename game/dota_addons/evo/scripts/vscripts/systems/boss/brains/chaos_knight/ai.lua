local ____lualib = require("lualib_bundle")
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter
local __TS__ArraySort = ____lualib.__TS__ArraySort
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["9"] = 2,["10"] = 4,["11"] = 6,["12"] = 7,["13"] = 8,["14"] = 9,["15"] = 10,["16"] = 12,["17"] = 12,["18"] = 14,["19"] = 14,["20"] = 14,["21"] = 16,["22"] = 17,["23"] = 19,["24"] = 26,["25"] = 26,["26"] = 26,["27"] = 26,["28"] = 32,["29"] = 32,["31"] = 34,["32"] = 34,["33"] = 34,["34"] = 34,["35"] = 37,["36"] = 37,["37"] = 37,["38"] = 37,["39"] = 38,["40"] = 19,["41"] = 41,["42"] = 42,["43"] = 42,["44"] = 42,["45"] = 42,["46"] = 42,["47"] = 42,["48"] = 43,["49"] = 45,["50"] = 45,["51"] = 45,["52"] = 45,["53"] = 45,["54"] = 45,["55"] = 45,["56"] = 45,["57"] = 45,["58"] = 45,["59"] = 45,["60"] = 57,["61"] = 58,["63"] = 59,["64"] = 59,["66"] = 60,["67"] = 60,["69"] = 61,["70"] = 61,["72"] = 62,["76"] = 64,["79"] = 66,["80"] = 75,["81"] = 75,["82"] = 75,["83"] = 75,["85"] = 77,["86"] = 77,["88"] = 78,["89"] = 79,["90"] = 80,["91"] = 82,["92"] = 83,["93"] = 84,["94"] = 85,["95"] = 85,["96"] = 85,["97"] = 85,["98"] = 85,["99"] = 85,["101"] = 92,["103"] = 95,["104"] = 96,["105"] = 96,["106"] = 96,["107"] = 96,["108"] = 96,["109"] = 96,["110"] = 96,["111"] = 96,["112"] = 96,["113"] = 96,["114"] = 96,["115"] = 96,["116"] = 96,["117"] = 96,["118"] = 108,["119"] = 109,["120"] = 110,["121"] = 111,["122"] = 111,["123"] = 111,["124"] = 111,["125"] = 111,["126"] = 111,["128"] = 118,["130"] = 121,["131"] = 122,["132"] = 123,["133"] = 129,["134"] = 130,["135"] = 133,["136"] = 133,["137"] = 133,["138"] = 133,["139"] = 133,["140"] = 133,["141"] = 133,["142"] = 134,["143"] = 135,["144"] = 136,["145"] = 137,["147"] = 144,["148"] = 145,["149"] = 146,["150"] = 147,["156"] = 77,["159"] = 41,["160"] = 159,["161"] = 159,["162"] = 162,["163"] = 168,["164"] = 168,["166"] = 169,["167"] = 170,["168"] = 171,["170"] = 173,["171"] = 174,["172"] = 175,["174"] = 177,["175"] = 178,["177"] = 180,["178"] = 159,["179"] = 183,["180"] = 189,["181"] = 190,["182"] = 191,["184"] = 193,["185"] = 194,["186"] = 195,["188"] = 197,["189"] = 159,["190"] = 200,["191"] = 201,["192"] = 202,["193"] = 203,["194"] = 203,["195"] = 203,["196"] = 203,["197"] = 203,["198"] = 203,["199"] = 203,["201"] = 205,["202"] = 159,["203"] = 208,["204"] = 215,["205"] = 216,["206"] = 217,["207"] = 219,["208"] = 220,["209"] = 224,["210"] = 225,["211"] = 229,["212"] = 230,["213"] = 234,["214"] = 235,["216"] = 241,["217"] = 241,["219"] = 242,["220"] = 242,["222"] = 243,["223"] = 243,["225"] = 244,["226"] = 159,["227"] = 159,["228"] = 159,["229"] = 159,["230"] = 159});
local ____exports = {}
local ____boss_types = require("systems.boss.boss_types")
local BOSS_TEAM = ____boss_types.BOSS_TEAM
local countLiveNeutralsNear = ____boss_types.countLiveNeutralsNear
local distance2D = ____boss_types.distance2D
local isCampUnlockedForBoss = ____boss_types.isCampUnlockedForBoss
local isHeroProtectedByFountain = ____boss_types.isHeroProtectedByFountain
local isNearAnyFountain = ____boss_types.isNearAnyFountain
local ____boss_itemizer = require("systems.boss.boss_itemizer")
local analyzeEnemyThreatProfile = ____boss_itemizer.analyzeEnemyThreatProfile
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
    chooseTalent = function(self, runtime, _hero, tier, left, right)
        local style = runtime and runtime.playstyle or "BRUISER"
        local profile = analyzeEnemyThreatProfile(nil)
        local targetName
        if tier == 0 then
            targetName = (style == "GANKER" or profile == "MAGES") and "special_bonus_unique_chaos_knight_2" or "special_bonus_unique_chaos_knight_6"
        elseif tier == 1 then
            targetName = style == "GANKER" and "special_bonus_unique_chaos_knight_8" or "special_bonus_strength_10"
        elseif tier == 2 then
            targetName = style == "GANKER" and profile ~= "MAGES" and profile ~= "CARRIES" and "special_bonus_unique_chaos_knight_3" or "special_bonus_unique_chaos_knight"
        elseif tier == 3 then
            targetName = (style == "BRUISER" or profile == "TANKS") and "special_bonus_unique_chaos_knight_5" or "special_bonus_unique_chaos_knight_7"
        end
        if not targetName then
            return nil
        end
        if left:GetAbilityName() == targetName then
            return left
        end
        if right:GetAbilityName() == targetName then
            return right
        end
        return nil
    end,
    useCombatAbilities = useChaosKnightCombatAbilities,
    useFarmAbilities = useChaosKnightFarmAbilities,
    onPostTick = controlChaosKnightIllusions
}
return ____exports
