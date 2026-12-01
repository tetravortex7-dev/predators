local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local __TS__ClassExtends = ____lualib.__TS__ClassExtends
local __TS__DecorateLegacy = ____lualib.__TS__DecorateLegacy
local Set = ____lualib.Set
local __TS__New = ____lualib.__TS__New
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["10"] = 1,["11"] = 1,["12"] = 2,["13"] = 2,["14"] = 2,["15"] = 2,["16"] = 4,["17"] = 6,["18"] = 7,["19"] = 8,["20"] = 9,["21"] = 10,["22"] = 6,["23"] = 13,["24"] = 14,["25"] = 13,["26"] = 14,["27"] = 15,["28"] = 16,["29"] = 15,["30"] = 19,["31"] = 20,["32"] = 19,["33"] = 23,["34"] = 24,["35"] = 23,["36"] = 27,["37"] = 28,["38"] = 27,["39"] = 31,["40"] = 32,["41"] = 31,["42"] = 35,["43"] = 36,["44"] = 37,["45"] = 35,["46"] = 40,["47"] = 41,["48"] = 40,["49"] = 44,["50"] = 45,["51"] = 44,["52"] = 48,["53"] = 49,["54"] = 48,["55"] = 52,["56"] = 53,["57"] = 52,["58"] = 56,["59"] = 57,["60"] = 56,["61"] = 14,["62"] = 13,["63"] = 14,["65"] = 14,["66"] = 61,["67"] = 62,["68"] = 61,["69"] = 62,["71"] = 62,["72"] = 63,["73"] = 64,["74"] = 61,["75"] = 66,["76"] = 67,["77"] = 66,["78"] = 70,["79"] = 71,["80"] = 70,["81"] = 74,["82"] = 75,["83"] = 76,["84"] = 77,["87"] = 79,["88"] = 80,["91"] = 82,["92"] = 87,["93"] = 87,["94"] = 87,["95"] = 87,["96"] = 87,["97"] = 88,["98"] = 88,["99"] = 88,["100"] = 88,["101"] = 88,["102"] = 89,["103"] = 91,["104"] = 92,["105"] = 74,["106"] = 95,["107"] = 96,["110"] = 97,["111"] = 95,["112"] = 100,["113"] = 101,["114"] = 102,["117"] = 103,["118"] = 104,["119"] = 106,["120"] = 106,["121"] = 106,["122"] = 106,["123"] = 106,["124"] = 106,["125"] = 106,["126"] = 106,["127"] = 106,["128"] = 106,["129"] = 106,["130"] = 118,["132"] = 119,["133"] = 119,["135"] = 120,["136"] = 121,["137"] = 124,["138"] = 125,["139"] = 126,["140"] = 127,["141"] = 128,["142"] = 128,["143"] = 128,["144"] = 128,["145"] = 128,["146"] = 128,["147"] = 128,["153"] = 100,["154"] = 62,["155"] = 61,["156"] = 62,["158"] = 62,["159"] = 141,["160"] = 142,["161"] = 141,["162"] = 142,["163"] = 145,["164"] = 146,["165"] = 145,["166"] = 149,["167"] = 150,["168"] = 149,["169"] = 153,["170"] = 154,["171"] = 153,["172"] = 157,["173"] = 158,["174"] = 157,["175"] = 161,["176"] = 162,["177"] = 161,["178"] = 165,["179"] = 166,["180"] = 165,["181"] = 169,["182"] = 170,["183"] = 171,["186"] = 172,["187"] = 169,["188"] = 175,["189"] = 176,["192"] = 177,["193"] = 175,["194"] = 180,["195"] = 181,["198"] = 182,["199"] = 183,["201"] = 185,["202"] = 180,["203"] = 188,["204"] = 189,["205"] = 188,["206"] = 192,["207"] = 193,["208"] = 194,["209"] = 195,["211"] = 197,["212"] = 192,["213"] = 200,["214"] = 201,["215"] = 202,["218"] = 203,["219"] = 204,["220"] = 205,["221"] = 205,["222"] = 205,["223"] = 205,["224"] = 205,["225"] = 206,["226"] = 206,["227"] = 205,["228"] = 205,["229"] = 200,["230"] = 142,["231"] = 141,["232"] = 142,["234"] = 142,["235"] = 211,["236"] = 212,["237"] = 211,["238"] = 212,["240"] = 212,["241"] = 213,["242"] = 211,["243"] = 216,["244"] = 217,["245"] = 216,["246"] = 220,["247"] = 221,["248"] = 220,["249"] = 224,["250"] = 225,["251"] = 226,["252"] = 227,["255"] = 229,["256"] = 230,["257"] = 231,["260"] = 233,["261"] = 234,["262"] = 235,["263"] = 235,["264"] = 235,["265"] = 235,["266"] = 235,["267"] = 235,["268"] = 235,["269"] = 235,["270"] = 235,["271"] = 235,["272"] = 237,["273"] = 242,["274"] = 243,["275"] = 243,["276"] = 243,["277"] = 243,["278"] = 243,["279"] = 244,["280"] = 224,["281"] = 247,["282"] = 248,["285"] = 249,["286"] = 250,["287"] = 251,["288"] = 252,["290"] = 247,["291"] = 256,["292"] = 257,["293"] = 256,["294"] = 260,["295"] = 261,["296"] = 260,["297"] = 264,["298"] = 265,["299"] = 264,["300"] = 268,["301"] = 269,["302"] = 268,["303"] = 272,["304"] = 273,["305"] = 272,["306"] = 276,["307"] = 277,["308"] = 276,["309"] = 212,["310"] = 211,["311"] = 212,["313"] = 212});
local ____exports = {}
local ____game_constants = require("data.game_constants")
local EVO_CONSTANTS = ____game_constants.EVO_CONSTANTS
local ____dota_ts_adapter = require("lib.dota_ts_adapter")
local BaseModifier = ____dota_ts_adapter.BaseModifier
local dotaModifierFunction = ____dota_ts_adapter.dotaModifierFunction
local registerModifier = ____dota_ts_adapter.registerModifier
local MODIFIER_SCRIPT_PATH = "modifiers/modifier_evo_detection_slot"
function ____exports.linkDetectionSlotModifiers(self)
    LinkLuaModifier("modifier_evo_detection_gem_aura", MODIFIER_SCRIPT_PATH, 0)
    LinkLuaModifier("modifier_evo_detection_dust_cloud", MODIFIER_SCRIPT_PATH, 0)
    LinkLuaModifier("modifier_evo_detection_dust_debuff", MODIFIER_SCRIPT_PATH, 0)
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
____exports.modifier_evo_detection_dust_cloud = __TS__Class()
local modifier_evo_detection_dust_cloud = ____exports.modifier_evo_detection_dust_cloud
modifier_evo_detection_dust_cloud.name = "modifier_evo_detection_dust_cloud"
__TS__ClassExtends(modifier_evo_detection_dust_cloud, BaseModifier)
function modifier_evo_detection_dust_cloud.prototype.____constructor(self, ...)
    BaseModifier.prototype.____constructor(self, ...)
    self.radius = 1050
    self.hitUnits = __TS__New(Set)
