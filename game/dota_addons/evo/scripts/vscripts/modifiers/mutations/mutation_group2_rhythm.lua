local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local __TS__ClassExtends = ____lualib.__TS__ClassExtends
local __TS__DecorateLegacy = ____lualib.__TS__DecorateLegacy
local Set = ____lualib.Set
local __TS__New = ____lualib.__TS__New
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["10"] = 1,["11"] = 1,["12"] = 1,["13"] = 1,["14"] = 3,["15"] = 5,["16"] = 5,["17"] = 5,["18"] = 5,["19"] = 5,["20"] = 5,["21"] = 5,["22"] = 13,["23"] = 14,["24"] = 15,["26"] = 13,["27"] = 19,["28"] = 19,["29"] = 19,["30"] = 20,["31"] = 21,["32"] = 20,["33"] = 24,["34"] = 25,["35"] = 24,["36"] = 28,["37"] = 29,["38"] = 28,["39"] = 32,["40"] = 33,["41"] = 32,["42"] = 36,["43"] = 37,["44"] = 36,["45"] = 41,["46"] = 42,["47"] = 41,["48"] = 42,["49"] = 46,["50"] = 47,["51"] = 46,["52"] = 50,["53"] = 51,["54"] = 52,["55"] = 50,["56"] = 55,["57"] = 56,["58"] = 57,["59"] = 55,["60"] = 60,["61"] = 61,["62"] = 60,["63"] = 64,["64"] = 65,["67"] = 66,["68"] = 67,["71"] = 68,["74"] = 70,["75"] = 71,["78"] = 75,["79"] = 76,["80"] = 77,["81"] = 77,["82"] = 77,["83"] = 77,["85"] = 78,["86"] = 78,["88"] = 79,["89"] = 80,["90"] = 81,["92"] = 83,["93"] = 84,["94"] = 84,["96"] = 85,["97"] = 86,["98"] = 87,["99"] = 88,["100"] = 89,["104"] = 78,["107"] = 64,["108"] = 42,["109"] = 41,["110"] = 42,["112"] = 42,["113"] = 95,["114"] = 96,["115"] = 95,["116"] = 96,["117"] = 97,["118"] = 98,["119"] = 97,["120"] = 96,["121"] = 95,["122"] = 96,["124"] = 96,["125"] = 102,["126"] = 103,["127"] = 102,["128"] = 103,["129"] = 106,["130"] = 107,["131"] = 106,["132"] = 110,["133"] = 111,["134"] = 110,["135"] = 114,["136"] = 115,["137"] = 114,["138"] = 118,["139"] = 119,["140"] = 118,["141"] = 122,["142"] = 123,["145"] = 124,["146"] = 125,["149"] = 126,["152"] = 127,["153"] = 128,["156"] = 130,["157"] = 122,["158"] = 103,["159"] = 102,["160"] = 103,["162"] = 103,["163"] = 136,["164"] = 137,["165"] = 136,["166"] = 137,["167"] = 140,["168"] = 141,["169"] = 140,["170"] = 144,["171"] = 145,["172"] = 144,["173"] = 148,["174"] = 149,["175"] = 148,["176"] = 152,["177"] = 153,["178"] = 152,["179"] = 156,["180"] = 157,["181"] = 156,["182"] = 160,["183"] = 161,["184"] = 160,["185"] = 164,["186"] = 165,["187"] = 165,["188"] = 165,["189"] = 165,["190"] = 164,["191"] = 171,["192"] = 172,["193"] = 171,["194"] = 175,["195"] = 176,["198"] = 177,["199"] = 178,["202"] = 179,["203"] = 180,["206"] = 184,["207"] = 185,["208"] = 186,["209"] = 188,["210"] = 188,["211"] = 188,["212"] = 188,["213"] = 188,["214"] = 188,["215"] = 188,["216"] = 188,["217"] = 188,["218"] = 188,["219"] = 188,["220"] = 200,["222"] = 201,["223"] = 201,["225"] = 202,["226"] = 202,["227"] = 202,["228"] = 202,["229"] = 202,["230"] = 202,["231"] = 202,["235"] = 211,["236"] = 216,["237"] = 217,["238"] = 218,["239"] = 220,["240"] = 175,["241"] = 137,["242"] = 136,["243"] = 137,["245"] = 137,["246"] = 224,["247"] = 225,["248"] = 224,["249"] = 225,["250"] = 234,["251"] = 235,["252"] = 234,["253"] = 238,["254"] = 239,["255"] = 240,["256"] = 241,["257"] = 242,["258"] = 243,["259"] = 244,["260"] = 245,["261"] = 238,["262"] = 248,["263"] = 249,["264"] = 250,["265"] = 251,["266"] = 248,["267"] = 254,["268"] = 255,["269"] = 255,["270"] = 255,["271"] = 255,["272"] = 254,["273"] = 261,["274"] = 262,["277"] = 263,["278"] = 264,["281"] = 265,["282"] = 266,["285"] = 267,["288"] = 269,["289"] = 270,["292"] = 272,["293"] = 273,["294"] = 274,["295"] = 275,["296"] = 261,["297"] = 278,["298"] = 279,["301"] = 280,["302"] = 281,["305"] = 282,["308"] = 283,["311"] = 285,["312"] = 286,["315"] = 288,["316"] = 289,["319"] = 291,["320"] = 292,["323"] = 293,["324"] = 293,["326"] = 294,["327"] = 295,["330"] = 296,["331"] = 298,["332"] = 299,["333"] = 300,["334"] = 302,["335"] = 302,["336"] = 304,["337"] = 305,["338"] = 306,["340"] = 308,["341"] = 308,["342"] = 308,["343"] = 308,["344"] = 308,["345"] = 308,["346"] = 308,["347"] = 315,["348"] = 320,["349"] = 321,["350"] = 322,["351"] = 302,["352"] = 302,["353"] = 302,["354"] = 278,["355"] = 225,["356"] = 224,["357"] = 225,["359"] = 225});
local ____exports = {}
local ____dota_ts_adapter = require("lib.dota_ts_adapter")
local BaseModifier = ____dota_ts_adapter.BaseModifier
local dotaModifierFunction = ____dota_ts_adapter.dotaModifierFunction
local registerModifier = ____dota_ts_adapter.registerModifier
local GROUP2_SCRIPT = "modifiers/mutations/mutation_group2_rhythm"
____exports.GROUP2_MUTATION_MODIFIERS = {
    "modifier_evo_mut_mystic_pulse",
    "modifier_evo_mut_chitin_crit",
    "modifier_evo_mut_blade_resonance",
    "modifier_evo_mut_blade_resonance_ready",
    "modifier_evo_mut_double_helix"
}
function ____exports.linkGroup2MutationModifiers(self)
    for ____, modName in ipairs(____exports.GROUP2_MUTATION_MODIFIERS) do
        LinkLuaModifier(modName, GROUP2_SCRIPT, 0)
    end
