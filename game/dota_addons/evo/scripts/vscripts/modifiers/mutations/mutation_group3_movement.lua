local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local __TS__ClassExtends = ____lualib.__TS__ClassExtends
local __TS__DecorateLegacy = ____lualib.__TS__DecorateLegacy
local Set = ____lualib.Set
local __TS__New = ____lualib.__TS__New
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["10"] = 1,["11"] = 2,["12"] = 3,["13"] = 4,["14"] = 5,["15"] = 8,["16"] = 10,["17"] = 10,["18"] = 10,["19"] = 10,["20"] = 10,["21"] = 10,["22"] = 10,["23"] = 10,["24"] = 19,["25"] = 20,["26"] = 21,["28"] = 19,["29"] = 25,["30"] = 25,["31"] = 25,["32"] = 26,["33"] = 27,["34"] = 26,["35"] = 30,["36"] = 31,["37"] = 30,["38"] = 34,["39"] = 35,["40"] = 34,["41"] = 38,["42"] = 39,["43"] = 38,["44"] = 42,["45"] = 43,["46"] = 42,["47"] = 47,["48"] = 48,["49"] = 47,["50"] = 48,["51"] = 51,["52"] = 52,["53"] = 51,["54"] = 55,["55"] = 56,["58"] = 57,["59"] = 58,["60"] = 59,["62"] = 61,["63"] = 55,["64"] = 64,["65"] = 65,["68"] = 66,["69"] = 67,["70"] = 68,["72"] = 64,["73"] = 72,["74"] = 73,["77"] = 74,["78"] = 75,["81"] = 77,["82"] = 78,["83"] = 79,["86"] = 82,["87"] = 83,["88"] = 84,["89"] = 84,["90"] = 84,["91"] = 84,["92"] = 84,["93"] = 84,["94"] = 84,["95"] = 84,["96"] = 84,["97"] = 93,["98"] = 94,["99"] = 95,["101"] = 72,["102"] = 48,["103"] = 47,["104"] = 48,["106"] = 48,["107"] = 100,["108"] = 101,["109"] = 100,["110"] = 101,["111"] = 105,["112"] = 106,["113"] = 105,["114"] = 109,["115"] = 110,["116"] = 109,["117"] = 113,["118"] = 114,["119"] = 113,["120"] = 117,["121"] = 118,["122"] = 117,["123"] = 121,["124"] = 122,["125"] = 121,["126"] = 125,["127"] = 126,["128"] = 125,["129"] = 129,["130"] = 130,["131"] = 129,["132"] = 133,["133"] = 134,["134"] = 135,["137"] = 136,["138"] = 137,["141"] = 138,["142"] = 143,["143"] = 143,["144"] = 143,["145"] = 143,["146"] = 143,["147"] = 144,["148"] = 144,["149"] = 144,["150"] = 144,["151"] = 144,["152"] = 133,["153"] = 147,["154"] = 148,["157"] = 149,["158"] = 150,["159"] = 151,["160"] = 152,["162"] = 147,["163"] = 101,["164"] = 100,["165"] = 101,["167"] = 101,["168"] = 157,["169"] = 158,["170"] = 157,["171"] = 158,["172"] = 159,["173"] = 160,["174"] = 159,["175"] = 163,["176"] = 164,["177"] = 163,["178"] = 167,["179"] = 168,["180"] = 167,["181"] = 171,["182"] = 172,["183"] = 171,["184"] = 175,["185"] = 176,["188"] = 177,["189"] = 175,["190"] = 180,["191"] = 181,["194"] = 182,["195"] = 183,["196"] = 184,["199"] = 185,["202"] = 187,["203"] = 188,["204"] = 189,["205"] = 189,["206"] = 189,["207"] = 189,["208"] = 189,["209"] = 189,["210"] = 189,["211"] = 180,["212"] = 198,["213"] = 199,["214"] = 198,["215"] = 202,["216"] = 203,["217"] = 202,["218"] = 158,["219"] = 157,["220"] = 158,["222"] = 158,["223"] = 207,["224"] = 208,["225"] = 207,["226"] = 208,["227"] = 214,["228"] = 215,["229"] = 214,["230"] = 218,["231"] = 219,["232"] = 220,["233"] = 221,["234"] = 222,["237"] = 223,["238"] = 224,["239"] = 225,["241"] = 227,["242"] = 218,["243"] = 230,["244"] = 231,["245"] = 232,["246"] = 230,["247"] = 235,["248"] = 236,["251"] = 237,["252"] = 238,["255"] = 240,["256"] = 241,["257"] = 242,["260"] = 245,["261"] = 246,["262"] = 248,["265"] = 249,["268"] = 251,["269"] = 252,["270"] = 253,["271"] = 254,["272"] = 255,["274"] = 235,["275"] = 259,["276"] = 260,["277"] = 260,["278"] = 260,["279"] = 260,["280"] = 259,["281"] = 266,["282"] = 267,["285"] = 268,["286"] = 269,["289"] = 270,["292"] = 271,["293"] = 272,["296"] = 275,["297"] = 266,["298"] = 278,["299"] = 279,["302"] = 280,["303"] = 281,["306"] = 282,["309"] = 283,["310"] = 284,["313"] = 286,["314"] = 286,["315"] = 286,["316"] = 286,["317"] = 286,["318"] = 286,["319"] = 286,["320"] = 286,["321"] = 286,["322"] = 286,["323"] = 286,["324"] = 297,["325"] = 298,["327"] = 278,["328"] = 302,["329"] = 303,["330"] = 304,["331"] = 306,["332"] = 307,["333"] = 308,["334"] = 309,["335"] = 311,["337"] = 313,["338"] = 313,["339"] = 314,["342"] = 315,["343"] = 317,["344"] = 322,["345"] = 322,["346"] = 322,["347"] = 322,["348"] = 322,["349"] = 322,["350"] = 322,["351"] = 322,["352"] = 322,["353"] = 331,["354"] = 331,["355"] = 331,["356"] = 331,["357"] = 331,["358"] = 331,["359"] = 331,["360"] = 331,["361"] = 331,["362"] = 340,["363"] = 342,["364"] = 342,["365"] = 342,["366"] = 342,["367"] = 342,["368"] = 342,["369"] = 342,["370"] = 350,["371"] = 351,["372"] = 351,["373"] = 351,["374"] = 351,["375"] = 351,["376"] = 351,["377"] = 351,["378"] = 351,["379"] = 351,["380"] = 351,["381"] = 351,["382"] = 362,["383"] = 363,["384"] = 364,["385"] = 365,["389"] = 313,["392"] = 302,["393"] = 208,["394"] = 207,["395"] = 208,["397"] = 208,["398"] = 373,["399"] = 374,["400"] = 373,["401"] = 374,["402"] = 378,["403"] = 379,["404"] = 378,["405"] = 382,["406"] = 383,["407"] = 384,["408"] = 382,["409"] = 387,["410"] = 388,["411"] = 387,["412"] = 391,["413"] = 392,["414"] = 391,["415"] = 395,["416"] = 396,["419"] = 397,["420"] = 398,["423"] = 399,["426"] = 400,["427"] = 401,["430"] = 402,["433"] = 404,["434"] = 405,["437"] = 406,["438"] = 408,["439"] = 409,["440"] = 413,["441"] = 414,["442"] = 414,["443"] = 414,["444"] = 414,["445"] = 414,["446"] = 414,["447"] = 414,["448"] = 414,["449"] = 414,["450"] = 414,["451"] = 414,["452"] = 425,["454"] = 426,["455"] = 426,["457"] = 427,["458"] = 427,["459"] = 427,["460"] = 427,["461"] = 427,["462"] = 427,["463"] = 427,["467"] = 436,["468"] = 441,["469"] = 442,["470"] = 443,["471"] = 395,["472"] = 374,["473"] = 373,["474"] = 374,["476"] = 374,["477"] = 447,["478"] = 448,["479"] = 447,["480"] = 448,["481"] = 449,["482"] = 450,["483"] = 449,["484"] = 453,["485"] = 454,["486"] = 453,["487"] = 457,["488"] = 458,["489"] = 457,["490"] = 461,["491"] = 462,["492"] = 461,["493"] = 465,["494"] = 466,["495"] = 465,["496"] = 471,["497"] = 472,["498"] = 472,["499"] = 472,["500"] = 472,["501"] = 471,["502"] = 478,["503"] = 479,["504"] = 478,["505"] = 482,["506"] = 483,["507"] = 482,["508"] = 448,["509"] = 447,["510"] = 448,["512"] = 448});
local ____exports = {}
local ____dota_ts_adapter = require("lib.dota_ts_adapter")
local BaseModifier = ____dota_ts_adapter.BaseModifier
local dotaModifierFunction = ____dota_ts_adapter.dotaModifierFunction
local dotaModifierState = ____dota_ts_adapter.dotaModifierState
local registerModifier = ____dota_ts_adapter.registerModifier
local GROUP3_SCRIPT = "modifiers/mutations/mutation_group3_movement"
____exports.GROUP3_MUTATION_MODIFIERS = {
    "modifier_evo_mut_acid_trail",
    "modifier_evo_mut_acid_trail_thinker",
    "modifier_evo_mut_acid_trail_debuff",
    "modifier_evo_mut_kinetic_discharge",
    "modifier_evo_mut_phase_shift",
    "modifier_evo_mut_phase_shift_active"
}
function ____exports.linkGroup3MutationModifiers(self)
    for ____, modName in ipairs(____exports.GROUP3_MUTATION_MODIFIERS) do
        LinkLuaModifier(modName, GROUP3_SCRIPT, 0)
    end
