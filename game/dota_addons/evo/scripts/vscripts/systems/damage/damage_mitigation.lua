local ____lualib = require("lualib_bundle")
local __TS__ArrayIncludes = ____lualib.__TS__ArrayIncludes
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["6"] = 2,["7"] = 2,["8"] = 4,["9"] = 9,["10"] = 9,["12"] = 10,["13"] = 10,["15"] = 11,["16"] = 11,["18"] = 12,["19"] = 12,["20"] = 12,["21"] = 12,["22"] = 13,["23"] = 4,["24"] = 16,["25"] = 17,["26"] = 18,["28"] = 20,["29"] = 21,["30"] = 21,["31"] = 21,["32"] = 21,["34"] = 23,["35"] = 24,["37"] = 26,["38"] = 27,["39"] = 27,["41"] = 28,["42"] = 28,["44"] = 29,["45"] = 29,["47"] = 30,["48"] = 16,["49"] = 33,["50"] = 34,["51"] = 35,["52"] = 36,["53"] = 33,["54"] = 39,["55"] = 43,["56"] = 44,["57"] = 44,["58"] = 44,["59"] = 44,["60"] = 45,["61"] = 39,["62"] = 48,["63"] = 53,["64"] = 54,["65"] = 54,["66"] = 54,["67"] = 54,["69"] = 56,["70"] = 57,["72"] = 59,["73"] = 48,["74"] = 62,["75"] = 67,["76"] = 67,["78"] = 68,["79"] = 68,["80"] = 68,["81"] = 68,["82"] = 62,["83"] = 71,["84"] = 75,["85"] = 75,["86"] = 75,["88"] = 75,["89"] = 76,["91"] = 78,["92"] = 78,["93"] = 78,["95"] = 78,["96"] = 79,["98"] = 81,["99"] = 82,["101"] = 85,["102"] = 86,["103"] = 87,["104"] = 88,["105"] = 90,["106"] = 91,["107"] = 92,["109"] = 98,["110"] = 90,["111"] = 101,["112"] = 102,["113"] = 103,["115"] = 109,["116"] = 101,["117"] = 112,["118"] = 113,["119"] = 114,["120"] = 115,["121"] = 116,["122"] = 117,["123"] = 118,["125"] = 120,["126"] = 124,["127"] = 128,["128"] = 129,["129"] = 130,["132"] = 134,["133"] = 135,["134"] = 136,["135"] = 137,["136"] = 138,["137"] = 139,["139"] = 141,["140"] = 142,["144"] = 147,["145"] = 148,["147"] = 151,["148"] = 71});
local ____exports = {}
local ____unit_helpers = require("lib.unit_helpers")
local isEvoCreepUnit = ____unit_helpers.isEvoCreepUnit
function ____exports.resolveLevelValue(self, value, level, fallback)
    if value == nil then
        return fallback
    end
    if type(value) == "number" then
        return value
    end
    if #value == 0 then
        return fallback
    end
    local idx = math.max(
        0,
        math.min(#value - 1, level - 1)
    )
    return value[idx + 1] or fallback
end
function ____exports.readUnitStat(self, unit, stat)
    if stat == "MAX_HP" then
        return unit:GetMaxHealth()
    end
    if stat == "MISSING_HP" then
        return math.max(
            0,
            unit:GetMaxHealth() - unit:GetHealth()
        )
    end
    if not unit:IsHero() then
        return 0
    end
    local hero = unit
    if stat == "STR" then
        return hero:GetStrength()
    end
    if stat == "AGI" then
        return hero:GetAgility()
    end
    if stat == "INT" then
        return hero:GetIntellect(false)
    end
    return hero:GetStrength() + hero:GetAgility() + hero:GetIntellect(false)
end
function ____exports.computePhysicalArmorFactor(self, armor)
    local denom = 1 + 0.06 * math.abs(armor)
    local reduction = 0.06 * armor / denom
    return math.max(0, 1 - reduction)
end
function ____exports.computeMagicalResistFactor(self, victim, inflictor)
    local magArmor = victim:Script_GetMagicalArmorValue(inflictor or victim)
    local clamped = math.min(
        1,
        math.max(-2, magArmor)
    )
    return math.max(0, 1 - clamped)
end
function ____exports.computeResistanceMultiplier(self, victim, damageType, inflictor)
    if damageType == 1 then
        return ____exports.computePhysicalArmorFactor(
            nil,
            victim:GetPhysicalArmorValue(false)
        )
    end
    if damageType == 2 then
        return ____exports.computeMagicalResistFactor(nil, victim, inflictor)
    end
    return 1
end
function ____exports.computeSpellAmpMultiplier(self, attacker, inflictor, applySpellAmp)
    if not inflictor or not applySpellAmp then
        return 1
    end
    return math.max(
        0,
        1 + attacker:GetSpellAmplification(false)
    )
end
function ____exports.computeModifiedDamage(self, ctx, rule)
    local ____rule_ignoreIfBaseDamageZero_0 = rule.ignoreIfBaseDamageZero
    if ____rule_ignoreIfBaseDamageZero_0 == nil then
        ____rule_ignoreIfBaseDamageZero_0 = true
    end
    if ____rule_ignoreIfBaseDamageZero_0 and ctx.damage <= 0 then
        return ctx.damage
    end
    local ____rule_ignoreIllusions_1 = rule.ignoreIllusions
    if ____rule_ignoreIllusions_1 == nil then
        ____rule_ignoreIllusions_1 = true
    end
    if ____rule_ignoreIllusions_1 and ctx.attacker:IsIllusion() then
        return ctx.damage
    end
    if rule.allowedDamageTypes and not __TS__ArrayIncludes(rule.allowedDamageTypes, ctx.damageType) then
        return ctx.damage
    end
    local nextDamage = ctx.damage
    local statVal = rule.stat and ____exports.readUnitStat(nil, ctx.attacker, rule.stat) or 0
    local cachedSpellAmp
    local cachedResistFactor
    local function getSpellAmp()
        if cachedSpellAmp == nil then
            cachedSpellAmp = ____exports.computeSpellAmpMultiplier(nil, ctx.attacker, ctx.inflictor, rule.applySpellAmp ~= false)
        end
        return cachedSpellAmp
    end
    local function getResistFactor()
        if cachedResistFactor == nil then
            cachedResistFactor = ____exports.computeResistanceMultiplier(nil, ctx.victim, ctx.damageType, ctx.inflictor)
        end
        return cachedResistFactor
    end
    if rule.mode == "STAT_PCT_MULT" then
        local pct = ____exports.resolveLevelValue(nil, rule.pctPerPoint, ctx.level, 0)
        local factor = math.max(0, 1 + statVal * pct / 100)
        nextDamage = nextDamage * factor
    elseif rule.mode == "MULTIPLIER" then
        local mult = ____exports.resolveLevelValue(nil, rule.multiplier, ctx.level, 1)
        nextDamage = nextDamage * math.max(0, mult)
    else
        local flat = (rule.mode == "FLAT_BONUS" or rule.mode == "HYBRID_STAT") and ____exports.resolveLevelValue(nil, rule.flatBonus, ctx.level, 0) or 0
        local ratio = (rule.mode == "FLAT_STAT" or rule.mode == "HYBRID_STAT") and ____exports.resolveLevelValue(nil, rule.statRatio, ctx.level, 0) or 0
        local rawBonus = flat + statVal * ratio
        if rawBonus ~= 0 then
            nextDamage = nextDamage + rawBonus * getSpellAmp(nil) * getResistFactor(nil)
        end
    end
    if rule.customModify then
        ctx.damage = nextDamage
        local custom = rule:customModify(ctx)
        if custom then
            if custom.multiplier ~= nil then
                nextDamage = nextDamage * math.max(0, custom.multiplier)
            end
            if custom.rawBonus ~= nil and custom.rawBonus ~= 0 then
                nextDamage = nextDamage + custom.rawBonus * getSpellAmp(nil) * getResistFactor(nil)
            end
        end
    end
    if rule.creepMultiplier ~= nil and isEvoCreepUnit(nil, ctx.victim) then
        nextDamage = nextDamage * math.max(0, rule.creepMultiplier)
    end
    return math.max(0, nextDamage)
end
return ____exports
