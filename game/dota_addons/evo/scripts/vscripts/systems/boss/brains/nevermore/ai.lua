local ____lualib = require("lualib_bundle")
local Set = ____lualib.Set
local __TS__New = ____lualib.__TS__New
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["7"] = 2,["8"] = 2,["9"] = 4,["10"] = 4,["11"] = 4,["12"] = 6,["13"] = 6,["14"] = 6,["15"] = 6,["16"] = 6,["17"] = 6,["18"] = 6,["19"] = 14,["20"] = 21,["21"] = 28,["22"] = 29,["23"] = 29,["25"] = 30,["26"] = 31,["27"] = 31,["30"] = 33,["31"] = 28,["32"] = 36,["33"] = 37,["34"] = 38,["35"] = 36,["36"] = 41,["37"] = 42,["38"] = 42,["39"] = 42,["40"] = 42,["41"] = 43,["42"] = 44,["45"] = 46,["47"] = 47,["48"] = 47,["50"] = 48,["51"] = 49,["52"] = 49,["54"] = 50,["55"] = 51,["56"] = 52,["57"] = 53,["58"] = 54,["59"] = 54,["60"] = 54,["61"] = 54,["62"] = 54,["63"] = 54,["66"] = 62,["67"] = 63,["68"] = 63,["69"] = 63,["70"] = 63,["71"] = 63,["72"] = 63,["78"] = 41,["79"] = 74,["80"] = 74,["81"] = 77,["82"] = 83,["83"] = 83,["85"] = 84,["86"] = 85,["87"] = 86,["89"] = 88,["90"] = 89,["92"] = 91,["93"] = 74,["94"] = 94,["95"] = 100,["96"] = 101,["97"] = 101,["99"] = 102,["100"] = 102,["102"] = 103,["103"] = 103,["105"] = 104,["106"] = 74,["107"] = 107,["108"] = 108,["109"] = 109,["110"] = 110,["111"] = 111,["113"] = 113,["114"] = 74,["115"] = 116,["116"] = 123,["117"] = 124,["118"] = 124,["120"] = 125,["121"] = 125,["123"] = 126,["124"] = 74,["125"] = 129,["126"] = 135,["127"] = 135,["128"] = 135,["129"] = 135,["130"] = 135,["131"] = 135,["132"] = 135,["133"] = 74,["134"] = 138,["135"] = 143,["136"] = 74,["137"] = 146,["138"] = 147,["139"] = 74,["140"] = 74});
local ____exports = {}
local ____boss_types = require("systems.boss.boss_types")
local distance2D = ____boss_types.distance2D
local ____use_abilities = require("systems.boss.brains.nevermore.use_abilities")
local useNevermoreCombatAbilities = ____use_abilities.useNevermoreCombatAbilities
local useNevermoreFarmAbilities = ____use_abilities.useNevermoreFarmAbilities
local SF_MAGIC_ITEMS = {
    "item_cyclone",
    "item_shivas_guard",
    "item_evo_archmages_staff",
    "item_evo_aether_blink",
    "item_octarine_core"
}
local SF_MAGIC_TALENTS = __TS__New(Set, {"special_bonus_unique_nevermore_7", "special_bonus_unique_nevermore_frenzy_heal_per_soul", "special_bonus_unique_nevermore_6", "special_bonus_unique_nevermore_frenzy_castspeed"})
local SF_PHYS_TALENTS = __TS__New(Set, {"special_bonus_unique_nevermore_frenzy_max_collection_count", "special_bonus_unique_nevermore_3", "special_bonus_unique_nevermore_1", "special_bonus_unique_nevermore_raze_procsattacks"})
local function isNevermoreMagicBuild(self, runtime, hero)
    if (runtime and runtime.playstyle) == "GANKER" then
        return true
    end
    for ____, itemName in ipairs(SF_MAGIC_ITEMS) do
        if hero:FindItemInInventory(itemName) ~= nil then
            return true
        end
    end
    return false