end
local BaseGroup3PermanentModifier = __TS__Class()
BaseGroup3PermanentModifier.name = "BaseGroup3PermanentModifier"
__TS__ClassExtends(BaseGroup3PermanentModifier, BaseModifier)
function BaseGroup3PermanentModifier.prototype.IsHidden(self)
    return false
end
function BaseGroup3PermanentModifier.prototype.IsDebuff(self)
    return false
end
function BaseGroup3PermanentModifier.prototype.IsPurgable(self)
    return false
end
function BaseGroup3PermanentModifier.prototype.RemoveOnDeath(self)
    return false
end
function BaseGroup3PermanentModifier.prototype.GetAttributes(self)
    return 1
end
____exports.modifier_evo_mut_acid_trail = __TS__Class()
local modifier_evo_mut_acid_trail = ____exports.modifier_evo_mut_acid_trail
modifier_evo_mut_acid_trail.name = "modifier_evo_mut_acid_trail"
__TS__ClassExtends(modifier_evo_mut_acid_trail, BaseGroup3PermanentModifier)
function modifier_evo_mut_acid_trail.prototype.GetTexture(self)
    return "alchemist_acid_spray"
end
function modifier_evo_mut_acid_trail.prototype.OnCreated(self)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if parent and not parent:IsNull() then
        self.lastPos = parent:GetAbsOrigin()
    end
    self:StartIntervalThink(0.35)