end
local BaseGroup2PermanentModifier = __TS__Class()
BaseGroup2PermanentModifier.name = "BaseGroup2PermanentModifier"
__TS__ClassExtends(BaseGroup2PermanentModifier, BaseModifier)
function BaseGroup2PermanentModifier.prototype.IsHidden(self)
    return false
end
function BaseGroup2PermanentModifier.prototype.IsDebuff(self)
    return false
end
function BaseGroup2PermanentModifier.prototype.IsPurgable(self)
    return false
end
function BaseGroup2PermanentModifier.prototype.RemoveOnDeath(self)
    return false
end
function BaseGroup2PermanentModifier.prototype.GetAttributes(self)
    return 1
end
____exports.modifier_evo_mut_mystic_pulse = __TS__Class()
local modifier_evo_mut_mystic_pulse = ____exports.modifier_evo_mut_mystic_pulse
modifier_evo_mut_mystic_pulse.name = "modifier_evo_mut_mystic_pulse"
__TS__ClassExtends(modifier_evo_mut_mystic_pulse, BaseGroup2PermanentModifier)
function modifier_evo_mut_mystic_pulse.prototype.GetTexture(self)
    return "antimage_mana_break"
end
function modifier_evo_mut_mystic_pulse.prototype.OnCreated(self)
    self.basicReduction = 0.45
    self.ultReduction = 0.25
