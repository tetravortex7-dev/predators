local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local __TS__ClassExtends = ____lualib.__TS__ClassExtends
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter
local __TS__DecorateLegacy = ____lualib.__TS__DecorateLegacy
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["9"] = 1,["10"] = 2,["11"] = 3,["12"] = 4,["13"] = 7,["14"] = 8,["15"] = 7,["16"] = 8,["17"] = 12,["18"] = 13,["19"] = 12,["20"] = 16,["21"] = 17,["22"] = 16,["23"] = 20,["24"] = 21,["25"] = 20,["26"] = 24,["27"] = 25,["28"] = 24,["29"] = 28,["30"] = 29,["31"] = 28,["32"] = 32,["33"] = 33,["34"] = 34,["35"] = 34,["36"] = 34,["37"] = 34,["38"] = 35,["39"] = 36,["42"] = 37,["43"] = 38,["44"] = 39,["45"] = 32,["46"] = 42,["47"] = 43,["48"] = 44,["49"] = 45,["50"] = 45,["51"] = 45,["52"] = 45,["54"] = 47,["56"] = 49,["59"] = 50,["60"] = 51,["61"] = 42,["62"] = 54,["63"] = 55,["64"] = 54,["65"] = 58,["66"] = 59,["67"] = 59,["68"] = 59,["69"] = 59,["70"] = 58,["71"] = 62,["72"] = 63,["75"] = 64,["76"] = 62,["77"] = 67,["78"] = 68,["79"] = 69,["80"] = 70,["81"] = 71,["84"] = 74,["85"] = 74,["86"] = 74,["87"] = 74,["88"] = 74,["89"] = 74,["90"] = 74,["91"] = 74,["92"] = 74,["93"] = 74,["94"] = 74,["95"] = 74,["96"] = 74,["97"] = 74,["98"] = 85,["99"] = 86,["100"] = 67,["101"] = 89,["102"] = 90,["103"] = 89,["104"] = 93,["105"] = 94,["106"] = 94,["107"] = 94,["108"] = 94,["109"] = 94,["110"] = 94,["111"] = 94,["112"] = 94,["113"] = 93,["114"] = 104,["115"] = 105,["116"] = 106,["117"] = 107,["118"] = 104,["119"] = 110,["120"] = 111,["121"] = 112,["122"] = 110,["123"] = 115,["124"] = 116,["125"] = 117,["126"] = 117,["127"] = 117,["128"] = 117,["129"] = 115,["130"] = 120,["131"] = 121,["132"] = 120,["133"] = 124,["134"] = 125,["135"] = 124,["136"] = 128,["137"] = 129,["138"] = 128,["139"] = 8,["140"] = 7,["141"] = 8,["143"] = 8});
local ____exports = {}
local ____dota_ts_adapter = require("lib.dota_ts_adapter")
local BaseModifier = ____dota_ts_adapter.BaseModifier
local dotaModifierFunction = ____dota_ts_adapter.dotaModifierFunction
local registerModifier = ____dota_ts_adapter.registerModifier
____exports.modifier_evo_boss_resilience = __TS__Class()
local modifier_evo_boss_resilience = ____exports.modifier_evo_boss_resilience
modifier_evo_boss_resilience.name = "modifier_evo_boss_resilience"
__TS__ClassExtends(modifier_evo_boss_resilience, BaseModifier)
function modifier_evo_boss_resilience.prototype.IsHidden(self)
    return false
end
function modifier_evo_boss_resilience.prototype.IsDebuff(self)
    return false
end
function modifier_evo_boss_resilience.prototype.IsPurgable(self)
    return false
end
function modifier_evo_boss_resilience.prototype.RemoveOnDeath(self)
    return false
end
function modifier_evo_boss_resilience.prototype.GetTexture(self)
    return "roshan_spell_block"
end
function modifier_evo_boss_resilience.prototype.OnCreated(self, params)
    self.nearbyEnemies = 0
    self.lobbyTier = math.max(
        1,
        math.floor(params and params.lobby_tier or 1)
    )
    self:SetHasCustomTransmitterData(true)
    if not IsServer() then
        return
    end
    self:updateNearbyEnemyCount()
    self:SendBuffRefreshToClients()
    self:StartIntervalThink(0.5)
end
function modifier_evo_boss_resilience.prototype.OnRefresh(self, params)
    self.nearbyEnemies = self.nearbyEnemies or 0
    if (params and params.lobby_tier) ~= nil then
        self.lobbyTier = math.max(
            1,
            math.floor(params.lobby_tier)
        )
    else
        self.lobbyTier = self.lobbyTier or 1
    end
    if not IsServer() then
        return
    end
    self:updateNearbyEnemyCount()
    self:SendBuffRefreshToClients()
end
function modifier_evo_boss_resilience.prototype.AddCustomTransmitterData(self)
    return {lobbyTier = self.lobbyTier or 1}
end
function modifier_evo_boss_resilience.prototype.HandleCustomTransmitterData(self, data)
    self.lobbyTier = math.max(
        1,
        math.floor(data.lobbyTier or 1)
    )
end
function modifier_evo_boss_resilience.prototype.OnIntervalThink(self)
    if not IsServer() then
        return
    end
    self:updateNearbyEnemyCount()
end
function modifier_evo_boss_resilience.prototype.updateNearbyEnemyCount(self)
    local parent = self:GetParent()
    if not parent or parent:IsNull() or not IsValidEntity(parent) or not parent:IsAlive() then
        self.nearbyEnemies = 0
        self:SetStackCount(0)
        return
    end
    local heroes = __TS__ArrayFilter(
        FindUnitsInRadius(
            parent:GetTeamNumber(),
            parent:GetAbsOrigin(),
            nil,
            900,
            2,
            1,
            256,
            0,
            false
        ),
        function(____, h) return h and not h:IsNull() and IsValidEntity(h) and h:IsAlive() and h:IsRealHero() end
    )
    self.nearbyEnemies = #heroes
    self:SetStackCount(self.nearbyEnemies)
end
function modifier_evo_boss_resilience.prototype.getExtraTier(self)
    return math.max(0, (self.lobbyTier or 1) - 1)
end
function modifier_evo_boss_resilience.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATUS_RESISTANCE_STACKING"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MAGICAL_RESISTANCE_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_HEALTH_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_BASEDAMAGEOUTGOING_PERCENTAGE"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT")
    }
end
function modifier_evo_boss_resilience.prototype.GetModifierStatusResistanceStacking(self)
    local count = self:GetStackCount()
    local extra = math.max(0, count - 1) * 15
    return math.min(55, 15 + extra)
end
function modifier_evo_boss_resilience.prototype.GetModifierPhysicalArmorBonus(self)
    local count = self:GetStackCount()
    return math.max(0, count - 1) * 4 + self:getExtraTier() * 3
end
function modifier_evo_boss_resilience.prototype.GetModifierMagicalResistanceBonus(self)
    local count = self:GetStackCount()
    return math.min(
        24,
        math.max(0, count - 1) * 8
    )
end
function modifier_evo_boss_resilience.prototype.GetModifierHealthBonus(self)
    return self:getExtraTier() * 650
end
function modifier_evo_boss_resilience.prototype.GetModifierBaseDamageOutgoing_Percentage(self)
    return self:getExtraTier() * 15
end
function modifier_evo_boss_resilience.prototype.GetModifierAttackSpeedBonus_Constant(self)
    return self:getExtraTier() * 14
end
modifier_evo_boss_resilience = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_boss_resilience")},
    modifier_evo_boss_resilience
)
____exports.modifier_evo_boss_resilience = modifier_evo_boss_resilience
return ____exports
