local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local __TS__ClassExtends = ____lualib.__TS__ClassExtends
local __TS__DecorateLegacy = ____lualib.__TS__DecorateLegacy
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["8"] = 1,["9"] = 1,["10"] = 1,["11"] = 1,["12"] = 3,["13"] = 5,["14"] = 12,["15"] = 13,["16"] = 14,["18"] = 12,["19"] = 18,["20"] = 18,["21"] = 18,["22"] = 19,["23"] = 20,["24"] = 19,["25"] = 23,["26"] = 24,["27"] = 23,["28"] = 27,["29"] = 28,["30"] = 27,["31"] = 31,["32"] = 32,["33"] = 31,["34"] = 35,["35"] = 36,["36"] = 35,["37"] = 40,["38"] = 41,["39"] = 40,["40"] = 41,["41"] = 45,["42"] = 46,["43"] = 45,["44"] = 49,["45"] = 50,["46"] = 51,["47"] = 52,["50"] = 53,["51"] = 54,["52"] = 55,["54"] = 49,["55"] = 59,["56"] = 60,["57"] = 61,["58"] = 59,["59"] = 64,["60"] = 65,["61"] = 65,["62"] = 65,["63"] = 65,["64"] = 65,["65"] = 65,["66"] = 65,["67"] = 64,["68"] = 74,["69"] = 75,["70"] = 74,["71"] = 78,["72"] = 79,["73"] = 78,["74"] = 82,["75"] = 83,["76"] = 82,["77"] = 86,["78"] = 87,["81"] = 88,["82"] = 89,["85"] = 90,["86"] = 91,["89"] = 93,["90"] = 93,["91"] = 93,["92"] = 93,["93"] = 94,["94"] = 95,["95"] = 96,["96"] = 97,["99"] = 99,["100"] = 100,["103"] = 101,["104"] = 102,["107"] = 104,["108"] = 86,["109"] = 107,["110"] = 108,["113"] = 109,["114"] = 110,["117"] = 111,["120"] = 112,["123"] = 113,["126"] = 114,["129"] = 116,["130"] = 117,["133"] = 119,["134"] = 120,["135"] = 121,["138"] = 123,["139"] = 124,["140"] = 129,["141"] = 107,["142"] = 41,["143"] = 40,["144"] = 41,["146"] = 41,["147"] = 133,["148"] = 134,["149"] = 133,["150"] = 134,["151"] = 139,["152"] = 140,["153"] = 139,["154"] = 143,["155"] = 144,["156"] = 145,["157"] = 146,["158"] = 143,["159"] = 149,["160"] = 150,["161"] = 151,["162"] = 152,["163"] = 149,["164"] = 155,["165"] = 156,["166"] = 156,["167"] = 156,["168"] = 156,["169"] = 156,["170"] = 155,["171"] = 163,["172"] = 164,["173"] = 163,["174"] = 167,["175"] = 168,["176"] = 167,["177"] = 171,["178"] = 172,["179"] = 171,["180"] = 134,["181"] = 133,["182"] = 134,["184"] = 134,["185"] = 176,["186"] = 177,["187"] = 176,["188"] = 177,["189"] = 182,["190"] = 183,["191"] = 182,["192"] = 186,["193"] = 187,["194"] = 188,["195"] = 189,["196"] = 186,["197"] = 192,["198"] = 193,["199"] = 194,["200"] = 195,["201"] = 192,["202"] = 198,["203"] = 199,["204"] = 199,["205"] = 199,["206"] = 199,["207"] = 199,["208"] = 198,["209"] = 206,["210"] = 207,["211"] = 206,["212"] = 210,["213"] = 211,["214"] = 210,["215"] = 214,["216"] = 215,["217"] = 214,["218"] = 177,["219"] = 176,["220"] = 177,["222"] = 177,["223"] = 219,["224"] = 220,["225"] = 219,["226"] = 220,["227"] = 224,["228"] = 225,["229"] = 224,["230"] = 228,["231"] = 229,["232"] = 228,["233"] = 232,["234"] = 233,["235"] = 232,["236"] = 236,["237"] = 237,["238"] = 238,["239"] = 239,["240"] = 240,["243"] = 243,["244"] = 244,["245"] = 245,["246"] = 246,["247"] = 247,["249"] = 249,["251"] = 236,["252"] = 253,["253"] = 254,["254"] = 254,["255"] = 254,["256"] = 254,["257"] = 254,["258"] = 254,["259"] = 254,["260"] = 254,["261"] = 253,["262"] = 264,["263"] = 265,["264"] = 264,["265"] = 268,["266"] = 269,["267"] = 268,["268"] = 272,["269"] = 273,["270"] = 272,["271"] = 276,["272"] = 277,["273"] = 276,["274"] = 280,["275"] = 281,["278"] = 282,["279"] = 283,["282"] = 284,["285"] = 285,["288"] = 286,["291"] = 288,["292"] = 289,["295"] = 291,["296"] = 292,["299"] = 293,["300"] = 294,["301"] = 299,["302"] = 280,["303"] = 302,["304"] = 303,["307"] = 304,["308"] = 305,["311"] = 306,["314"] = 308,["315"] = 309,["318"] = 312,["321"] = 314,["322"] = 314,["323"] = 314,["324"] = 314,["325"] = 314,["326"] = 314,["327"] = 314,["328"] = 314,["329"] = 314,["330"] = 314,["331"] = 302,["332"] = 220,["333"] = 219,["334"] = 220,["336"] = 220});
local ____exports = {}
local ____dota_ts_adapter = require("lib.dota_ts_adapter")
local BaseModifier = ____dota_ts_adapter.BaseModifier
local dotaModifierFunction = ____dota_ts_adapter.dotaModifierFunction
local registerModifier = ____dota_ts_adapter.registerModifier
local GROUP1_SCRIPT = "modifiers/mutations/mutation_group1_body"
____exports.GROUP1_MUTATION_MODIFIERS = {"modifier_evo_mut_blood_metabolism", "modifier_evo_mut_glass_predator", "modifier_evo_mut_colossus", "modifier_evo_mut_feral_grip"}
function ____exports.linkGroup1MutationModifiers(self)
    for ____, modName in ipairs(____exports.GROUP1_MUTATION_MODIFIERS) do
        LinkLuaModifier(modName, GROUP1_SCRIPT, 0)
    end