end
function modifier_evo_mut_mystic_pulse.prototype.OnRefresh(self)
    self.basicReduction = 0.45
    self.ultReduction = 0.25
end
function modifier_evo_mut_mystic_pulse.prototype.DeclareFunctions(self)
    return {dotaModifierFunction(nil, "MODIFIER_EVENT_ON_ATTACK_LANDED")}
end
function modifier_evo_mut_mystic_pulse.prototype.OnAttackLanded(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not parent or parent:IsNull() or event.attacker ~= parent then
        return
    end
    if parent:IsIllusion() or not parent:IsAlive() then
        return
    end
    local target = event.target
    if not target or target:IsNull() or target:IsBuilding() or target:GetTeamNumber() == parent:GetTeamNumber() then
        return
    end
    local basicDelta = self.basicReduction or 0.45
    local ultDelta = self.ultReduction or 0.25
    local count = math.min(
        8,
        parent:GetAbilityCount()
    )
    do
        local i = 0
        while i < count do
            do
                local ab = parent:GetAbilityByIndex(i)
                if not ab or ab:IsNull() or ab:IsHidden() or ab:GetLevel() <= 0 or ab:IsPassive() or ab:IsToggle() then
                    goto __continue19
                end
                local rem = ab:GetCooldownTimeRemaining()
                if rem <= 0 then
                    goto __continue19
                end
                local delta = ab:GetAbilityType() == 1 and ultDelta or basicDelta
                local nextCd = rem - delta
                ab:EndCooldown()
                if nextCd > 0.05 then
                    ab:StartCooldown(nextCd)
                end
            end
            ::__continue19::
            i = i + 1
        end
    end
end
modifier_evo_mut_mystic_pulse = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_mut_mystic_pulse")},
    modifier_evo_mut_mystic_pulse
)
____exports.modifier_evo_mut_mystic_pulse = modifier_evo_mut_mystic_pulse
____exports.modifier_evo_mut_chitin_crit = __TS__Class()
local modifier_evo_mut_chitin_crit = ____exports.modifier_evo_mut_chitin_crit
modifier_evo_mut_chitin_crit.name = "modifier_evo_mut_chitin_crit"
__TS__ClassExtends(modifier_evo_mut_chitin_crit, BaseGroup2PermanentModifier)
function modifier_evo_mut_chitin_crit.prototype.GetTexture(self)
    return "nyx_assassin_spiked_carapace"
end
modifier_evo_mut_chitin_crit = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_mut_chitin_crit")},
    modifier_evo_mut_chitin_crit
)
____exports.modifier_evo_mut_chitin_crit = modifier_evo_mut_chitin_crit
____exports.modifier_evo_mut_blade_resonance = __TS__Class()
local modifier_evo_mut_blade_resonance = ____exports.modifier_evo_mut_blade_resonance
modifier_evo_mut_blade_resonance.name = "modifier_evo_mut_blade_resonance"
__TS__ClassExtends(modifier_evo_mut_blade_resonance, BaseGroup2PermanentModifier)
function modifier_evo_mut_blade_resonance.prototype.GetTexture(self)
    return "void_spirit_astral_step"
end
function modifier_evo_mut_blade_resonance.prototype.OnCreated(self)
    self.buffDuration = 4
end
function modifier_evo_mut_blade_resonance.prototype.OnRefresh(self)
    self.buffDuration = 4
end
function modifier_evo_mut_blade_resonance.prototype.DeclareFunctions(self)
    return {dotaModifierFunction(nil, "MODIFIER_EVENT_ON_ABILITY_EXECUTED")}
