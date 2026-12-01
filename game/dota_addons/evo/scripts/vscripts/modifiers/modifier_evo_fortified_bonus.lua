local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local __TS__ClassExtends = ____lualib.__TS__ClassExtends
local __TS__DecorateLegacy = ____lualib.__TS__DecorateLegacy
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["8"] = 1,["9"] = 1,["10"] = 1,["11"] = 2,["12"] = 2,["13"] = 2,["14"] = 2,["15"] = 4,["16"] = 6,["17"] = 7,["18"] = 6,["19"] = 14,["20"] = 15,["21"] = 14,["22"] = 15,["24"] = 15,["25"] = 16,["26"] = 17,["27"] = 18,["28"] = 19,["29"] = 20,["30"] = 21,["31"] = 22,["32"] = 23,["33"] = 24,["34"] = 25,["35"] = 14,["36"] = 27,["37"] = 28,["38"] = 27,["39"] = 31,["40"] = 32,["41"] = 31,["42"] = 35,["43"] = 36,["44"] = 35,["45"] = 39,["46"] = 40,["47"] = 39,["48"] = 43,["49"] = 44,["50"] = 43,["51"] = 47,["52"] = 48,["53"] = 47,["54"] = 51,["55"] = 52,["56"] = 53,["57"] = 54,["60"] = 55,["61"] = 56,["62"] = 51,["63"] = 59,["64"] = 60,["67"] = 61,["68"] = 62,["70"] = 59,["71"] = 66,["72"] = 67,["75"] = 68,["76"] = 69,["77"] = 70,["80"] = 73,["81"] = 74,["82"] = 75,["85"] = 78,["86"] = 79,["88"] = 66,["89"] = 83,["90"] = 84,["91"] = 84,["92"] = 84,["93"] = 84,["94"] = 84,["95"] = 84,["96"] = 84,["97"] = 84,["98"] = 84,["99"] = 84,["100"] = 84,["101"] = 84,["102"] = 83,["103"] = 98,["104"] = 99,["105"] = 100,["106"] = 101,["107"] = 102,["108"] = 103,["109"] = 104,["110"] = 105,["111"] = 106,["112"] = 107,["113"] = 108,["114"] = 98,["115"] = 111,["116"] = 112,["117"] = 112,["118"] = 112,["119"] = 112,["120"] = 112,["121"] = 112,["122"] = 112,["123"] = 112,["124"] = 112,["125"] = 112,["126"] = 112,["127"] = 112,["128"] = 111,["129"] = 126,["130"] = 127,["131"] = 126,["132"] = 130,["133"] = 131,["134"] = 130,["135"] = 134,["136"] = 135,["137"] = 134,["138"] = 138,["139"] = 139,["140"] = 138,["141"] = 142,["142"] = 143,["143"] = 142,["144"] = 146,["145"] = 147,["146"] = 146,["147"] = 150,["148"] = 151,["149"] = 150,["150"] = 154,["151"] = 155,["152"] = 154,["153"] = 158,["154"] = 159,["155"] = 158,["156"] = 162,["157"] = 163,["158"] = 162,["159"] = 166,["160"] = 167,["161"] = 168,["162"] = 169,["163"] = 170,["164"] = 171,["165"] = 172,["166"] = 173,["167"] = 174,["168"] = 175,["169"] = 176,["170"] = 166,["171"] = 179,["172"] = 180,["173"] = 181,["174"] = 181,["176"] = 182,["177"] = 183,["178"] = 179,["179"] = 186,["180"] = 187,["181"] = 186,["182"] = 201,["183"] = 202,["184"] = 203,["185"] = 204,["186"] = 205,["187"] = 206,["188"] = 207,["189"] = 208,["190"] = 209,["191"] = 210,["192"] = 211,["193"] = 213,["194"] = 225,["195"] = 226,["196"] = 227,["197"] = 228,["198"] = 229,["199"] = 230,["200"] = 231,["201"] = 232,["202"] = 233,["203"] = 234,["204"] = 236,["205"] = 201,["206"] = 15,["207"] = 14,["208"] = 15,["210"] = 15});
local ____exports = {}
local ____item_helpers = require("items.item_helpers")
local EvoItemStateStore = ____item_helpers.EvoItemStateStore
local isValidUnit = ____item_helpers.isValidUnit
local ____dota_ts_adapter = require("lib.dota_ts_adapter")
local BaseModifier = ____dota_ts_adapter.BaseModifier
local dotaModifierFunction = ____dota_ts_adapter.dotaModifierFunction
local registerModifier = ____dota_ts_adapter.registerModifier
local FORTIFIED_MODIFIER_SCRIPT = "modifiers/modifier_evo_fortified_bonus"
function ____exports.linkItemSystemModifiers(self)
    LinkLuaModifier("modifier_evo_fortified_bonus", FORTIFIED_MODIFIER_SCRIPT, 0)
