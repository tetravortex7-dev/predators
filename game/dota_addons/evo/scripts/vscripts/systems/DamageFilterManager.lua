local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["8"] = 1,["9"] = 5,["10"] = 6,["11"] = 8,["12"] = 8,["13"] = 19,["14"] = 19,["15"] = 19,["17"] = 20,["18"] = 21,["19"] = 22,["20"] = 23,["21"] = 19,["22"] = 25,["23"] = 26,["24"] = 27,["25"] = 27,["27"] = 29,["28"] = 30,["29"] = 30,["30"] = 30,["31"] = 30,["32"] = 25,["33"] = 33,["34"] = 34,["35"] = 34,["36"] = 33,["37"] = 37,["38"] = 38,["39"] = 38,["40"] = 37,["41"] = 41,["42"] = 42,["43"] = 42,["44"] = 41,["45"] = 45,["46"] = 46,["47"] = 45,["48"] = 49,["49"] = 50,["50"] = 49,["51"] = 53,["52"] = 56,["53"] = 57,["55"] = 59,["56"] = 60,["57"] = 61,["59"] = 63,["60"] = 67,["61"] = 68,["63"] = 70,["64"] = 71,["65"] = 72,["66"] = 72,["67"] = 72,["69"] = 72,["71"] = 72,["72"] = 73,["73"] = 53,["74"] = 76,["75"] = 77,["76"] = 78,["77"] = 79,["80"] = 83,["81"] = 84,["83"] = 87,["84"] = 88,["85"] = 89,["86"] = 90,["88"] = 92,["89"] = 93,["91"] = 96,["92"] = 96,["93"] = 96,["94"] = 96,["95"] = 97,["96"] = 98,["97"] = 98,["98"] = 98,["99"] = 98,["100"] = 98,["101"] = 98,["102"] = 98,["103"] = 98,["105"] = 100,["106"] = 101,["108"] = 103,["109"] = 104,["111"] = 107,["112"] = 108,["113"] = 108,["114"] = 108,["115"] = 108,["116"] = 109,["117"] = 109,["118"] = 109,["119"] = 109,["120"] = 109,["121"] = 109,["122"] = 109,["123"] = 109,["124"] = 109,["125"] = 109,["126"] = 120,["127"] = 121,["128"] = 122,["130"] = 124,["131"] = 126,["132"] = 76});
local ____exports = {}
local ____damage_rules = require("data.damage_rules")
local getDamageRule = ____damage_rules.getDamageRule
local getGlobalDamagePostModifiers = ____damage_rules.getGlobalDamagePostModifiers
local ____damage_mitigation = require("systems.damage.damage_mitigation")
local computeModifiedDamage = ____damage_mitigation.computeModifiedDamage
____exports.DamageFilterManager = __TS__Class()
local DamageFilterManager = ____exports.DamageFilterManager
DamageFilterManager.name = "DamageFilterManager"
function DamageFilterManager.prototype.____constructor(self)
    self.guards = {}
    self.rawHooks = {}
    self.postModifiers = {}
    self.runtimeRules = __TS__New(Map)
end
function DamageFilterManager.prototype.init(self)
    for ____, hook in ipairs(getGlobalDamagePostModifiers(nil)) do
        local ____self_postModifiers_0 = self.postModifiers
        ____self_postModifiers_0[#____self_postModifiers_0 + 1] = hook
    end
    local gameMode = GameRules:GetGameModeEntity()
    gameMode:SetDamageFilter(
        function(____, event) return self:onDamageFilter(event) end,
        self
    )
end
function DamageFilterManager.prototype.registerGuard(self, guard)
    local ____self_guards_1 = self.guards
    ____self_guards_1[#____self_guards_1 + 1] = guard
end
function DamageFilterManager.prototype.registerRawHook(self, hook)
    local ____self_rawHooks_2 = self.rawHooks
    ____self_rawHooks_2[#____self_rawHooks_2 + 1] = hook
end
function DamageFilterManager.prototype.registerPostModifier(self, hook)
    local ____self_postModifiers_3 = self.postModifiers
    ____self_postModifiers_3[#____self_postModifiers_3 + 1] = hook
end
function DamageFilterManager.prototype.registerRule(self, inflictorName, rule)
    self.runtimeRules:set(inflictorName, rule)
end
function DamageFilterManager.prototype.unregisterRule(self, inflictorName)
    self.runtimeRules:delete(inflictorName)
end
function DamageFilterManager.prototype.resolveInflictor(self, inflictorIndex)
    if inflictorIndex == nil then
        return {isItem = false}
    end
    local scriptEnt = EntIndexToHScript(inflictorIndex)
    if not scriptEnt or scriptEnt:IsNull() or not IsValidEntity(scriptEnt) then
        return {isItem = false}
    end
    local candidate = scriptEnt
    if candidate.GetAbilityName == nil then
        return {isItem = false}
    end
    local inflictor = scriptEnt
    local abilityName = candidate:GetAbilityName()
    local ____temp_4
    if candidate.IsItem ~= nil then
        ____temp_4 = candidate:IsItem()
    else
        ____temp_4 = false
    end
    local isItem = ____temp_4
    return {inflictor = inflictor, abilityName = abilityName, isItem = isItem}
end
function DamageFilterManager.prototype.onDamageFilter(self, event)
    for ____, guard in ipairs(self.guards) do
        if not guard(nil, event) then
            return false
        end
    end
    if event.entindex_attacker_const == nil or event.entindex_victim_const == nil then
        return true
    end
    local attacker = EntIndexToHScript(event.entindex_attacker_const)
    local victim = EntIndexToHScript(event.entindex_victim_const)
    if not attacker or attacker:IsNull() or not IsValidEntity(attacker) or not attacker:IsBaseNPC() then
        return true
    end
    if not victim or victim:IsNull() or not IsValidEntity(victim) or not victim:IsBaseNPC() then
        return true
    end
    local ____temp_5 = self:resolveInflictor(event.entindex_inflictor_const)
    local inflictor = ____temp_5.inflictor
    local abilityName = ____temp_5.abilityName
    local isItem = ____temp_5.isItem
    for ____, hook in ipairs(self.rawHooks) do
        hook(
            nil,
            event,
            attacker,
            victim,
            isItem,
            abilityName
        )
    end
    if event.damage < 0 then
        event.damage = 0
    end
    if not abilityName then
        return true
    end
    local rule = self.runtimeRules:get(abilityName) or getDamageRule(nil, abilityName)
    local level = inflictor and math.max(
        1,
        inflictor:GetLevel()
    ) or 1
    local ctx = {
        attacker = attacker,
        victim = victim,
        inflictor = inflictor,
        abilityName = abilityName,
        isItem = isItem,
        damageType = event.damagetype_const,
        damage = event.damage,
        level = level
    }
    local nextDamage = rule and computeModifiedDamage(nil, ctx, rule) or event.damage
    for ____, postMod in ipairs(self.postModifiers) do
        nextDamage = postMod(nil, ctx, nextDamage)
    end
    event.damage = math.max(0, nextDamage)
    return true
end
return ____exports