end
function modifier_evo_mut_blade_resonance.prototype.OnAbilityExecuted(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not parent or parent:IsNull() or event.unit ~= parent then
        return
    end
    if parent:IsIllusion() or not parent:IsAlive() then
        return
    end
    local ability = event.ability
    if not ability or ability:IsNull() or ability:IsItem() or ability:IsToggle() then
        return
    end
    parent:AddNewModifier(parent, nil, "modifier_evo_mut_blade_resonance_ready", {duration = self.buffDuration or 4})
end
modifier_evo_mut_blade_resonance = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_mut_blade_resonance")},
    modifier_evo_mut_blade_resonance
)
____exports.modifier_evo_mut_blade_resonance = modifier_evo_mut_blade_resonance
____exports.modifier_evo_mut_blade_resonance_ready = __TS__Class()
local modifier_evo_mut_blade_resonance_ready = ____exports.modifier_evo_mut_blade_resonance_ready
modifier_evo_mut_blade_resonance_ready.name = "modifier_evo_mut_blade_resonance_ready"
__TS__ClassExtends(modifier_evo_mut_blade_resonance_ready, BaseModifier)
function modifier_evo_mut_blade_resonance_ready.prototype.IsHidden(self)
    return false
end
function modifier_evo_mut_blade_resonance_ready.prototype.IsDebuff(self)
    return false
end
function modifier_evo_mut_blade_resonance_ready.prototype.IsPurgable(self)
    return true
end
function modifier_evo_mut_blade_resonance_ready.prototype.GetTexture(self)
    return "void_spirit_astral_step"
end
function modifier_evo_mut_blade_resonance_ready.prototype.OnCreated(self)
    self.aoeRadius = 260
end
function modifier_evo_mut_blade_resonance_ready.prototype.OnRefresh(self)
    self.aoeRadius = 260
end
function modifier_evo_mut_blade_resonance_ready.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_ATTACK_RANGE_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_ATTACK_LANDED")
    }
end
function modifier_evo_mut_blade_resonance_ready.prototype.GetModifierAttackRangeBonus(self)
    return 100
end
function modifier_evo_mut_blade_resonance_ready.prototype.OnAttackLanded(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not parent or parent:IsNull() or event.attacker ~= parent then
        return
    end
    local target = event.target
    if not target or target:IsNull() or target:IsBuilding() or target:GetTeamNumber() == parent:GetTeamNumber() then
        return
    end
    local primaryStat = parent:IsHero() and parent:GetPrimaryStatValue() or 60
    local bonusDamage = math.max(40, primaryStat)
    local targetPos = target:GetAbsOrigin()
    local enemies = FindUnitsInRadius(
        parent:GetTeamNumber(),
        targetPos,
        nil,
        self.aoeRadius or 260,
        2,
        bit.bor(1, 18),
        0,
        0,
        false
    )
    for ____, enemy in ipairs(enemies) do
        do
            if not enemy or enemy:IsNull() or not enemy:IsAlive() then
                goto __continue45
            end
            ApplyDamage({
                victim = enemy,
                attacker = parent,
                damage = bonusDamage,
                damage_type = 2,
                damage_flags = 1024
            })
        end
        ::__continue45::
    end
    local pfx = ParticleManager:CreateParticle("particles/items_fx/ethereal_blade_explosion.vpcf", 8, nil)
    ParticleManager:SetParticleControl(pfx, 0, targetPos)
    ParticleManager:ReleaseParticleIndex(pfx)
    EmitSoundOn("DOTA_Item.EtherealBlade.Target", target)
    self:Destroy()
end
modifier_evo_mut_blade_resonance_ready = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_mut_blade_resonance_ready")},
    modifier_evo_mut_blade_resonance_ready
)
____exports.modifier_evo_mut_blade_resonance_ready = modifier_evo_mut_blade_resonance_ready
____exports.modifier_evo_mut_double_helix = __TS__Class()
local modifier_evo_mut_double_helix = ____exports.modifier_evo_mut_double_helix
modifier_evo_mut_double_helix.name = "modifier_evo_mut_double_helix"
__TS__ClassExtends(modifier_evo_mut_double_helix, BaseGroup2PermanentModifier)
function modifier_evo_mut_double_helix.prototype.GetTexture(self)
    return "ogre_magi_multicast"