end
____exports.modifier_evo_fortified_bonus = __TS__Class()
local modifier_evo_fortified_bonus = ____exports.modifier_evo_fortified_bonus
modifier_evo_fortified_bonus.name = "modifier_evo_fortified_bonus"
__TS__ClassExtends(modifier_evo_fortified_bonus, BaseModifier)
function modifier_evo_fortified_bonus.prototype.____constructor(self, ...)
    BaseModifier.prototype.____constructor(self, ...)
    self.bonusHealth = 0
    self.bonusMana = 0
    self.bonusDamage = 0
    self.bonusAttackSpeed = 0
    self.bonusArmor = 0
    self.bonusStr = 0
    self.bonusAgi = 0
    self.bonusInt = 0
    self.bonusSpellAmp = 0
    self.bonusMoveSpeed = 0
end
function modifier_evo_fortified_bonus.prototype.IsHidden(self)
    return false
end
function modifier_evo_fortified_bonus.prototype.IsDebuff(self)
    return false
end
function modifier_evo_fortified_bonus.prototype.IsPurgable(self)
    return false
end
function modifier_evo_fortified_bonus.prototype.RemoveOnDeath(self)
    return false
end
function modifier_evo_fortified_bonus.prototype.GetTexture(self)
    return "item_grand_magus_core"
end
function modifier_evo_fortified_bonus.prototype.GetAttributes(self)
    return 1
end
function modifier_evo_fortified_bonus.prototype.OnCreated(self)
    self:resetFields()
    self:SetHasCustomTransmitterData(true)
    if not IsServer() then
        return
    end
    self:syncFromStore()
    self:StartIntervalThink(1)
end
function modifier_evo_fortified_bonus.prototype.OnRefresh(self)
    if not IsServer() then
        return
    end
    if self:syncFromStore() then
        self:SendBuffRefreshToClients()
    end
end
function modifier_evo_fortified_bonus.prototype.OnIntervalThink(self)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) then
        self:Destroy()
        return
    end
    local bonuses = EvoItemStateStore:getFortifiedBonuses(parent)
    if not self:hasAnyBonus(bonuses) then
        self:Destroy()
        return
    end
    if self:applyBonuses(bonuses) then
        self:SendBuffRefreshToClients()
    end
end
function modifier_evo_fortified_bonus.prototype.AddCustomTransmitterData(self)
    return {
        bonus_health = self.bonusHealth or 0,
        bonus_mana = self.bonusMana or 0,
        bonus_damage = self.bonusDamage or 0,
        bonus_attack_speed = self.bonusAttackSpeed or 0,
        bonus_armor = self.bonusArmor or 0,
        bonus_str = self.bonusStr or 0,
        bonus_agi = self.bonusAgi or 0,
        bonus_int = self.bonusInt or 0,
        bonus_spell_amp = self.bonusSpellAmp or 0,
        bonus_move_speed = self.bonusMoveSpeed or 0
    }
end
function modifier_evo_fortified_bonus.prototype.HandleCustomTransmitterData(self, data)
    self.bonusHealth = data.bonus_health or 0
    self.bonusMana = data.bonus_mana or 0
    self.bonusDamage = data.bonus_damage or 0
    self.bonusAttackSpeed = data.bonus_attack_speed or 0
    self.bonusArmor = data.bonus_armor or 0
    self.bonusStr = data.bonus_str or 0
    self.bonusAgi = data.bonus_agi or 0
    self.bonusInt = data.bonus_int or 0
    self.bonusSpellAmp = data.bonus_spell_amp or 0
    self.bonusMoveSpeed = data.bonus_move_speed or 0
end
function modifier_evo_fortified_bonus.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_HEALTH_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MANA_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_SPELL_AMPLIFY_PERCENTAGE"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MOVESPEED_BONUS_CONSTANT")
    }
end
function modifier_evo_fortified_bonus.prototype.GetModifierHealthBonus(self)
    return self.bonusHealth or 0
