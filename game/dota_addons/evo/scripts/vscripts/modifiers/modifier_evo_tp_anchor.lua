local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local __TS__ClassExtends = ____lualib.__TS__ClassExtends
local __TS__DecorateLegacy = ____lualib.__TS__DecorateLegacy
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["8"] = 1,["9"] = 2,["10"] = 3,["11"] = 4,["12"] = 7,["13"] = 8,["14"] = 7,["15"] = 8,["16"] = 9,["17"] = 10,["18"] = 9,["19"] = 13,["20"] = 14,["21"] = 13,["22"] = 17,["23"] = 18,["24"] = 17,["25"] = 21,["26"] = 22,["27"] = 22,["28"] = 22,["29"] = 22,["30"] = 22,["31"] = 22,["32"] = 22,["33"] = 22,["34"] = 22,["35"] = 22,["36"] = 21,["37"] = 8,["38"] = 7,["39"] = 8,["41"] = 8});
local ____exports = {}
local ____dota_ts_adapter = require("lib.dota_ts_adapter")
local BaseModifier = ____dota_ts_adapter.BaseModifier
local dotaModifierState = ____dota_ts_adapter.dotaModifierState
local registerModifier = ____dota_ts_adapter.registerModifier
____exports.modifier_evo_tp_anchor = __TS__Class()
local modifier_evo_tp_anchor = ____exports.modifier_evo_tp_anchor
modifier_evo_tp_anchor.name = "modifier_evo_tp_anchor"
__TS__ClassExtends(modifier_evo_tp_anchor, BaseModifier)
function modifier_evo_tp_anchor.prototype.IsHidden(self)
    return true
end
function modifier_evo_tp_anchor.prototype.IsPurgable(self)
    return false
end
function modifier_evo_tp_anchor.prototype.RemoveOnDeath(self)
    return false
end
function modifier_evo_tp_anchor.prototype.CheckState(self)
    return {
        [dotaModifierState(nil, "MODIFIER_STATE_INVULNERABLE")] = true,
        [dotaModifierState(nil, "MODIFIER_STATE_NO_HEALTH_BAR")] = true,
        [dotaModifierState(nil, "MODIFIER_STATE_UNSELECTABLE")] = true,
        [dotaModifierState(nil, "MODIFIER_STATE_NO_UNIT_COLLISION")] = true,
        [dotaModifierState(nil, "MODIFIER_STATE_NOT_ON_MINIMAP")] = true,
        [dotaModifierState(nil, "MODIFIER_STATE_DISARMED")] = true,
        [dotaModifierState(nil, "MODIFIER_STATE_MAGIC_IMMUNE")] = true,
        [dotaModifierState(nil, "MODIFIER_STATE_ATTACK_IMMUNE")] = true
    }
end
modifier_evo_tp_anchor = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_tp_anchor")},
    modifier_evo_tp_anchor
)
____exports.modifier_evo_tp_anchor = modifier_evo_tp_anchor
return ____exports