end
function modifier_evo_mut_acid_trail.prototype.OnRefresh(self)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if parent and not parent:IsNull() then
        self.lastPos = parent:GetAbsOrigin()
    end
end
function modifier_evo_mut_acid_trail.prototype.OnIntervalThink(self)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not parent or parent:IsNull() or not parent:IsAlive() or parent:IsIllusion() then
        return
    end
    local nowPos = parent:GetAbsOrigin()
    if not self.lastPos then
        self.lastPos = nowPos
        return
    end
    local dist = (nowPos - self.lastPos):Length2D()
    if dist >= 135 and dist <= 1100 then
        CreateModifierThinker(
            parent,
            nil,
            "modifier_evo_mut_acid_trail_thinker",
            {duration = 3},
            self.lastPos,
            parent:GetTeamNumber(),
            false
        )
        self.lastPos = nowPos
    elseif dist > 1100 then
        self.lastPos = nowPos
    end
end
modifier_evo_mut_acid_trail = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_mut_acid_trail")},
    modifier_evo_mut_acid_trail
)
____exports.modifier_evo_mut_acid_trail = modifier_evo_mut_acid_trail
____exports.modifier_evo_mut_acid_trail_thinker = __TS__Class()
local modifier_evo_mut_acid_trail_thinker = ____exports.modifier_evo_mut_acid_trail_thinker
modifier_evo_mut_acid_trail_thinker.name = "modifier_evo_mut_acid_trail_thinker"
__TS__ClassExtends(modifier_evo_mut_acid_trail_thinker, BaseModifier)
function modifier_evo_mut_acid_trail_thinker.prototype.IsHidden(self)
    return true
end
function modifier_evo_mut_acid_trail_thinker.prototype.IsAura(self)
    return true
end
function modifier_evo_mut_acid_trail_thinker.prototype.GetAuraRadius(self)
    return self.radius or 185
end
function modifier_evo_mut_acid_trail_thinker.prototype.GetAuraSearchTeam(self)
    return 2
end
function modifier_evo_mut_acid_trail_thinker.prototype.GetAuraSearchType(self)
    return bit.bor(1, 18)
