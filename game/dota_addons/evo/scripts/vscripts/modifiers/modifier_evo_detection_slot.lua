local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local __TS__ClassExtends = ____lualib.__TS__ClassExtends
local __TS__DecorateLegacy = ____lualib.__TS__DecorateLegacy
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["8"] = 1,["9"] = 1,["10"] = 2,["11"] = 2,["12"] = 2,["13"] = 4,["14"] = 6,["15"] = 7,["16"] = 8,["17"] = 6,["18"] = 11,["19"] = 12,["20"] = 11,["21"] = 12,["22"] = 13,["23"] = 14,["24"] = 13,["25"] = 17,["26"] = 18,["27"] = 17,["28"] = 21,["29"] = 22,["30"] = 21,["31"] = 25,["32"] = 26,["33"] = 25,["34"] = 29,["35"] = 30,["36"] = 29,["37"] = 33,["38"] = 34,["39"] = 35,["40"] = 33,["41"] = 38,["42"] = 39,["43"] = 38,["44"] = 42,["45"] = 43,["46"] = 42,["47"] = 46,["48"] = 47,["49"] = 46,["50"] = 50,["51"] = 51,["52"] = 50,["53"] = 54,["54"] = 55,["55"] = 54,["56"] = 12,["57"] = 11,["58"] = 12,["60"] = 12,["61"] = 59,["62"] = 60,["63"] = 59,["64"] = 60,["66"] = 60,["67"] = 61,["68"] = 59,["69"] = 64,["70"] = 65,["71"] = 64,["72"] = 68,["73"] = 69,["74"] = 68,["75"] = 72,["76"] = 73,["77"] = 74,["78"] = 75,["81"] = 77,["82"] = 78,["83"] = 79,["86"] = 81,["87"] = 82,["88"] = 83,["89"] = 83,["90"] = 83,["91"] = 83,["92"] = 83,["93"] = 83,["94"] = 83,["95"] = 83,["96"] = 83,["97"] = 83,["98"] = 85,["99"] = 90,["100"] = 91,["101"] = 91,["102"] = 91,["103"] = 91,["104"] = 91,["105"] = 92,["106"] = 72,["107"] = 95,["108"] = 96,["111"] = 97,["112"] = 98,["113"] = 99,["114"] = 100,["116"] = 95,["117"] = 104,["118"] = 105,["119"] = 104,["120"] = 108,["121"] = 109,["122"] = 108,["123"] = 112,["124"] = 113,["125"] = 112,["126"] = 116,["127"] = 117,["128"] = 116,["129"] = 120,["130"] = 121,["131"] = 120,["132"] = 124,["133"] = 125,["134"] = 124,["135"] = 60,["136"] = 59,["137"] = 60,["139"] = 60});
local ____exports = {}
local ____game_constants = require("data.game_constants")
local EVO_CONSTANTS = ____game_constants.EVO_CONSTANTS
local ____dota_ts_adapter = require("lib.dota_ts_adapter")
local BaseModifier = ____dota_ts_adapter.BaseModifier
local registerModifier = ____dota_ts_adapter.registerModifier
local MODIFIER_SCRIPT_PATH = "modifiers/modifier_evo_detection_slot"
function ____exports.linkDetectionSlotModifiers(self)
    LinkLuaModifier("modifier_evo_detection_gem_aura", MODIFIER_SCRIPT_PATH, 0)
    LinkLuaModifier("modifier_evo_detection_gem_reveal", MODIFIER_SCRIPT_PATH, 0)
end
____exports.modifier_evo_detection_gem_aura = __TS__Class()
local modifier_evo_detection_gem_aura = ____exports.modifier_evo_detection_gem_aura
modifier_evo_detection_gem_aura.name = "modifier_evo_detection_gem_aura"
__TS__ClassExtends(modifier_evo_detection_gem_aura, BaseModifier)
function modifier_evo_detection_gem_aura.prototype.IsHidden(self)
    return false
end
function modifier_evo_detection_gem_aura.prototype.IsDebuff(self)
    return false
end
function modifier_evo_detection_gem_aura.prototype.IsPurgable(self)
    return false
end
function modifier_evo_detection_gem_aura.prototype.RemoveOnDeath(self)
    return false