end
function modifier_evo_detection_dust_cloud.prototype.IsHidden(self)
    return true
end
function modifier_evo_detection_dust_cloud.prototype.IsPurgable(self)
    return false
end
function modifier_evo_detection_dust_cloud.prototype.OnCreated(self, params)
    self.radius = params and params.radius or EVO_CONSTANTS.DETECTION_DUST_RADIUS
    self.hitUnits = __TS__New(Set)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not parent or parent:IsNull() or not IsValidEntity(parent) then
        return
    end
    local pfx = ParticleManager:CreateParticle("particles/items_fx/dust_of_appearance.vpcf", 8, nil)
    ParticleManager:SetParticleControl(
        pfx,
        0,
        parent:GetAbsOrigin()
    )
    ParticleManager:SetParticleControl(
        pfx,
        1,
        Vector(self.radius, 1, 1)
    )
    ParticleManager:ReleaseParticleIndex(pfx)
    self:pulse()
    self:StartIntervalThink(0.25)
end
function modifier_evo_detection_dust_cloud.prototype.OnIntervalThink(self)
    if not IsServer() then
        return
    end
    self:pulse()
end
function modifier_evo_detection_dust_cloud.prototype.pulse(self)
    local parent = self:GetParent()
    if not parent or parent:IsNull() or not IsValidEntity(parent) then
        return
    end
    local caster = self:GetCaster()
    local team = caster and not caster:IsNull() and IsValidEntity(caster) and caster:GetTeamNumber() or parent:GetTeamNumber()
    local enemies = FindUnitsInRadius(
        team,
        parent:GetAbsOrigin(),
        nil,
        self.radius,
        2,
        1 + 18,
        16 + 64,
        0,
        false
    )
    for ____, enemy in ipairs(enemies) do
        do
            if not enemy or enemy:IsNull() or not IsValidEntity(enemy) or not enemy:IsAlive() then
                goto __continue23
            end
            local debuffSource = caster and not caster:IsNull() and IsValidEntity(caster) and caster or parent
            enemy:AddNewModifier(debuffSource, nil, "modifier_evo_detection_dust_debuff", {duration = EVO_CONSTANTS.DETECTION_DUST_LINGER_DURATION})
            local eIdx = enemy:entindex()
            if not self.hitUnits:has(eIdx) then
                self.hitUnits:add(eIdx)
                if caster and not caster:IsNull() and IsValidEntity(caster) and enemy:IsInvisible() and not enemy:IsMagicImmune() then
                    ApplyDamage({
                        victim = enemy,
                        attacker = caster,
                        ability = nil,
                        damage = EVO_CONSTANTS.DETECTION_DUST_DAMAGE,
                        damage_type = 2
                    })
                end
            end
        end
        ::__continue23::
    end