end
local function getNecromasterySouls(self, unit)
    local mod = unit:FindModifierByName("modifier_nevermore_necromastery")
    return mod and not mod:IsNull() and mod:GetStackCount() or 0
end
local function positionUnderCyclonedHero(self, ctx)
    local ____ctx_2 = ctx
    local unit = ____ctx_2.unit
    local origin = ____ctx_2.origin
    local nearbyHeroes = ____ctx_2.nearbyHeroes
    local requiem = unit:FindAbilityByName("nevermore_requiem")
    if not requiem or requiem:IsNull() or requiem:GetLevel() <= 0 or not requiem:IsFullyCastable() then
        return
    end
    for ____, hero in ipairs(nearbyHeroes) do
        do
            if not hero or hero:IsNull() or not IsValidEntity(hero) or not hero:IsAlive() then
                goto __continue10
            end
            local mod = hero:FindModifierByName("modifier_eul_cyclone")
            if not mod or mod:IsNull() then
                goto __continue10
            end
            local remaining = mod:GetRemainingTime()
            local heroPos = hero:GetAbsOrigin()
            local dist = distance2D(nil, origin, heroPos)
            if dist > 95 and remaining > 0.9 then
                ExecuteOrderFromTable({
                    UnitIndex = unit:entindex(),
                    OrderType = 1,
                    Position = heroPos,
                    Queue = false
                })
                return
            end
            if dist <= 200 and remaining > 0.25 and remaining <= 1.75 then
                ExecuteOrderFromTable({
                    UnitIndex = unit:entindex(),
                    OrderType = 8,
                    AbilityIndex = requiem:entindex(),
                    Queue = false
                })
                return
            end
        end
        ::__continue10::
    end
end
____exports.NEVERMORE_BOSS_BRAIN = {
    bossId = "evo_boss_nevermore",
    resolvePlaystyle = function(self, runtime, unit, _now, suggested)
        if runtime.inCourage then
            return "BRUISER"
        end
        local souls = getNecromasterySouls(nil, unit)
        if souls < 12 and runtime.nextItemIndex < 3 then
            return "FARMER"
        end
        if souls >= 18 and suggested == "FARMER" and unit:GetHealthPercent() >= 70 then
            return "GANKER"
        end
        return suggested
    end,
    scoreHeroTarget = function(self, _runtime, _unit, hero, dist)
        local bonus = 0
        if dist >= 180 and dist <= 780 then
            bonus = bonus + 25
        end
        if hero:GetHealthPercent() <= 45 then
            bonus = bonus + 35
        end
        if hero:HasModifier("modifier_eul_cyclone") then
            bonus = bonus + 80
        end
        return bonus
    end,
    getPreferredEngageRange = function(self, runtime, unit)
        local requiem = unit:FindAbilityByName("nevermore_requiem")
        local requiemReady = not not (requiem and not requiem:IsNull() and requiem:GetLevel() > 0 and requiem:IsFullyCastable())
        if requiemReady and (runtime.playstyle == "GANKER" or runtime.inCourage) then
            return 280
        end
        return 490
    end,
    chooseTalent = function(self, runtime, hero, _tier, left, right)
        local preferred = isNevermoreMagicBuild(nil, runtime, hero) and SF_MAGIC_TALENTS or SF_PHYS_TALENTS
        if preferred:has(left:GetAbilityName()) then
            return left
        end
        if preferred:has(right:GetAbilityName()) then
            return right
        end
        return nil
    end,
    useCombatAbilities = function(self, unit, target, nearbyHeroes, inCourage)
        return useNevermoreCombatAbilities(
            nil,
            unit,
            target,
            nearbyHeroes,
            inCourage
        )
    end,
    useFarmAbilities = function(self, unit, targetCreep, nearbyCreeps)
        return useNevermoreFarmAbilities(nil, unit, targetCreep, nearbyCreeps)
    end,
    onPostTick = function(self, ctx)
        positionUnderCyclonedHero(nil, ctx)
    end
}
return ____exports
