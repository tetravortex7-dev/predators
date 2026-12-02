local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["8"] = 1,["9"] = 5,["10"] = 6,["11"] = 8,["12"] = 8,["13"] = 25,["14"] = 25,["15"] = 25,["17"] = 26,["18"] = 27,["19"] = 28,["20"] = 29,["21"] = 30,["22"] = 25,["23"] = 32,["24"] = 33,["25"] = 34,["26"] = 34,["28"] = 36,["29"] = 37,["30"] = 37,["31"] = 37,["32"] = 37,["33"] = 32,["34"] = 40,["35"] = 41,["36"] = 41,["37"] = 40,["38"] = 44,["39"] = 45,["40"] = 45,["41"] = 44,["42"] = 48,["43"] = 49,["44"] = 49,["45"] = 48,["46"] = 52,["47"] = 53,["48"] = 53,["49"] = 52,["50"] = 56,["51"] = 57,["52"] = 56,["53"] = 60,["54"] = 61,["55"] = 60,["56"] = 64,["57"] = 65,["58"] = 66,["60"] = 69,["61"] = 70,["62"] = 71,["63"] = 72,["65"] = 74,["66"] = 75,["68"] = 78,["69"] = 79,["70"] = 80,["73"] = 83,["74"] = 84,["76"] = 87,["77"] = 88,["78"] = 89,["79"] = 90,["80"] = 91,["81"] = 92,["82"] = 93,["83"] = 94,["84"] = 98,["85"] = 99,["86"] = 100,["87"] = 101,["88"] = 101,["89"] = 101,["91"] = 101,["93"] = 101,["97"] = 106,["98"] = 107,["99"] = 107,["100"] = 107,["101"] = 107,["102"] = 107,["103"] = 107,["104"] = 107,["105"] = 107,["106"] = 107,["108"] = 109,["109"] = 110,["110"] = 111,["112"] = 114,["113"] = 115,["114"] = 116,["115"] = 117,["116"] = 118,["117"] = 118,["118"] = 118,["119"] = 118,["120"] = 119,["121"] = 119,["122"] = 119,["123"] = 119,["124"] = 119,["125"] = 119,["126"] = 119,["127"] = 119,["128"] = 119,["129"] = 119,["130"] = 129,["131"] = 130,["132"] = 131,["133"] = 132,["136"] = 135,["139"] = 139,["140"] = 140,["141"] = 141,["142"] = 141,["143"] = 141,["144"] = 141,["145"] = 141,["146"] = 141,["147"] = 141,["148"] = 141,["149"] = 141,["151"] = 143,["152"] = 144,["155"] = 148,["156"] = 64});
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
    self.postRuleHooks = {}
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
function DamageFilterManager.prototype.registerPostRuleHook(self, hook)
    local ____self_postRuleHooks_3 = self.postRuleHooks
    ____self_postRuleHooks_3[#____self_postRuleHooks_3 + 1] = hook
end
function DamageFilterManager.prototype.registerPostModifier(self, hook)
    local ____self_postModifiers_4 = self.postModifiers
    ____self_postModifiers_4[#____self_postModifiers_4 + 1] = hook
end
function DamageFilterManager.prototype.registerRule(self, inflictorName, rule)
    self.runtimeRules:set(inflictorName, rule)
end
function DamageFilterManager.prototype.unregisterRule(self, inflictorName)
    self.runtimeRules:delete(inflictorName)
end
function DamageFilterManager.prototype.onDamageFilter(self, event)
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
    for ____, guard in ipairs(self.guards) do
        if not guard(nil, event, attacker, victim) then
            return false
        end
    end
    if event.damage <= 0 then
        return true
    end
    local inflictor
    local abilityName
    local isItem = false
    local inflictorIndex = event.entindex_inflictor_const
    if inflictorIndex ~= nil then
        local scriptEnt = EntIndexToHScript(inflictorIndex)
        if scriptEnt and not scriptEnt:IsNull() and IsValidEntity(scriptEnt) then
            local candidate = scriptEnt
            if candidate.GetAbilityName ~= nil then
                inflictor = scriptEnt
                abilityName = candidate:GetAbilityName()
                local ____temp_5
                if candidate.IsItem ~= nil then
                    ____temp_5 = candidate:IsItem()
                else
                    ____temp_5 = false
                end
                isItem = ____temp_5
            end
        end
    end
    for ____, hook in ipairs(self.rawHooks) do
        hook(
            nil,
            event,
            attacker,
            victim,
            isItem,
            abilityName,
            inflictor
        )
    end
    if event.damage <= 0 then
        event.damage = 0
        return true
    end
    if abilityName ~= nil then
        local rule = self.runtimeRules:get(abilityName) or getDamageRule(nil, abilityName)
        local hasPostMods = #self.postModifiers > 0
        if rule ~= nil or hasPostMods then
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
            if hasPostMods then
                for ____, postMod in ipairs(self.postModifiers) do
                    nextDamage = postMod(nil, ctx, nextDamage)
                end
            end
            event.damage = math.max(0, nextDamage)
        end
    end
    if event.damage > 0 then
        for ____, hook in ipairs(self.postRuleHooks) do
            hook(
                nil,
                event,
                attacker,
                victim,
                isItem,
                abilityName,
                inflictor
            )
        end
        if event.damage < 0 then
            event.damage = 0
        end
    end
    return true
end
return ____exports