end
function modifier_evo_fortified_bonus.prototype.GetModifierManaBonus(self)
    return self.bonusMana or 0
end
function modifier_evo_fortified_bonus.prototype.GetModifierPreAttack_BonusDamage(self)
    return self.bonusDamage or 0
end
function modifier_evo_fortified_bonus.prototype.GetModifierAttackSpeedBonus_Constant(self)
    return self.bonusAttackSpeed or 0
end
function modifier_evo_fortified_bonus.prototype.GetModifierPhysicalArmorBonus(self)
    return self.bonusArmor or 0
end
function modifier_evo_fortified_bonus.prototype.GetModifierBonusStats_Strength(self)
    return self.bonusStr or 0
end
function modifier_evo_fortified_bonus.prototype.GetModifierBonusStats_Agility(self)
    return self.bonusAgi or 0
end
function modifier_evo_fortified_bonus.prototype.GetModifierBonusStats_Intellect(self)
    return self.bonusInt or 0
end
function modifier_evo_fortified_bonus.prototype.GetModifierSpellAmplify_Percentage(self)
    return self.bonusSpellAmp or 0
end
function modifier_evo_fortified_bonus.prototype.GetModifierMoveSpeedBonus_Constant(self)
    return self.bonusMoveSpeed or 0
end
function modifier_evo_fortified_bonus.prototype.resetFields(self)
    self.bonusHealth = 0
    self.bonusMana = 0
    self.bonusDamage = 0
    self.bonusAttackSpeed = 0
    self.bonusArmor = 0
    self.bonusStr = 0
    self.bonusAgi = 0
    self.bonusInt = 0
    self.bonusSpellAmp = 0
    self.bonusMoveSpeed = 0
end
function modifier_evo_fortified_bonus.prototype.syncFromStore(self)
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) then
        return false
    end
    local bonuses = EvoItemStateStore:getFortifiedBonuses(parent)
    return self:applyBonuses(bonuses)
end
function modifier_evo_fortified_bonus.prototype.hasAnyBonus(self, bonuses)
    return (bonuses.bonus_health or 0) ~= 0 or (bonuses.bonus_mana or 0) ~= 0 or (bonuses.bonus_damage or 0) ~= 0 or (bonuses.bonus_attack_speed or 0) ~= 0 or (bonuses.bonus_armor or 0) ~= 0 or (bonuses.bonus_str or 0) ~= 0 or (bonuses.bonus_agi or 0) ~= 0 or (bonuses.bonus_int or 0) ~= 0 or (bonuses.bonus_spell_amp or 0) ~= 0 or (bonuses.bonus_move_speed or 0) ~= 0
end
function modifier_evo_fortified_bonus.prototype.applyBonuses(self, bonuses)
    local nextHealth = bonuses.bonus_health or 0
    local nextMana = bonuses.bonus_mana or 0
    local nextDamage = bonuses.bonus_damage or 0
    local nextAttackSpeed = bonuses.bonus_attack_speed or 0
    local nextArmor = bonuses.bonus_armor or 0
    local nextStr = bonuses.bonus_str or 0
    local nextAgi = bonuses.bonus_agi or 0
    local nextInt = bonuses.bonus_int or 0
    local nextSpellAmp = bonuses.bonus_spell_amp or 0
    local nextMoveSpeed = bonuses.bonus_move_speed or 0
    local changed = nextHealth ~= self.bonusHealth or nextMana ~= self.bonusMana or nextDamage ~= self.bonusDamage or nextAttackSpeed ~= self.bonusAttackSpeed or nextArmor ~= self.bonusArmor or nextStr ~= self.bonusStr or nextAgi ~= self.bonusAgi or nextInt ~= self.bonusInt or nextSpellAmp ~= self.bonusSpellAmp or nextMoveSpeed ~= self.bonusMoveSpeed
    self.bonusHealth = nextHealth
    self.bonusMana = nextMana
    self.bonusDamage = nextDamage
    self.bonusAttackSpeed = nextAttackSpeed
    self.bonusArmor = nextArmor
    self.bonusStr = nextStr
    self.bonusAgi = nextAgi
    self.bonusInt = nextInt
    self.bonusSpellAmp = nextSpellAmp
    self.bonusMoveSpeed = nextMoveSpeed
    return changed
end
modifier_evo_fortified_bonus = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_fortified_bonus")},
    modifier_evo_fortified_bonus
)
____exports.modifier_evo_fortified_bonus = modifier_evo_fortified_bonus
return ____exports