end
modifier_evo_detection_dust_cloud = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_detection_dust_cloud")},
    modifier_evo_detection_dust_cloud
)
____exports.modifier_evo_detection_dust_cloud = modifier_evo_detection_dust_cloud
____exports.modifier_evo_detection_dust_debuff = __TS__Class()
local modifier_evo_detection_dust_debuff = ____exports.modifier_evo_detection_dust_debuff
modifier_evo_detection_dust_debuff.name = "modifier_evo_detection_dust_debuff"
__TS__ClassExtends(modifier_evo_detection_dust_debuff, BaseModifier)
function modifier_evo_detection_dust_debuff.prototype.IsHidden(self)
    return false
end
function modifier_evo_detection_dust_debuff.prototype.IsDebuff(self)
    return true
end
function modifier_evo_detection_dust_debuff.prototype.IsPurgable(self)
    return true
end
function modifier_evo_detection_dust_debuff.prototype.GetTexture(self)
    return "item_dust"
end
function modifier_evo_detection_dust_debuff.prototype.GetEffectName(self)
    return "particles/items_fx/dust_of_appearance_debuff.vpcf"
end
function modifier_evo_detection_dust_debuff.prototype.GetEffectAttachType(self)
    return 1
end
function modifier_evo_detection_dust_debuff.prototype.OnCreated(self)
    self.trueSightMod = nil
    if not IsServer() then
        return
    end
    self:applyTrueSight()
end
function modifier_evo_detection_dust_debuff.prototype.OnRefresh(self)
    if not IsServer() then
        return
    end
    self:applyTrueSight()
end
function modifier_evo_detection_dust_debuff.prototype.OnDestroy(self)
    if not IsServer() then
        return
    end
    if self.trueSightMod and not self.trueSightMod:IsNull() then
        self.trueSightMod:Destroy()
    end
    self.trueSightMod = nil
end
function modifier_evo_detection_dust_debuff.prototype.DeclareFunctions(self)
    return {dotaModifierFunction(nil, "MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE")}
end
function modifier_evo_detection_dust_debuff.prototype.GetModifierMoveSpeedBonus_Percentage(self)
    local parent = self:GetParent()
    if parent and not parent:IsNull() and parent:IsInvisible() then
        return EVO_CONSTANTS.DETECTION_DUST_SLOW_PCT
    end
    return 0
end
function modifier_evo_detection_dust_debuff.prototype.applyTrueSight(self)
    local parent = self:GetParent()
    if not parent or parent:IsNull() or not IsValidEntity(parent) or not parent:IsAlive() then
        return
    end
    local caster = self:GetCaster()
    local source = caster and not caster:IsNull() and IsValidEntity(caster) and caster or parent
    self.trueSightMod = parent:AddNewModifier(
        source,
        nil,
        "modifier_truesight",
        {duration = math.max(
            0.1,
            self:GetRemainingTime()
        )}
    )
end
modifier_evo_detection_dust_debuff = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_detection_dust_debuff")},
    modifier_evo_detection_dust_debuff
)
____exports.modifier_evo_detection_dust_debuff = modifier_evo_detection_dust_debuff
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