end
function modifier_evo_mut_double_helix.prototype.OnCreated(self)
    self.cooldownSeconds = 10
    self.echoRatio = 0.6
    self.echoDelay = 0.35
    self.nextReadyTime = 0
    self.activeEchoAbility = ""
    self.echoWindowEnd = 0
    self.echoedTargets = __TS__New(Set)
end
function modifier_evo_mut_double_helix.prototype.OnRefresh(self)
    self.cooldownSeconds = 10
    self.echoRatio = 0.6
    self.echoDelay = 0.35
end
function modifier_evo_mut_double_helix.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_ABILITY_EXECUTED"),
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_TAKEDAMAGE")
    }
end
function modifier_evo_mut_double_helix.prototype.OnAbilityExecuted(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not parent or parent:IsNull() or event.unit ~= parent or parent:IsIllusion() then
        return
    end
    local ability = event.ability
    if not ability or ability:IsNull() or ability:IsItem() or ability:IsToggle() then
        return
    end
    if ability:GetAbilityType() == 1 then
        return
    end
    local now = GameRules:GetDOTATime(false, false)
    if now < (self.nextReadyTime or 0) then
        return
    end
    self.nextReadyTime = now + (self.cooldownSeconds or 10)
    self.activeEchoAbility = ability:GetAbilityName()
    self.echoWindowEnd = now + 0.8
    self.echoedTargets = __TS__New(Set)
end
function modifier_evo_mut_double_helix.prototype.OnTakeDamage(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not parent or parent:IsNull() or event.attacker ~= parent or event.unit == parent then
        return
    end
    if event.damage <= 0 or event.damage_category ~= 0 then
        return
    end
    if bit.band(event.damage_flags, 16) ~= 0 then
        return
    end
    local inflictor = event.inflictor
    if not inflictor or inflictor:IsNull() or inflictor:GetAbilityName() ~= self.activeEchoAbility then
        return
    end
    local now = GameRules:GetDOTATime(false, false)
    if now > (self.echoWindowEnd or 0) then
        return
    end
    local victim = event.unit
    if not victim or victim:IsNull() or not victim:IsAlive() or victim:IsBuilding() then
        return
    end
    if not self.echoedTargets then
        self.echoedTargets = __TS__New(Set)
    end
    local victimIdx = victim:entindex()
    if self.echoedTargets:has(victimIdx) then
        return
    end
    self.echoedTargets:add(victimIdx)
    local echoDamage = event.damage * (self.echoRatio or 0.6)
    local dmgType = event.damage_type
    local delay = self.echoDelay or 0.35
    GameRules:GetGameModeEntity():SetContextThink(
        DoUniqueString("EvoDoubleHelixEcho"),
        function()
            if not parent or parent:IsNull() or not victim or victim:IsNull() or not victim:IsAlive() then
                return nil
            end
            ApplyDamage({
                victim = victim,
                attacker = parent,
                damage = echoDamage,
                damage_type = dmgType,
                damage_flags = bit.bor(16, 1024)
            })
            local pfx = ParticleManager:CreateParticle("particles/items2_fx/satanic_buff.vpcf", 1, victim)
            ParticleManager:ReleaseParticleIndex(pfx)
            EmitSoundOn("Hero_OgreMagi.Fireblast.x1", victim)
            return nil
        end,
        delay
    )
end
modifier_evo_mut_double_helix = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_mut_double_helix")},
    modifier_evo_mut_double_helix
)
____exports.modifier_evo_mut_double_helix = modifier_evo_mut_double_helix
return ____exports
