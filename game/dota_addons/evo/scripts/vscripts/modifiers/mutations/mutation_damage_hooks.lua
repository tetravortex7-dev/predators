local ____lualib = require("lualib_bundle")
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["5"] = 2,["6"] = 2,["7"] = 4,["8"] = 5,["9"] = 6,["10"] = 7,["11"] = 8,["12"] = 10,["13"] = 11,["14"] = 12,["17"] = 13,["20"] = 15,["21"] = 16,["24"] = 18,["25"] = 19,["26"] = 24,["28"] = 11,["29"] = 28,["30"] = 29,["33"] = 30,["36"] = 32,["37"] = 33,["40"] = 35,["41"] = 36,["42"] = 37,["43"] = 38,["44"] = 39,["45"] = 40,["46"] = 41,["49"] = 45,["50"] = 46,["51"] = 49,["52"] = 50,["53"] = 51,["54"] = 52,["55"] = 52,["56"] = 52,["57"] = 52,["58"] = 52,["59"] = 52,["60"] = 52,["63"] = 28,["64"] = 10});
local ____exports = {}
local ____damage_mitigation = require("systems.damage.damage_mitigation")
local computeResistanceMultiplier = ____damage_mitigation.computeResistanceMultiplier
local COLOSSUS_MAX_HP_BONUS_PCT = 0.04
local CHITIN_CRIT_BASE_CHANCE = 25
local CHITIN_CRIT_MAX_CHANCE = 45
local CHITIN_CRIT_MULT = 1.65
local APEX_HUNGER_GIANT_MULT = 1.15
function ____exports.registerMutationDamageHooks(self, damageFilterManager)
    damageFilterManager:registerRawHook(function(____, event, attacker, victim, isItem, abilityName, inflictor)
        if attacker == victim or attacker:GetTeamNumber() == victim:GetTeamNumber() then
            return
        end
        if event.damage <= 0 or abilityName == nil or isItem then
            return
        end
        local flags = event.damage_flags or 0
        if bit.band(flags, 16) ~= 0 then
            return
        end
        if attacker:HasModifier("modifier_evo_mut_colossus") then
            local resistFactor = computeResistanceMultiplier(nil, victim, event.damagetype_const, inflictor)
            event.damage = event.damage + attacker:GetMaxHealth() * COLOSSUS_MAX_HP_BONUS_PCT * resistFactor
        end
    end)
    damageFilterManager:registerPostRuleHook(function(____, event, attacker, victim, isItem, abilityName)
        if attacker == victim or attacker:GetTeamNumber() == victim:GetTeamNumber() then
            return
        end
        if event.damage <= 0 then
            return
        end
        local flags = event.damage_flags or 0
        if bit.band(flags, 16) ~= 0 then
            return
        end
        if attacker:HasModifier("modifier_evo_mut_apex_hunger") and victim:IsRealHero() then
            local attackerTierMod = attacker:FindModifierByName("modifier_evo_hero_tier")
            local victimTierMod = victim:FindModifierByName("modifier_evo_hero_tier")
            local attackerTier = attackerTierMod and attackerTierMod:GetStackCount() or 0
            local victimTier = victimTierMod and victimTierMod:GetStackCount() or 0
            if victim:GetLevel() > attacker:GetLevel() or victimTier > attackerTier then
                event.damage = event.damage * APEX_HUNGER_GIANT_MULT
            end
        end
        if abilityName ~= nil and not isItem and attacker:HasModifier("modifier_evo_mut_chitin_crit") then
            local intBonus = attacker:IsHero() and math.floor(attacker:GetIntellect(false) * 0.1) or 0
            local chance = math.min(CHITIN_CRIT_MAX_CHANCE, CHITIN_CRIT_BASE_CHANCE + intBonus)
            if RollPercentage(chance) then
                event.damage = event.damage * CHITIN_CRIT_MULT
                SendOverheadEventMessage(
                    nil,
                    4,
                    victim,
                    math.floor(event.damage + 0.5),
                    nil
                )
            end
        end
    end)
end
return ____exports