end
function modifier_evo_mut_acid_trail_thinker.prototype.GetAuraSearchFlags(self)
    return 0
end
function modifier_evo_mut_acid_trail_thinker.prototype.GetModifierAura(self)
    return "modifier_evo_mut_acid_trail_debuff"
end
function modifier_evo_mut_acid_trail_thinker.prototype.OnCreated(self)
    self.radius = 185
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not parent or parent:IsNull() then
        return
    end
    self.pfx = ParticleManager:CreateParticle("particles/units/heroes/hero_alchemist/alchemist_acid_spray.vpcf", 8, nil)
    ParticleManager:SetParticleControl(
        self.pfx,
        0,
        parent:GetAbsOrigin()
    )
    ParticleManager:SetParticleControl(
        self.pfx,
        1,
        Vector(self.radius, 1, 1)
    )
end
function modifier_evo_mut_acid_trail_thinker.prototype.OnDestroy(self)
    if not IsServer() then
        return
    end
    if self.pfx ~= nil then
        ParticleManager:DestroyParticle(self.pfx, false)
        ParticleManager:ReleaseParticleIndex(self.pfx)
        self.pfx = nil
    end
end
modifier_evo_mut_acid_trail_thinker = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_mut_acid_trail_thinker")},
    modifier_evo_mut_acid_trail_thinker
)
____exports.modifier_evo_mut_acid_trail_thinker = modifier_evo_mut_acid_trail_thinker
____exports.modifier_evo_mut_acid_trail_debuff = __TS__Class()
local modifier_evo_mut_acid_trail_debuff = ____exports.modifier_evo_mut_acid_trail_debuff
modifier_evo_mut_acid_trail_debuff.name = "modifier_evo_mut_acid_trail_debuff"
__TS__ClassExtends(modifier_evo_mut_acid_trail_debuff, BaseModifier)
function modifier_evo_mut_acid_trail_debuff.prototype.IsHidden(self)
    return false
end
function modifier_evo_mut_acid_trail_debuff.prototype.IsDebuff(self)
    return true
end
function modifier_evo_mut_acid_trail_debuff.prototype.IsPurgable(self)
    return false
end
function modifier_evo_mut_acid_trail_debuff.prototype.GetTexture(self)
    return "alchemist_acid_spray"
end
function modifier_evo_mut_acid_trail_debuff.prototype.OnCreated(self)
    if not IsServer() then
        return
    end
    self:StartIntervalThink(0.5)
end
function modifier_evo_mut_acid_trail_debuff.prototype.OnIntervalThink(self)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local caster = self:GetCaster()
    if not parent or parent:IsNull() or not parent:IsAlive() then
        return
    end
    if not caster or caster:IsNull() then
        return
    end
    local level = caster:GetLevel()
    local dps = 25 + level * 4
    ApplyDamage({
        victim = parent,
        attacker = caster,
        damage = dps * 0.5,
        damage_type = 2,
        damage_flags = 1024
    })
end
function modifier_evo_mut_acid_trail_debuff.prototype.DeclareFunctions(self)
    return {dotaModifierFunction(nil, "MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE")}
end
function modifier_evo_mut_acid_trail_debuff.prototype.GetModifierMoveSpeedBonus_Percentage(self)
    return -20
end
modifier_evo_mut_acid_trail_debuff = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_mut_acid_trail_debuff")},
    modifier_evo_mut_acid_trail_debuff
)
____exports.modifier_evo_mut_acid_trail_debuff = modifier_evo_mut_acid_trail_debuff
____exports.modifier_evo_mut_kinetic_discharge = __TS__Class()
local modifier_evo_mut_kinetic_discharge = ____exports.modifier_evo_mut_kinetic_discharge
modifier_evo_mut_kinetic_discharge.name = "modifier_evo_mut_kinetic_discharge"
__TS__ClassExtends(modifier_evo_mut_kinetic_discharge, BaseGroup3PermanentModifier)
function modifier_evo_mut_kinetic_discharge.prototype.GetTexture(self)
    return "zuus_arc_lightning"
end
function modifier_evo_mut_kinetic_discharge.prototype.OnCreated(self)
    self.accumDist = 0
    self.stepDist = 350
    self.maxStacks = 3
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if parent and not parent:IsNull() then
        self.lastPos = parent:GetAbsOrigin()
    end
    self:StartIntervalThink(0.2)
end
function modifier_evo_mut_kinetic_discharge.prototype.OnRefresh(self)
    self.stepDist = 350
    self.maxStacks = 3