end
function modifier_evo_detection_gem_aura.prototype.GetTexture(self)
    return "item_gem"
end
function modifier_evo_detection_gem_aura.prototype.IsAura(self)
    local parent = self:GetParent()
    return parent ~= nil and not parent:IsNull() and IsValidEntity(parent) and parent:IsAlive()
end
function modifier_evo_detection_gem_aura.prototype.GetModifierAura(self)
    return "modifier_truesight"
end
function modifier_evo_detection_gem_aura.prototype.GetAuraRadius(self)
    return EVO_CONSTANTS.DETECTION_GEM_AURA_RADIUS
end
function modifier_evo_detection_gem_aura.prototype.GetAuraSearchTeam(self)
    return 2
end
function modifier_evo_detection_gem_aura.prototype.GetAuraSearchType(self)
    return 1 + 18 + 32
end
function modifier_evo_detection_gem_aura.prototype.GetAuraSearchFlags(self)
    return 16 + 64
end
modifier_evo_detection_gem_aura = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_detection_gem_aura")},
    modifier_evo_detection_gem_aura
)
____exports.modifier_evo_detection_gem_aura = modifier_evo_detection_gem_aura
____exports.modifier_evo_detection_gem_reveal = __TS__Class()
local modifier_evo_detection_gem_reveal = ____exports.modifier_evo_detection_gem_reveal
modifier_evo_detection_gem_reveal.name = "modifier_evo_detection_gem_reveal"
__TS__ClassExtends(modifier_evo_detection_gem_reveal, BaseModifier)
function modifier_evo_detection_gem_reveal.prototype.____constructor(self, ...)
    BaseModifier.prototype.____constructor(self, ...)
    self.radius = 300
end
function modifier_evo_detection_gem_reveal.prototype.IsHidden(self)
    return true
end
function modifier_evo_detection_gem_reveal.prototype.IsPurgable(self)
    return false
end
function modifier_evo_detection_gem_reveal.prototype.OnCreated(self, params)
    self.radius = params and params.radius or EVO_CONSTANTS.DETECTION_GEM_ACTIVE_RADIUS
    self.pfx = nil
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local caster = self:GetCaster()
    if not parent or parent:IsNull() or not IsValidEntity(parent) then
        return
    end
    local origin = parent:GetAbsOrigin()
    local team = caster and not caster:IsNull() and IsValidEntity(caster) and caster:GetTeamNumber() or parent:GetTeamNumber()
    AddFOWViewer(
        team,
        origin,
        self.radius,
        math.max(
            0.1,
            self:GetDuration()
        ),
        false
    )
    self.pfx = ParticleManager:CreateParticle("particles/items_fx/gem_truesight_aura.vpcf", 8, nil)
    ParticleManager:SetParticleControl(self.pfx, 0, origin)
    ParticleManager:SetParticleControl(
        self.pfx,
        1,
        Vector(self.radius, 0, 0)
    )
    ParticleManager:SetParticleControl(self.pfx, 3, origin)
end
function modifier_evo_detection_gem_reveal.prototype.OnDestroy(self)
    if not IsServer() then
        return
    end
    if self.pfx ~= nil then
        ParticleManager:DestroyParticle(self.pfx, false)
        ParticleManager:ReleaseParticleIndex(self.pfx)
        self.pfx = nil
    end
end
function modifier_evo_detection_gem_reveal.prototype.IsAura(self)
    return true
end
function modifier_evo_detection_gem_reveal.prototype.GetModifierAura(self)
    return "modifier_truesight"
end
function modifier_evo_detection_gem_reveal.prototype.GetAuraRadius(self)
    return self.radius or EVO_CONSTANTS.DETECTION_GEM_ACTIVE_RADIUS
end
function modifier_evo_detection_gem_reveal.prototype.GetAuraSearchTeam(self)
    return 2
end
function modifier_evo_detection_gem_reveal.prototype.GetAuraSearchType(self)
    return 1 + 18 + 32
end
function modifier_evo_detection_gem_reveal.prototype.GetAuraSearchFlags(self)
    return 16 + 64
end
modifier_evo_detection_gem_reveal = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_detection_gem_reveal")},
    modifier_evo_detection_gem_reveal
)
____exports.modifier_evo_detection_gem_reveal = modifier_evo_detection_gem_reveal
return ____exports