end
local BasePermanentMutationModifier = __TS__Class()
BasePermanentMutationModifier.name = "BasePermanentMutationModifier"
__TS__ClassExtends(BasePermanentMutationModifier, BaseModifier)
function BasePermanentMutationModifier.prototype.IsHidden(self)
    return false
end
function BasePermanentMutationModifier.prototype.IsDebuff(self)
    return false
end
function BasePermanentMutationModifier.prototype.IsPurgable(self)
    return false
end
function BasePermanentMutationModifier.prototype.RemoveOnDeath(self)
    return false
end
function BasePermanentMutationModifier.prototype.GetAttributes(self)
    return 1
end
____exports.modifier_evo_mut_blood_metabolism = __TS__Class()
local modifier_evo_mut_blood_metabolism = ____exports.modifier_evo_mut_blood_metabolism
modifier_evo_mut_blood_metabolism.name = "modifier_evo_mut_blood_metabolism"
__TS__ClassExtends(modifier_evo_mut_blood_metabolism, BasePermanentMutationModifier)
function modifier_evo_mut_blood_metabolism.prototype.GetTexture(self)
    return "bloodseeker_bloodrage"
end
function modifier_evo_mut_blood_metabolism.prototype.OnCreated(self)
    self.spellLifestealPct = 25
    self.cdrPct = 20
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if parent and not parent:IsNull() then
        parent:SetMana(0)
    end
end
function modifier_evo_mut_blood_metabolism.prototype.OnRefresh(self)
    self.spellLifestealPct = 25
    self.cdrPct = 20
end
function modifier_evo_mut_blood_metabolism.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MANA_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MANACOST_PERCENTAGE_STACKING"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_COOLDOWN_PERCENTAGE"),
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_ABILITY_EXECUTED"),
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_TAKEDAMAGE")
    }
end
function modifier_evo_mut_blood_metabolism.prototype.GetModifierManaBonus(self)
    return -99999
end
function modifier_evo_mut_blood_metabolism.prototype.GetModifierPercentageManacostStacking(self)
    return 100
end
function modifier_evo_mut_blood_metabolism.prototype.GetModifierPercentageCooldown(self)
    return self.cdrPct or 20