end
function modifier_evo_mut_kinetic_discharge.prototype.OnIntervalThink(self)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not parent or parent:IsNull() or not parent:IsAlive() or parent:IsIllusion() then
        return
    end
    local pos = parent:GetAbsOrigin()
    if not self.lastPos then
        self.lastPos = pos
        return
    end
    local dist = (pos - self.lastPos):Length2D()
    self.lastPos = pos
    if dist <= 0 or dist > 900 then
        return
    end
    if self:GetStackCount() >= (self.maxStacks or 3) then
        return
    end
    self.accumDist = (self.accumDist or 0) + dist
    local threshold = self.stepDist or 350
    while self.accumDist >= threshold and self:GetStackCount() < (self.maxStacks or 3) do
        self.accumDist = self.accumDist - threshold
        self:IncrementStackCount()
    end
end
function modifier_evo_mut_kinetic_discharge.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_ATTACK_LANDED"),
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_ABILITY_EXECUTED")
    }
end
function modifier_evo_mut_kinetic_discharge.prototype.OnAttackLanded(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not parent or parent:IsNull() or event.attacker ~= parent or parent:IsIllusion() then
        return
    end
    if self:GetStackCount() < (self.maxStacks or 3) then
        return
    end
    local target = event.target
    if not target or target:IsNull() or target:IsBuilding() or target:GetTeamNumber() == parent:GetTeamNumber() then
        return
    end
    self:fireChainLightning(parent, target)
end
function modifier_evo_mut_kinetic_discharge.prototype.OnAbilityExecuted(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not parent or parent:IsNull() or event.unit ~= parent or parent:IsIllusion() then
        return
    end
    if self:GetStackCount() < (self.maxStacks or 3) then
        return
    end
    local ability = event.ability
    if not ability or ability:IsNull() or ability:IsItem() or ability:IsToggle() then
        return
    end
    local enemies = FindUnitsInRadius(
        parent:GetTeamNumber(),
        parent:GetAbsOrigin(),
        nil,
        600,
        2,
        bit.bor(1, 18),
        0,
        1,
        false
    )
    if #enemies > 0 then
        self:fireChainLightning(parent, enemies[1])
    end
end
function modifier_evo_mut_kinetic_discharge.prototype.fireChainLightning(self, caster, firstTarget)
    self:SetStackCount(0)
    self.accumDist = 0
    local dmg = 70 + caster:GetLevel() * 8
    local hitSet = __TS__New(Set)
    local prevUnit = caster
    local current = firstTarget
    EmitSoundOn("Item.Maelstrom.Chain_Lightning", firstTarget)
    do
        local bounce = 0
        while bounce < 3 and current ~= nil do
            if current:IsNull() or not current:IsAlive() then
                break
            end
            hitSet:add(current:entindex())
            local pfx = ParticleManager:CreateParticle("particles/items_fx/chain_lightning.vpcf", 5, prevUnit)
            ParticleManager:SetParticleControlEnt(
                pfx,
                0,
                prevUnit,
                5,
                "attach_hitloc",
                prevUnit:GetAbsOrigin(),
                true
            )
            ParticleManager:SetParticleControlEnt(
                pfx,
                1,
                current,
                5,
                "attach_hitloc",
                current:GetAbsOrigin(),
                true
            )
            ParticleManager:ReleaseParticleIndex(pfx)
            ApplyDamage({
                victim = current,
                attacker = caster,
                damage = dmg,
                damage_type = 2,
                damage_flags = 1024
            })
            prevUnit = current
            local nextCandidates = FindUnitsInRadius(
                caster:GetTeamNumber(),
                current:GetAbsOrigin(),
                nil,
                520,
                2,
                bit.bor(1, 18),
                0,
                1,
                false
            )
            current = nil
            for ____, cand in ipairs(nextCandidates) do
                if cand and not cand:IsNull() and cand:IsAlive() and not hitSet:has(cand:entindex()) then
                    current = cand
                    break
                end
            end
            bounce = bounce + 1
        end
    end
end
modifier_evo_mut_kinetic_discharge = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_mut_kinetic_discharge")},
    modifier_evo_mut_kinetic_discharge
)
____exports.modifier_evo_mut_kinetic_discharge = modifier_evo_mut_kinetic_discharge
____exports.modifier_evo_mut_phase_shift = __TS__Class()
local modifier_evo_mut_phase_shift = ____exports.modifier_evo_mut_phase_shift
modifier_evo_mut_phase_shift.name = "modifier_evo_mut_phase_shift"
__TS__ClassExtends(modifier_evo_mut_phase_shift, BaseGroup3PermanentModifier)
function modifier_evo_mut_phase_shift.prototype.GetTexture(self)
    return "puck_phase_shift"
end
function modifier_evo_mut_phase_shift.prototype.OnCreated(self)
    self.cooldownSeconds = 8
    self.nextReadyTime = 0
end
function modifier_evo_mut_phase_shift.prototype.OnRefresh(self)
    self.cooldownSeconds = 8
end
function modifier_evo_mut_phase_shift.prototype.DeclareFunctions(self)
    return {dotaModifierFunction(nil, "MODIFIER_EVENT_ON_TAKEDAMAGE")}
end
function modifier_evo_mut_phase_shift.prototype.OnTakeDamage(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not parent or parent:IsNull() or not parent:IsAlive() or parent:IsIllusion() then
        return
    end
    if event.unit ~= parent or event.attacker == parent or event.damage <= 0 then
        return
    end
    local attacker = event.attacker
    if not attacker or attacker:IsNull() or not attacker:IsRealHero() then
        return
    end
    if attacker:GetTeamNumber() == parent:GetTeamNumber() then
        return
    end
    local now = GameRules:GetDOTATime(false, false)
    if now < (self.nextReadyTime or 0) then
        return
    end
    self.nextReadyTime = now + (self.cooldownSeconds or 8)
    local origin = parent:GetAbsOrigin()
    parent:AddNewModifier(parent, nil, "modifier_evo_mut_phase_shift_active", {duration = 1.2})
    local burstDmg = 75 + parent:GetLevel() * 6
    local enemies = FindUnitsInRadius(
        parent:GetTeamNumber(),
        origin,
        nil,
        300,
        2,
        bit.bor(1, 18),
        0,
        0,
        false
    )
    for ____, enemy in ipairs(enemies) do
        do
            if not enemy or enemy:IsNull() or not enemy:IsAlive() then
                goto __continue89
            end
            ApplyDamage({
                victim = enemy,
                attacker = parent,
                damage = burstDmg,
                damage_type = 2,
                damage_flags = 1024
            })
        end
        ::__continue89::
    end
    local pfx = ParticleManager:CreateParticle("particles/items_fx/blink_dagger_start.vpcf", 8, nil)
    ParticleManager:SetParticleControl(pfx, 0, origin)
    ParticleManager:ReleaseParticleIndex(pfx)
    EmitSoundOn("DOTA_Item.PhaseBoots.Activate", parent)
end
modifier_evo_mut_phase_shift = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_mut_phase_shift")},
    modifier_evo_mut_phase_shift
)
____exports.modifier_evo_mut_phase_shift = modifier_evo_mut_phase_shift
____exports.modifier_evo_mut_phase_shift_active = __TS__Class()
local modifier_evo_mut_phase_shift_active = ____exports.modifier_evo_mut_phase_shift_active
modifier_evo_mut_phase_shift_active.name = "modifier_evo_mut_phase_shift_active"
__TS__ClassExtends(modifier_evo_mut_phase_shift_active, BaseModifier)
function modifier_evo_mut_phase_shift_active.prototype.IsHidden(self)
    return false
end
function modifier_evo_mut_phase_shift_active.prototype.IsDebuff(self)
    return false
end
function modifier_evo_mut_phase_shift_active.prototype.IsPurgable(self)
    return true
end
function modifier_evo_mut_phase_shift_active.prototype.GetTexture(self)
    return "puck_phase_shift"
end
function modifier_evo_mut_phase_shift_active.prototype.CheckState(self)
    return {[dotaModifierState(nil, "MODIFIER_STATE_NO_UNIT_COLLISION")] = true}
end
function modifier_evo_mut_phase_shift_active.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_INCOMING_PHYSICAL_DAMAGE_PERCENTAGE")
    }
end
function modifier_evo_mut_phase_shift_active.prototype.GetModifierMoveSpeedBonus_Percentage(self)
    return 40
end
function modifier_evo_mut_phase_shift_active.prototype.GetModifierIncomingPhysicalDamage_Percentage(self)
    return -40
end
modifier_evo_mut_phase_shift_active = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_mut_phase_shift_active")},
    modifier_evo_mut_phase_shift_active
)
____exports.modifier_evo_mut_phase_shift_active = modifier_evo_mut_phase_shift_active
return ____exports
