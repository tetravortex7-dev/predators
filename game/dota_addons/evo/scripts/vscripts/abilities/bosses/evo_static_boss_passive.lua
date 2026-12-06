local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local __TS__ClassExtends = ____lualib.__TS__ClassExtends
local __TS__DecorateLegacy = ____lualib.__TS__DecorateLegacy
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["8"] = 1,["9"] = 2,["10"] = 3,["11"] = 4,["12"] = 5,["13"] = 6,["14"] = 7,["15"] = 10,["16"] = 16,["17"] = 17,["18"] = 16,["19"] = 17,["20"] = 18,["21"] = 19,["22"] = 18,["23"] = 17,["24"] = 16,["25"] = 17,["27"] = 17,["28"] = 23,["29"] = 24,["30"] = 23,["31"] = 24,["33"] = 24,["34"] = 25,["35"] = 26,["36"] = 23,["37"] = 28,["38"] = 29,["39"] = 28,["40"] = 32,["41"] = 33,["42"] = 32,["43"] = 36,["44"] = 37,["45"] = 36,["46"] = 40,["47"] = 41,["48"] = 42,["49"] = 43,["50"] = 40,["51"] = 46,["52"] = 47,["53"] = 47,["54"] = 47,["55"] = 47,["56"] = 47,["57"] = 46,["58"] = 54,["59"] = 55,["60"] = 54,["61"] = 58,["62"] = 59,["63"] = 58,["64"] = 62,["65"] = 63,["66"] = 62,["67"] = 66,["68"] = 67,["69"] = 66,["70"] = 70,["71"] = 71,["72"] = 70,["73"] = 74,["74"] = 75,["75"] = 74,["76"] = 78,["77"] = 79,["78"] = 78,["79"] = 82,["80"] = 83,["81"] = 82,["82"] = 86,["83"] = 87,["84"] = 86,["85"] = 24,["86"] = 23,["87"] = 24,["89"] = 24});
local ____exports = {}
local ____dota_ts_adapter = require("lib.dota_ts_adapter")
local BaseAbility = ____dota_ts_adapter.BaseAbility
local BaseModifier = ____dota_ts_adapter.BaseModifier
local dotaModifierFunction = ____dota_ts_adapter.dotaModifierFunction
local dotaModifierState = ____dota_ts_adapter.dotaModifierState
local registerAbility = ____dota_ts_adapter.registerAbility
local registerModifier = ____dota_ts_adapter.registerModifier
LinkLuaModifier("modifier_evo_static_boss_passive", "abilities/bosses/evo_static_boss_passive", 0)
____exports.evo_static_boss_passive = __TS__Class()
local evo_static_boss_passive = ____exports.evo_static_boss_passive
evo_static_boss_passive.name = "evo_static_boss_passive"
__TS__ClassExtends(evo_static_boss_passive, BaseAbility)
function evo_static_boss_passive.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_static_boss_passive"
end
evo_static_boss_passive = __TS__DecorateLegacy(
    {registerAbility(nil, "evo_static_boss_passive")},
    evo_static_boss_passive
)
____exports.evo_static_boss_passive = evo_static_boss_passive
____exports.modifier_evo_static_boss_passive = __TS__Class()
local modifier_evo_static_boss_passive = ____exports.modifier_evo_static_boss_passive
modifier_evo_static_boss_passive.name = "modifier_evo_static_boss_passive"
__TS__ClassExtends(modifier_evo_static_boss_passive, BaseModifier)
function modifier_evo_static_boss_passive.prototype.____constructor(self, ...)
    BaseModifier.prototype.____constructor(self, ...)
    self.trueSightRadius = 1000
    self.statusResistance = 35
end
function modifier_evo_static_boss_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_static_boss_passive.prototype.IsPurgable(self)
    return false
end
function modifier_evo_static_boss_passive.prototype.OnCreated(self)
    self:OnRefresh()
end
function modifier_evo_static_boss_passive.prototype.OnRefresh(self)
    local ability = self:GetAbility()
    self.trueSightRadius = ability and not ability:IsNull() and ability:GetSpecialValueFor("true_sight_radius") or 1000
    self.statusResistance = ability and not ability:IsNull() and ability:GetSpecialValueFor("status_resistance") or 35
end
function modifier_evo_static_boss_passive.prototype.CheckState(self)
    return {
        [dotaModifierState(nil, "MODIFIER_STATE_CANNOT_MISS")] = true,
        [dotaModifierState(nil, "MODIFIER_STATE_FLYING_FOR_PATHING_PURPOSES_ONLY")] = true,
        [dotaModifierState(nil, "MODIFIER_STATE_UNSLOWABLE")] = true
    }
end
function modifier_evo_static_boss_passive.prototype.DeclareFunctions(self)
    return {dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATUS_RESISTANCE_STACKING")}
end
function modifier_evo_static_boss_passive.prototype.GetModifierStatusResistanceStacking(self)
    return self.statusResistance or 35
end
function modifier_evo_static_boss_passive.prototype.IsAura(self)
    return true
end
function modifier_evo_static_boss_passive.prototype.GetAuraRadius(self)
    return self.trueSightRadius or 1000
end
function modifier_evo_static_boss_passive.prototype.GetModifierAura(self)
    return "modifier_truesight"
end
function modifier_evo_static_boss_passive.prototype.GetAuraSearchTeam(self)
    return 2
end
function modifier_evo_static_boss_passive.prototype.GetAuraSearchType(self)
    return 1 + 18 + 32
end
function modifier_evo_static_boss_passive.prototype.GetAuraSearchFlags(self)
    return 16 + 64
end
function modifier_evo_static_boss_passive.prototype.GetAuraDuration(self)
    return 0.5
end
modifier_evo_static_boss_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_static_boss_passive")},
    modifier_evo_static_boss_passive
)
____exports.modifier_evo_static_boss_passive = modifier_evo_static_boss_passive
return ____exports