end
function modifier_evo_mut_blood_metabolism.prototype.OnAbilityExecuted(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not parent or parent:IsNull() or event.unit ~= parent then
        return
    end
    local ability = event.ability
    if not ability or ability:IsNull() or ability:IsToggle() then
        return
    end
    local level = math.max(
        0,
        ability:GetLevel() - 1
    )
    local baseManaCost = ability:GetLevelSpecialValueFor("mana_cost", level)
    local fallbackCost = ability:GetManaCost(level)
    local hpCost = math.max(baseManaCost, fallbackCost)
    if hpCost <= 0 then
        return
    end
    local currentHp = parent:GetHealth()
    if currentHp <= 1 then
        return
    end
    local clampedCost = math.min(hpCost, currentHp - 1)
    if clampedCost <= 0 then
        return
    end
    parent:ModifyHealth(currentHp - clampedCost, ability, false, 0)
end
function modifier_evo_mut_blood_metabolism.prototype.OnTakeDamage(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not parent or parent:IsNull() or not parent:IsAlive() then
        return
    end
    if event.attacker ~= parent or event.unit == parent then
        return
    end
    if event.damage <= 0 or event.damage_category ~= 0 then
        return
    end
    if bit.band(event.damage_flags, 16) ~= 0 then
        return
    end
    if bit.band(event.damage_flags, 4096) ~= 0 then
        return
    end
    local victim = event.unit
    if not victim or victim:IsNull() or victim:IsBuilding() or victim:IsOther() then
        return
    end
    local mult = victim:IsHero() and 1 or 0.35
    local heal = event.damage * ((self.spellLifestealPct or 25) / 100) * mult
    if heal <= 0 then
        return
    end
    parent:Heal(heal, event.inflictor)
    local pfx = ParticleManager:CreateParticle("particles/items3_fx/octarine_core_lifesteal.vpcf", 1, parent)
    ParticleManager:ReleaseParticleIndex(pfx)
end
modifier_evo_mut_blood_metabolism = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_mut_blood_metabolism")},
    modifier_evo_mut_blood_metabolism
)
____exports.modifier_evo_mut_blood_metabolism = modifier_evo_mut_blood_metabolism
____exports.modifier_evo_mut_glass_predator = __TS__Class()
local modifier_evo_mut_glass_predator = ____exports.modifier_evo_mut_glass_predator
modifier_evo_mut_glass_predator.name = "modifier_evo_mut_glass_predator"
__TS__ClassExtends(modifier_evo_mut_glass_predator, BasePermanentMutationModifier)
function modifier_evo_mut_glass_predator.prototype.GetTexture(self)
    return "phantom_assassin_coup_de_grace"
end
function modifier_evo_mut_glass_predator.prototype.OnCreated(self)
    self.hpPenaltyPct = -40
    self.dmgAmpPct = 45
    self.cdrPct = 15
end
function modifier_evo_mut_glass_predator.prototype.OnRefresh(self)
    self.hpPenaltyPct = -40
    self.dmgAmpPct = 45
    self.cdrPct = 15
end
function modifier_evo_mut_glass_predator.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_EXTRA_HEALTH_PERCENTAGE"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_TOTALDAMAGEOUTGOING_PERCENTAGE"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_COOLDOWN_PERCENTAGE")
    }
end
function modifier_evo_mut_glass_predator.prototype.GetModifierExtraHealthPercentage(self)
    return self.hpPenaltyPct or -40
end
function modifier_evo_mut_glass_predator.prototype.GetModifierTotalDamageOutgoing_Percentage(self)
    return self.dmgAmpPct or 45
end
function modifier_evo_mut_glass_predator.prototype.GetModifierPercentageCooldown(self)
    return self.cdrPct or 15
end
modifier_evo_mut_glass_predator = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_mut_glass_predator")},
    modifier_evo_mut_glass_predator
)
____exports.modifier_evo_mut_glass_predator = modifier_evo_mut_glass_predator
____exports.modifier_evo_mut_colossus = __TS__Class()
local modifier_evo_mut_colossus = ____exports.modifier_evo_mut_colossus
modifier_evo_mut_colossus.name = "modifier_evo_mut_colossus"
__TS__ClassExtends(modifier_evo_mut_colossus, BasePermanentMutationModifier)
function modifier_evo_mut_colossus.prototype.GetTexture(self)
    return "tiny_grow"
end
function modifier_evo_mut_colossus.prototype.OnCreated(self)
    self.scaleBonus = 35
    self.hpBonusPct = 35
    self.msPenaltyPct = -10
end
function modifier_evo_mut_colossus.prototype.OnRefresh(self)
    self.scaleBonus = 35
    self.hpBonusPct = 35
    self.msPenaltyPct = -10
end
function modifier_evo_mut_colossus.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MODEL_SCALE"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_EXTRA_HEALTH_PERCENTAGE"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE")
    }
end
function modifier_evo_mut_colossus.prototype.GetModifierModelScale(self)
    return self.scaleBonus or 35
