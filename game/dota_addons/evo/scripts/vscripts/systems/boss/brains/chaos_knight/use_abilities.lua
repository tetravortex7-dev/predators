local ____lualib = require("lualib_bundle")
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["5"] = 1,["6"] = 1,["7"] = 3,["8"] = 4,["9"] = 4,["11"] = 5,["12"] = 6,["14"] = 7,["15"] = 7,["17"] = 8,["18"] = 9,["23"] = 12,["24"] = 3,["25"] = 15,["26"] = 16,["27"] = 16,["28"] = 16,["29"] = 16,["30"] = 16,["31"] = 16,["32"] = 16,["33"] = 23,["34"] = 15,["35"] = 26,["36"] = 27,["37"] = 27,["38"] = 27,["39"] = 27,["40"] = 27,["41"] = 27,["42"] = 33,["43"] = 26,["44"] = 36,["45"] = 42,["46"] = 43,["47"] = 45,["48"] = 46,["49"] = 47,["50"] = 49,["51"] = 50,["52"] = 50,["53"] = 50,["54"] = 50,["55"] = 51,["57"] = 52,["58"] = 52,["60"] = 53,["61"] = 53,["63"] = 54,["64"] = 54,["66"] = 55,["67"] = 55,["68"] = 55,["69"] = 55,["70"] = 55,["71"] = 56,["77"] = 61,["78"] = 61,["79"] = 61,["80"] = 61,["81"] = 61,["82"] = 63,["83"] = 64,["84"] = 65,["85"] = 68,["86"] = 69,["89"] = 73,["90"] = 74,["91"] = 74,["92"] = 74,["93"] = 74,["94"] = 75,["95"] = 76,["98"] = 80,["99"] = 81,["100"] = 81,["101"] = 81,["102"] = 81,["103"] = 82,["104"] = 83,["105"] = 84,["106"] = 85,["109"] = 89,["110"] = 36,["111"] = 92,["112"] = 97,["113"] = 97,["114"] = 97,["115"] = 97,["116"] = 98,["117"] = 98,["119"] = 100,["120"] = 101,["121"] = 101,["123"] = 103,["124"] = 104,["125"] = 104,["126"] = 104,["127"] = 104,["128"] = 104,["129"] = 105,["130"] = 105,["132"] = 106,["133"] = 106,["135"] = 108,["136"] = 92});
local ____exports = {}
local ____boss_types = require("systems.boss.boss_types")
local distance2D = ____boss_types.distance2D
local function hasPurgableDebuff(self, unit)
    if unit:IsRooted() or unit:IsDisarmed() then
        return true
    end
    local mods = unit:FindAllModifiers()
    for ____, mod in ipairs(mods) do
        do
            if not mod or mod:IsNull() then
                goto __continue4
            end
            if mod:IsDebuff() and mod:GetRemainingTime() >= 1.2 then
                return true
            end
        end
        ::__continue4::
    end
    return false
end
local function castTargetAbility(self, unit, ability, target)
    ExecuteOrderFromTable({
        UnitIndex = unit:entindex(),
        OrderType = 6,
        TargetIndex = target:entindex(),
        AbilityIndex = ability:entindex(),
        Queue = false
    })
    return true
end
local function castNoTargetAbility(self, unit, ability)
    ExecuteOrderFromTable({
        UnitIndex = unit:entindex(),
        OrderType = 8,
        AbilityIndex = ability:entindex(),
        Queue = false
    })
    return true
end
function ____exports.useChaosKnightCombatAbilities(self, unit, target, nearbyHeroes, inCourage)
    local origin = unit:GetAbsOrigin()
    local hpRatio = unit:GetHealthPercent() / 100
    local bolt = unit:FindAbilityByName("chaos_knight_chaos_bolt")
    local rift = unit:FindAbilityByName("chaos_knight_reality_rift")
    local phantasm = unit:FindAbilityByName("chaos_knight_phantasm")
    if bolt and not bolt:IsNull() and bolt:GetLevel() > 0 and bolt:IsFullyCastable() then
        local boltRange = math.max(
            500,
            bolt:GetCastRange(origin, target)
        )
        for ____, hero in ipairs(nearbyHeroes) do
            do
                if not hero or hero:IsNull() or not IsValidEntity(hero) or not hero:IsAlive() then
                    goto __continue12
                end
                if not unit:CanEntityBeSeenByMyTeam(hero) then
                    goto __continue12
                end
                if not hero:IsChanneling() then
                    goto __continue12
                end
                if distance2D(
                    nil,
                    origin,
                    hero:GetAbsOrigin()
                ) <= boltRange then
                    return castTargetAbility(nil, unit, bolt, hero)
                end
            end
            ::__continue12::
        end
    end
    local dist = distance2D(
        nil,
        origin,
        target:GetAbsOrigin()
    )
    if phantasm and not phantasm:IsNull() and phantasm:GetLevel() > 0 and phantasm:IsFullyCastable() then
        local shouldDispel = hasPurgableDebuff(nil, unit) and dist <= 900
        local shouldCommit = dist <= 750 and (inCourage or #nearbyHeroes >= 2 or hpRatio <= 0.85 or target:GetHealthPercent() >= 35)
        if shouldDispel or shouldCommit then
            return castNoTargetAbility(nil, unit, phantasm)
        end
    end
    if rift and not rift:IsNull() and rift:GetLevel() > 0 and rift:IsFullyCastable() then
        local riftRange = math.max(
            550,
            rift:GetCastRange(origin, target)
        )
        if dist <= riftRange and dist >= 160 then
            return castTargetAbility(nil, unit, rift, target)
        end
    end
    if bolt and not bolt:IsNull() and bolt:GetLevel() > 0 and bolt:IsFullyCastable() then
        local boltRange = math.max(
            500,
            bolt:GetCastRange(origin, target)
        )
        local alreadyDisabled = target:IsStunned() or target:IsHexed()
        local finishingBlow = target:GetHealthPercent() <= 25
        if dist <= boltRange and (not alreadyDisabled or finishingBlow) then
            return castTargetAbility(nil, unit, bolt, target)
        end
    end
    return false
end
function ____exports.useChaosKnightFarmAbilities(self, unit, targetCreep, nearbyCreeps)
    local maxMana = math.max(
        1,
        unit:GetMaxMana()
    )
    if unit:GetMana() / maxMana < 0.72 then
        return false
    end
    local rift = unit:FindAbilityByName("chaos_knight_reality_rift")
    if not rift or rift:IsNull() or rift:GetLevel() <= 0 or not rift:IsFullyCastable() then
        return false
    end
    local origin = unit:GetAbsOrigin()
    local dist = distance2D(
        nil,
        origin,
        targetCreep:GetAbsOrigin()
    )
    if dist < 220 or dist > 600 then
        return false
    end
    if targetCreep:GetMaxHealth() < 700 and #nearbyCreeps < 3 then
        return false
    end
    return castTargetAbility(nil, unit, rift, targetCreep)
end
return ____exports