end
function modifier_evo_mut_colossus.prototype.GetModifierExtraHealthPercentage(self)
    return self.hpBonusPct or 35
end
function modifier_evo_mut_colossus.prototype.GetModifierMoveSpeedBonus_Percentage(self)
    return self.msPenaltyPct or -10
end
modifier_evo_mut_colossus = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_mut_colossus")},
    modifier_evo_mut_colossus
)
____exports.modifier_evo_mut_colossus = modifier_evo_mut_colossus
____exports.modifier_evo_mut_feral_grip = __TS__Class()
local modifier_evo_mut_feral_grip = ____exports.modifier_evo_mut_feral_grip
modifier_evo_mut_feral_grip.name = "modifier_evo_mut_feral_grip"
__TS__ClassExtends(modifier_evo_mut_feral_grip, BasePermanentMutationModifier)
function modifier_evo_mut_feral_grip.prototype.GetTexture(self)
    return "ursa_fury_swipes"
end
function modifier_evo_mut_feral_grip.prototype.OnCreated(self)
    self:computeMode()
end
function modifier_evo_mut_feral_grip.prototype.OnRefresh(self)
    self:computeMode()
end
function modifier_evo_mut_feral_grip.prototype.computeMode(self)
    local parent = self:GetParent()
    if not parent or parent:IsNull() then
        self.isRangedMode = false
        self.rangeDelta = 140
        return
    end
    local ranged = parent:IsRangedAttacker()
    self.isRangedMode = ranged
    if ranged then
        local baseRange = parent:GetBaseAttackRange()
        self.rangeDelta = math.min(0, 175 - baseRange)
    else
        self.rangeDelta = 140
    end
end
function modifier_evo_mut_feral_grip.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_ATTACK_RANGE_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_BASEDAMAGEOUTGOING_PERCENTAGE"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_EXTRA_HEALTH_PERCENTAGE"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MOVESPEED_BONUS_CONSTANT"),
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_TAKEDAMAGE"),
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_ATTACK_LANDED")
    }
end
function modifier_evo_mut_feral_grip.prototype.GetModifierAttackRangeBonus(self)
    return self.rangeDelta or 0
end
function modifier_evo_mut_feral_grip.prototype.GetModifierBaseDamageOutgoing_Percentage(self)
    return self.isRangedMode and 40 or 0
end
function modifier_evo_mut_feral_grip.prototype.GetModifierExtraHealthPercentage(self)
    return self.isRangedMode and 35 or 0
end
function modifier_evo_mut_feral_grip.prototype.GetModifierMoveSpeedBonus_Constant(self)
    return self.isRangedMode and 30 or 0
end
function modifier_evo_mut_feral_grip.prototype.OnTakeDamage(self, event)
    if not IsServer() or not self.isRangedMode then
        return
    end
    local parent = self:GetParent()
    if not parent or parent:IsNull() or not parent:IsAlive() then
        return
    end
    if event.attacker ~= parent or event.unit == parent then
        return
    end
    if event.damage <= 0 or event.damage_category ~= 1 then
        return
    end
    if bit.band(event.damage_flags, 16) ~= 0 then
        return
    end
    local victim = event.unit
    if not victim or victim:IsNull() or victim:IsBuilding() or victim:IsOther() then
        return
    end
    local heal = event.damage * 0.2
    if heal <= 0 then
        return
    end
    parent:Heal(heal, nil)
    local pfx = ParticleManager:CreateParticle("particles/generic_gameplay/generic_lifesteal.vpcf", 1, parent)
    ParticleManager:ReleaseParticleIndex(pfx)
end
function modifier_evo_mut_feral_grip.prototype.OnAttackLanded(self, event)
    if not IsServer() or self.isRangedMode then
        return
    end
    local parent = self:GetParent()
    if not parent or parent:IsNull() or event.attacker ~= parent then
        return
    end
    if parent:IsIllusion() or parent:PassivesDisabled() then
        return
    end
    local target = event.target
    if not target or target:IsNull() or target:IsBuilding() or target:GetTeamNumber() == parent:GetTeamNumber() then
        return
    end
    if event.damage <= 0 then
        return
    end
    DoCleaveAttack(
        parent,
        target,
        nil,
        event.damage * 0.35,
        150,
        320,
        480,
        "particles/units/heroes/hero_sven/sven_spell_great_cleave.vpcf"
    )
end
modifier_evo_mut_feral_grip = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_mut_feral_grip")},
    modifier_evo_mut_feral_grip
)
____exports.modifier_evo_mut_feral_grip = modifier_evo_mut_feral_grip
return ____exports
