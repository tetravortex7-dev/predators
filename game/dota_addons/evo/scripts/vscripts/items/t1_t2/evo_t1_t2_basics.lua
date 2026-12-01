local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local __TS__ClassExtends = ____lualib.__TS__ClassExtends
local __TS__DecorateLegacy = ____lualib.__TS__DecorateLegacy
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["8"] = 1,["9"] = 1,["10"] = 1,["11"] = 1,["12"] = 1,["13"] = 1,["14"] = 2,["15"] = 2,["16"] = 2,["17"] = 4,["18"] = 6,["19"] = 6,["20"] = 6,["21"] = 6,["22"] = 6,["23"] = 6,["24"] = 6,["25"] = 14,["26"] = 15,["27"] = 16,["28"] = 17,["29"] = 18,["30"] = 19,["31"] = 21,["32"] = 22,["33"] = 22,["35"] = 23,["36"] = 24,["37"] = 21,["38"] = 27,["39"] = 28,["40"] = 28,["42"] = 29,["44"] = 30,["45"] = 30,["46"] = 31,["47"] = 32,["48"] = 33,["50"] = 30,["53"] = 36,["54"] = 27,["55"] = 39,["56"] = 40,["57"] = 41,["58"] = 41,["61"] = 43,["62"] = 39,["63"] = 46,["64"] = 47,["65"] = 47,["67"] = 48,["68"] = 48,["70"] = 49,["71"] = 49,["72"] = 49,["73"] = 49,["74"] = 49,["75"] = 46,["76"] = 52,["77"] = 52,["78"] = 52,["79"] = 53,["80"] = 53,["81"] = 53,["82"] = 54,["83"] = 54,["84"] = 54,["85"] = 55,["86"] = 55,["87"] = 55,["88"] = 56,["89"] = 56,["90"] = 56,["91"] = 57,["92"] = 57,["93"] = 57,["94"] = 58,["95"] = 58,["96"] = 58,["97"] = 59,["98"] = 59,["99"] = 59,["100"] = 60,["101"] = 60,["102"] = 63,["103"] = 64,["104"] = 63,["105"] = 64,["106"] = 65,["107"] = 65,["108"] = 65,["109"] = 64,["110"] = 63,["111"] = 64,["113"] = 64,["114"] = 68,["115"] = 69,["116"] = 68,["117"] = 69,["119"] = 69,["120"] = 71,["121"] = 72,["122"] = 73,["123"] = 74,["124"] = 68,["125"] = 70,["126"] = 70,["127"] = 70,["128"] = 76,["129"] = 77,["130"] = 78,["131"] = 79,["132"] = 80,["133"] = 81,["134"] = 76,["135"] = 84,["136"] = 85,["137"] = 85,["138"] = 85,["139"] = 85,["140"] = 85,["141"] = 85,["142"] = 84,["143"] = 93,["144"] = 93,["145"] = 93,["146"] = 94,["147"] = 94,["148"] = 94,["149"] = 95,["150"] = 95,["151"] = 95,["152"] = 96,["153"] = 96,["154"] = 96,["155"] = 69,["156"] = 68,["157"] = 69,["159"] = 69,["160"] = 99,["161"] = 100,["162"] = 99,["163"] = 100,["164"] = 101,["165"] = 101,["166"] = 101,["167"] = 100,["168"] = 99,["169"] = 100,["171"] = 100,["172"] = 104,["173"] = 105,["174"] = 104,["175"] = 105,["177"] = 105,["178"] = 107,["179"] = 108,["180"] = 109,["181"] = 110,["182"] = 111,["183"] = 104,["184"] = 106,["185"] = 106,["186"] = 106,["187"] = 113,["188"] = 114,["189"] = 115,["190"] = 116,["191"] = 117,["192"] = 118,["193"] = 119,["194"] = 113,["195"] = 122,["196"] = 123,["197"] = 123,["198"] = 123,["199"] = 123,["200"] = 123,["201"] = 122,["202"] = 130,["203"] = 130,["204"] = 130,["205"] = 131,["206"] = 131,["207"] = 131,["208"] = 133,["209"] = 134,["210"] = 134,["212"] = 135,["213"] = 136,["214"] = 136,["215"] = 136,["216"] = 136,["217"] = 136,["218"] = 136,["220"] = 137,["221"] = 137,["223"] = 139,["224"] = 140,["226"] = 142,["227"] = 133,["228"] = 105,["229"] = 104,["230"] = 105,["232"] = 105,["233"] = 146,["234"] = 147,["235"] = 146,["236"] = 147,["237"] = 148,["238"] = 148,["239"] = 148,["240"] = 147,["241"] = 146,["242"] = 147,["244"] = 147,["245"] = 151,["246"] = 152,["247"] = 151,["248"] = 152,["250"] = 152,["251"] = 154,["252"] = 155,["253"] = 156,["254"] = 157,["255"] = 158,["256"] = 151,["257"] = 153,["258"] = 153,["259"] = 153,["260"] = 160,["261"] = 161,["262"] = 162,["263"] = 163,["264"] = 164,["265"] = 165,["266"] = 166,["267"] = 160,["268"] = 169,["269"] = 170,["270"] = 170,["271"] = 170,["272"] = 170,["273"] = 170,["274"] = 170,["275"] = 170,["276"] = 170,["277"] = 170,["278"] = 169,["279"] = 181,["280"] = 181,["281"] = 181,["282"] = 182,["283"] = 182,["284"] = 182,["285"] = 183,["286"] = 183,["287"] = 183,["288"] = 184,["289"] = 184,["290"] = 184,["291"] = 185,["292"] = 185,["293"] = 185,["294"] = 186,["295"] = 186,["296"] = 186,["297"] = 187,["298"] = 187,["299"] = 187,["300"] = 152,["301"] = 151,["302"] = 152,["304"] = 152,["305"] = 190,["306"] = 191,["307"] = 190,["308"] = 191,["309"] = 192,["310"] = 192,["311"] = 192,["312"] = 191,["313"] = 190,["314"] = 191,["316"] = 191,["317"] = 195,["318"] = 196,["319"] = 195,["320"] = 196,["322"] = 196,["323"] = 198,["324"] = 199,["325"] = 200,["326"] = 201,["327"] = 202,["328"] = 195,["329"] = 197,["330"] = 197,["331"] = 197,["332"] = 204,["333"] = 205,["334"] = 206,["335"] = 207,["336"] = 208,["337"] = 209,["338"] = 210,["339"] = 204,["340"] = 213,["341"] = 214,["342"] = 214,["343"] = 214,["344"] = 214,["345"] = 214,["346"] = 214,["347"] = 213,["348"] = 222,["349"] = 222,["350"] = 222,["351"] = 223,["352"] = 223,["353"] = 223,["354"] = 224,["355"] = 224,["356"] = 224,["357"] = 226,["358"] = 227,["361"] = 228,["362"] = 229,["363"] = 229,["364"] = 229,["365"] = 229,["366"] = 229,["369"] = 230,["372"] = 231,["375"] = 233,["376"] = 234,["378"] = 236,["380"] = 226,["381"] = 196,["382"] = 195,["383"] = 196,["385"] = 196,["386"] = 241,["387"] = 242,["388"] = 241,["389"] = 242,["390"] = 243,["391"] = 243,["392"] = 243,["393"] = 242,["394"] = 241,["395"] = 242,["397"] = 242,["398"] = 246,["399"] = 247,["400"] = 246,["401"] = 247,["403"] = 247,["404"] = 249,["405"] = 250,["406"] = 251,["407"] = 246,["408"] = 248,["409"] = 248,["410"] = 248,["411"] = 253,["412"] = 254,["413"] = 255,["414"] = 256,["415"] = 257,["416"] = 253,["417"] = 260,["418"] = 261,["419"] = 261,["420"] = 261,["421"] = 261,["422"] = 261,["423"] = 260,["424"] = 268,["425"] = 268,["426"] = 268,["427"] = 269,["428"] = 269,["429"] = 269,["430"] = 271,["431"] = 272,["432"] = 272,["433"] = 272,["434"] = 272,["435"] = 272,["436"] = 272,["437"] = 271,["438"] = 247,["439"] = 246,["440"] = 247,["442"] = 247,["443"] = 276,["444"] = 277,["445"] = 276,["446"] = 277,["447"] = 278,["448"] = 278,["449"] = 278,["450"] = 277,["451"] = 276,["452"] = 277,["454"] = 277,["455"] = 281,["456"] = 282,["457"] = 281,["458"] = 282,["460"] = 282,["461"] = 284,["462"] = 285,["463"] = 286,["464"] = 287,["465"] = 288,["466"] = 281,["467"] = 283,["468"] = 283,["469"] = 283,["470"] = 290,["471"] = 291,["472"] = 292,["473"] = 293,["474"] = 294,["475"] = 295,["476"] = 296,["477"] = 290,["478"] = 299,["479"] = 300,["480"] = 300,["481"] = 300,["482"] = 300,["483"] = 300,["484"] = 300,["485"] = 300,["486"] = 299,["487"] = 309,["488"] = 309,["489"] = 309,["490"] = 310,["491"] = 310,["492"] = 310,["493"] = 311,["494"] = 311,["495"] = 311,["496"] = 312,["497"] = 312,["498"] = 312,["499"] = 314,["500"] = 315,["501"] = 315,["502"] = 315,["503"] = 315,["504"] = 315,["505"] = 315,["506"] = 314,["507"] = 282,["508"] = 281,["509"] = 282,["511"] = 282});
local ____exports = {}
local ____dota_ts_adapter = require("lib.dota_ts_adapter")
local BaseItem = ____dota_ts_adapter.BaseItem
local BaseModifier = ____dota_ts_adapter.BaseModifier
local dotaModifierFunction = ____dota_ts_adapter.dotaModifierFunction
local registerItem = ____dota_ts_adapter.registerItem
local registerModifier = ____dota_ts_adapter.registerModifier
local ____item_helpers = require("items.item_helpers")
local isHighestCdrItem = ____item_helpers.isHighestCdrItem
local isValidUnit = ____item_helpers.isValidUnit
local SCRIPT_PATH = "items/t1_t2/evo_t1_t2_basics"
local BARK_GUARD_CONFLICTS = {
    "item_vanguard",
    "item_crimson_guard",
    "item_evo_armor_plate",
    "item_evo_advanced_armor_plate",
    "item_evo_reflect_shield"
}
LinkLuaModifier("modifier_item_evo_mana_amulet", SCRIPT_PATH, 0)
LinkLuaModifier("modifier_item_evo_leaf_buckler", SCRIPT_PATH, 0)
LinkLuaModifier("modifier_item_evo_power_band", SCRIPT_PATH, 0)
LinkLuaModifier("modifier_item_evo_foliant_of_knowledge", SCRIPT_PATH, 0)
LinkLuaModifier("modifier_item_evo_half_octarine_amulet", SCRIPT_PATH, 0)
LinkLuaModifier("modifier_item_evo_tome_of_gaben_newell", SCRIPT_PATH, 0)
local function readSpecialOrDefault(self, ability, key, fallback)
    if not ability or ability:IsNull() then
        return fallback
    end
    local val = ability:GetSpecialValueFor(key)
    return val ~= 0 and val or fallback
end
local function isPrimaryItemCopy(self, unit, item)
    if not item or item:IsNull() or not IsValidEntity(item) then
        return false
    end
    local itemName = item:GetAbilityName()
    do
        local slot = 0
        while slot <= 5 do
            local slotItem = unit:GetItemInSlot(slot)
            if slotItem and not slotItem:IsNull() and IsValidEntity(slotItem) and slotItem:GetAbilityName() == itemName then
                return slotItem == item
            end
            slot = slot + 1
        end
    end
    return false
end
local function hasAnyConflictingBlockItem(self, unit)
    for ____, conflict in ipairs(BARK_GUARD_CONFLICTS) do
        if unit:HasItemInInventory(conflict) then
            return true
        end
    end
    return false
end
local function getActiveItemCdr(self, parent, ability, cdrAmount)
    if not isValidUnit(nil, parent) or not ability or ability:IsNull() then
        return 0
    end
    if not isPrimaryItemCopy(nil, parent, ability) then
        return 0
    end
    return isHighestCdrItem(
        nil,
        parent,
        ability:GetAbilityName()
    ) and cdrAmount or 0
end
local EvoPassiveItemModifier = __TS__Class()
EvoPassiveItemModifier.name = "EvoPassiveItemModifier"
__TS__ClassExtends(EvoPassiveItemModifier, BaseModifier)
function EvoPassiveItemModifier.prototype.IsHidden(self)
    return true
end
function EvoPassiveItemModifier.prototype.IsDebuff(self)
    return false
end
function EvoPassiveItemModifier.prototype.IsPurgable(self)
    return false
end
function EvoPassiveItemModifier.prototype.RemoveOnDeath(self)
    return false
end
function EvoPassiveItemModifier.prototype.GetAttributes(self)
    return 2
end
function EvoPassiveItemModifier.prototype.OnCreated(self, _params)
    self:readValues()
end
function EvoPassiveItemModifier.prototype.OnRefresh(self, _params)
    self:readValues()
end
function EvoPassiveItemModifier.prototype.readValues(self)
end
____exports.item_evo_mana_amulet = __TS__Class()
local item_evo_mana_amulet = ____exports.item_evo_mana_amulet
item_evo_mana_amulet.name = "item_evo_mana_amulet"
__TS__ClassExtends(item_evo_mana_amulet, BaseItem)
function item_evo_mana_amulet.prototype.GetIntrinsicModifierName(self)
    return "modifier_item_evo_mana_amulet"
end
item_evo_mana_amulet = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_mana_amulet")},
    item_evo_mana_amulet
)
____exports.item_evo_mana_amulet = item_evo_mana_amulet
____exports.modifier_item_evo_mana_amulet = __TS__Class()
local modifier_item_evo_mana_amulet = ____exports.modifier_item_evo_mana_amulet
modifier_item_evo_mana_amulet.name = "modifier_item_evo_mana_amulet"
__TS__ClassExtends(modifier_item_evo_mana_amulet, EvoPassiveItemModifier)
function modifier_item_evo_mana_amulet.prototype.____constructor(self, ...)
    EvoPassiveItemModifier.prototype.____constructor(self, ...)
    self.bonusInt = 5
    self.bonusMana = 150
    self.bonusManaRegen = 1.25
    self.spellAmp = 4
end
function modifier_item_evo_mana_amulet.prototype.IsHidden(self)
    return true
end
function modifier_item_evo_mana_amulet.prototype.readValues(self)
    local ability = self:GetAbility()
    self.bonusInt = readSpecialOrDefault(nil, ability, "bonus_intellect", 5)
    self.bonusMana = readSpecialOrDefault(nil, ability, "bonus_mana", 150)
    self.bonusManaRegen = readSpecialOrDefault(nil, ability, "bonus_mana_regen", 1.25)
    self.spellAmp = readSpecialOrDefault(nil, ability, "spell_amp", 4)
end
function modifier_item_evo_mana_amulet.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MANA_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MANA_REGEN_CONSTANT"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_SPELL_AMPLIFY_PERCENTAGE")
    }
end
function modifier_item_evo_mana_amulet.prototype.GetModifierBonusStats_Intellect(self)
    return self.bonusInt or 5
end
function modifier_item_evo_mana_amulet.prototype.GetModifierManaBonus(self)
    return self.bonusMana or 150
end
function modifier_item_evo_mana_amulet.prototype.GetModifierConstantManaRegen(self)
    return self.bonusManaRegen or 1.25
end
function modifier_item_evo_mana_amulet.prototype.GetModifierSpellAmplifyPercentage(self)
    return self.spellAmp or 4
end
modifier_item_evo_mana_amulet = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_item_evo_mana_amulet")},
    modifier_item_evo_mana_amulet
)
____exports.modifier_item_evo_mana_amulet = modifier_item_evo_mana_amulet
____exports.item_evo_leaf_buckler = __TS__Class()
local item_evo_leaf_buckler = ____exports.item_evo_leaf_buckler
item_evo_leaf_buckler.name = "item_evo_leaf_buckler"
__TS__ClassExtends(item_evo_leaf_buckler, BaseItem)
function item_evo_leaf_buckler.prototype.GetIntrinsicModifierName(self)
    return "modifier_item_evo_leaf_buckler"
end
item_evo_leaf_buckler = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_leaf_buckler")},
    item_evo_leaf_buckler
)
____exports.item_evo_leaf_buckler = item_evo_leaf_buckler
____exports.modifier_item_evo_leaf_buckler = __TS__Class()
local modifier_item_evo_leaf_buckler = ____exports.modifier_item_evo_leaf_buckler
modifier_item_evo_leaf_buckler.name = "modifier_item_evo_leaf_buckler"
__TS__ClassExtends(modifier_item_evo_leaf_buckler, EvoPassiveItemModifier)
function modifier_item_evo_leaf_buckler.prototype.____constructor(self, ...)
    EvoPassiveItemModifier.prototype.____constructor(self, ...)
    self.bonusArmor = 5
    self.bonusHealth = 150
    self.blockChance = 50
    self.blockDamageMelee = 25
    self.blockDamageRanged = 12
end
function modifier_item_evo_leaf_buckler.prototype.IsHidden(self)
    return true
end
function modifier_item_evo_leaf_buckler.prototype.readValues(self)
    local ability = self:GetAbility()
    self.bonusArmor = readSpecialOrDefault(nil, ability, "bonus_armor", 5)
    self.bonusHealth = readSpecialOrDefault(nil, ability, "bonus_health", 150)
    self.blockChance = readSpecialOrDefault(nil, ability, "block_chance", 50)
    self.blockDamageMelee = readSpecialOrDefault(nil, ability, "block_damage_melee", 25)
    self.blockDamageRanged = readSpecialOrDefault(nil, ability, "block_damage_ranged", 12)
end
function modifier_item_evo_leaf_buckler.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_HEALTH_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_PHYSICAL_CONSTANT_BLOCK")
    }
end
function modifier_item_evo_leaf_buckler.prototype.GetModifierPhysicalArmorBonus(self)
    return self.bonusArmor or 5
end
function modifier_item_evo_leaf_buckler.prototype.GetModifierHealthBonus(self)
    return self.bonusHealth or 150
end
function modifier_item_evo_leaf_buckler.prototype.GetModifierPhysical_ConstantBlock(self, _params)
    if not IsServer() then
        return 0
    end
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) or not isPrimaryItemCopy(
        nil,
        parent,
        self:GetAbility()
    ) then
        return 0
    end
    if hasAnyConflictingBlockItem(nil, parent) then
        return 0
    end
    if RandomInt(1, 100) <= (self.blockChance or 50) then
        return parent:IsRangedAttacker() and (self.blockDamageRanged or 12) or (self.blockDamageMelee or 25)
    end
    return 0
end
modifier_item_evo_leaf_buckler = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_item_evo_leaf_buckler")},
    modifier_item_evo_leaf_buckler
)
____exports.modifier_item_evo_leaf_buckler = modifier_item_evo_leaf_buckler
____exports.item_evo_power_band = __TS__Class()
local item_evo_power_band = ____exports.item_evo_power_band
item_evo_power_band.name = "item_evo_power_band"
__TS__ClassExtends(item_evo_power_band, BaseItem)
function item_evo_power_band.prototype.GetIntrinsicModifierName(self)
    return "modifier_item_evo_power_band"
end
item_evo_power_band = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_power_band")},
    item_evo_power_band
)
____exports.item_evo_power_band = item_evo_power_band
____exports.modifier_item_evo_power_band = __TS__Class()
local modifier_item_evo_power_band = ____exports.modifier_item_evo_power_band
modifier_item_evo_power_band.name = "modifier_item_evo_power_band"
__TS__ClassExtends(modifier_item_evo_power_band, EvoPassiveItemModifier)
function modifier_item_evo_power_band.prototype.____constructor(self, ...)
    EvoPassiveItemModifier.prototype.____constructor(self, ...)
    self.bonusAllStats = 8
    self.bonusHealth = 75
    self.bonusMana = 75
    self.bonusHealthRegen = 1
    self.bonusManaRegen = 1
end
function modifier_item_evo_power_band.prototype.IsHidden(self)
    return true
end
function modifier_item_evo_power_band.prototype.readValues(self)
    local ability = self:GetAbility()
    self.bonusAllStats = readSpecialOrDefault(nil, ability, "bonus_all_stats", 8)
    self.bonusHealth = readSpecialOrDefault(nil, ability, "bonus_health", 75)
    self.bonusMana = readSpecialOrDefault(nil, ability, "bonus_mana", 75)
    self.bonusHealthRegen = readSpecialOrDefault(nil, ability, "bonus_health_regen", 1)
    self.bonusManaRegen = readSpecialOrDefault(nil, ability, "bonus_mana_regen", 1)
end
function modifier_item_evo_power_band.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_HEALTH_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MANA_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MANA_REGEN_CONSTANT")
    }
end
function modifier_item_evo_power_band.prototype.GetModifierBonusStats_Strength(self)
    return self.bonusAllStats or 8
end
function modifier_item_evo_power_band.prototype.GetModifierBonusStats_Agility(self)
    return self.bonusAllStats or 8
end
function modifier_item_evo_power_band.prototype.GetModifierBonusStats_Intellect(self)
    return self.bonusAllStats or 8
end
function modifier_item_evo_power_band.prototype.GetModifierHealthBonus(self)
    return self.bonusHealth or 75
end
function modifier_item_evo_power_band.prototype.GetModifierManaBonus(self)
    return self.bonusMana or 75
end
function modifier_item_evo_power_band.prototype.GetModifierConstantHealthRegen(self)
    return self.bonusHealthRegen or 1
end
function modifier_item_evo_power_band.prototype.GetModifierConstantManaRegen(self)
    return self.bonusManaRegen or 1
end
modifier_item_evo_power_band = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_item_evo_power_band")},
    modifier_item_evo_power_band
)
____exports.modifier_item_evo_power_band = modifier_item_evo_power_band
____exports.item_evo_foliant_of_knowledge = __TS__Class()
local item_evo_foliant_of_knowledge = ____exports.item_evo_foliant_of_knowledge
item_evo_foliant_of_knowledge.name = "item_evo_foliant_of_knowledge"
__TS__ClassExtends(item_evo_foliant_of_knowledge, BaseItem)
function item_evo_foliant_of_knowledge.prototype.GetIntrinsicModifierName(self)
    return "modifier_item_evo_foliant_of_knowledge"
end
item_evo_foliant_of_knowledge = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_foliant_of_knowledge")},
    item_evo_foliant_of_knowledge
)
____exports.item_evo_foliant_of_knowledge = item_evo_foliant_of_knowledge
____exports.modifier_item_evo_foliant_of_knowledge = __TS__Class()
local modifier_item_evo_foliant_of_knowledge = ____exports.modifier_item_evo_foliant_of_knowledge
modifier_item_evo_foliant_of_knowledge.name = "modifier_item_evo_foliant_of_knowledge"
__TS__ClassExtends(modifier_item_evo_foliant_of_knowledge, EvoPassiveItemModifier)
function modifier_item_evo_foliant_of_knowledge.prototype.____constructor(self, ...)
    EvoPassiveItemModifier.prototype.____constructor(self, ...)
    self.bonusHealth = 200
    self.bonusMana = 200
    self.bonusManaRegen = 2.5
    self.manaPerKill = 4
    self.manaPerHeroKill = 100
end
function modifier_item_evo_foliant_of_knowledge.prototype.IsHidden(self)
    return true
end
function modifier_item_evo_foliant_of_knowledge.prototype.readValues(self)
    local ability = self:GetAbility()
    self.bonusHealth = readSpecialOrDefault(nil, ability, "bonus_health", 200)
    self.bonusMana = readSpecialOrDefault(nil, ability, "bonus_mana", 200)
    self.bonusManaRegen = readSpecialOrDefault(nil, ability, "bonus_mana_regen", 2.5)
    self.manaPerKill = readSpecialOrDefault(nil, ability, "mana_per_kill", 4)
    self.manaPerHeroKill = readSpecialOrDefault(nil, ability, "mana_per_hero_kill", 100)
end
function modifier_item_evo_foliant_of_knowledge.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_HEALTH_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MANA_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MANA_REGEN_CONSTANT"),
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_DEATH")
    }
end
function modifier_item_evo_foliant_of_knowledge.prototype.GetModifierHealthBonus(self)
    return self.bonusHealth or 200
end
function modifier_item_evo_foliant_of_knowledge.prototype.GetModifierManaBonus(self)
    return self.bonusMana or 200
end
function modifier_item_evo_foliant_of_knowledge.prototype.GetModifierConstantManaRegen(self)
    return self.bonusManaRegen or 2.5
end
function modifier_item_evo_foliant_of_knowledge.prototype.OnDeath(self, params)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) or not isPrimaryItemCopy(
        nil,
        parent,
        self:GetAbility()
    ) then
        return
    end
    if params.attacker ~= parent then
        return
    end
    if not isValidUnit(nil, params.unit) or params.unit == parent then
        return
    end
    if params.unit:IsRealHero() and params.unit:GetTeamNumber() ~= parent:GetTeamNumber() then
        parent:GiveMana(self.manaPerHeroKill or 100)
    else
        parent:GiveMana(self.manaPerKill or 4)
    end
end
modifier_item_evo_foliant_of_knowledge = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_item_evo_foliant_of_knowledge")},
    modifier_item_evo_foliant_of_knowledge
)
____exports.modifier_item_evo_foliant_of_knowledge = modifier_item_evo_foliant_of_knowledge
____exports.item_evo_half_octarine_amulet = __TS__Class()
local item_evo_half_octarine_amulet = ____exports.item_evo_half_octarine_amulet
item_evo_half_octarine_amulet.name = "item_evo_half_octarine_amulet"
__TS__ClassExtends(item_evo_half_octarine_amulet, BaseItem)
function item_evo_half_octarine_amulet.prototype.GetIntrinsicModifierName(self)
    return "modifier_item_evo_half_octarine_amulet"
end
item_evo_half_octarine_amulet = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_half_octarine_amulet")},
    item_evo_half_octarine_amulet
)
____exports.item_evo_half_octarine_amulet = item_evo_half_octarine_amulet
____exports.modifier_item_evo_half_octarine_amulet = __TS__Class()
local modifier_item_evo_half_octarine_amulet = ____exports.modifier_item_evo_half_octarine_amulet
modifier_item_evo_half_octarine_amulet.name = "modifier_item_evo_half_octarine_amulet"
__TS__ClassExtends(modifier_item_evo_half_octarine_amulet, EvoPassiveItemModifier)
function modifier_item_evo_half_octarine_amulet.prototype.____constructor(self, ...)
    EvoPassiveItemModifier.prototype.____constructor(self, ...)
    self.bonusInt = 12
    self.bonusManaRegen = 2
    self.cooldownReduction = 12
end
function modifier_item_evo_half_octarine_amulet.prototype.IsHidden(self)
    return true
end
function modifier_item_evo_half_octarine_amulet.prototype.readValues(self)
    local ability = self:GetAbility()
    self.bonusInt = readSpecialOrDefault(nil, ability, "bonus_intellect", 12)
    self.bonusManaRegen = readSpecialOrDefault(nil, ability, "bonus_mana_regen", 2)
    self.cooldownReduction = readSpecialOrDefault(nil, ability, "cooldown_reduction", 12)
end
function modifier_item_evo_half_octarine_amulet.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MANA_REGEN_CONSTANT"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_COOLDOWN_PERCENTAGE")
    }
end
function modifier_item_evo_half_octarine_amulet.prototype.GetModifierBonusStats_Intellect(self)
    return self.bonusInt or 12
end
function modifier_item_evo_half_octarine_amulet.prototype.GetModifierConstantManaRegen(self)
    return self.bonusManaRegen or 2
end
function modifier_item_evo_half_octarine_amulet.prototype.GetModifierPercentageCooldown(self, _event)
    return getActiveItemCdr(
        nil,
        self:GetParent(),
        self:GetAbility(),
        self.cooldownReduction or 12
    )
end
modifier_item_evo_half_octarine_amulet = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_item_evo_half_octarine_amulet")},
    modifier_item_evo_half_octarine_amulet
)
____exports.modifier_item_evo_half_octarine_amulet = modifier_item_evo_half_octarine_amulet
____exports.item_evo_tome_of_gaben_newell = __TS__Class()
local item_evo_tome_of_gaben_newell = ____exports.item_evo_tome_of_gaben_newell
item_evo_tome_of_gaben_newell.name = "item_evo_tome_of_gaben_newell"
__TS__ClassExtends(item_evo_tome_of_gaben_newell, BaseItem)
function item_evo_tome_of_gaben_newell.prototype.GetIntrinsicModifierName(self)
    return "modifier_item_evo_tome_of_gaben_newell"
end
item_evo_tome_of_gaben_newell = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_tome_of_gaben_newell")},
    item_evo_tome_of_gaben_newell
)
____exports.item_evo_tome_of_gaben_newell = item_evo_tome_of_gaben_newell
____exports.modifier_item_evo_tome_of_gaben_newell = __TS__Class()
local modifier_item_evo_tome_of_gaben_newell = ____exports.modifier_item_evo_tome_of_gaben_newell
modifier_item_evo_tome_of_gaben_newell.name = "modifier_item_evo_tome_of_gaben_newell"
__TS__ClassExtends(modifier_item_evo_tome_of_gaben_newell, EvoPassiveItemModifier)
function modifier_item_evo_tome_of_gaben_newell.prototype.____constructor(self, ...)
    EvoPassiveItemModifier.prototype.____constructor(self, ...)
    self.bonusHealth = 425
    self.bonusMana = 425
    self.bonusInt = 12
    self.bonusManaRegen = 2.5
    self.cooldownReduction = 25
end
function modifier_item_evo_tome_of_gaben_newell.prototype.IsHidden(self)
    return true
end
function modifier_item_evo_tome_of_gaben_newell.prototype.readValues(self)
    local ability = self:GetAbility()
    self.bonusHealth = readSpecialOrDefault(nil, ability, "bonus_health", 425)
    self.bonusMana = readSpecialOrDefault(nil, ability, "bonus_mana", 425)
    self.bonusInt = readSpecialOrDefault(nil, ability, "bonus_intellect", 12)
    self.bonusManaRegen = readSpecialOrDefault(nil, ability, "bonus_mana_regen", 2.5)
    self.cooldownReduction = readSpecialOrDefault(nil, ability, "cooldown_reduction", 25)
end
function modifier_item_evo_tome_of_gaben_newell.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_HEALTH_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MANA_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MANA_REGEN_CONSTANT"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_COOLDOWN_PERCENTAGE")
    }
end
function modifier_item_evo_tome_of_gaben_newell.prototype.GetModifierHealthBonus(self)
    return self.bonusHealth or 425
end
function modifier_item_evo_tome_of_gaben_newell.prototype.GetModifierManaBonus(self)
    return self.bonusMana or 425
end
function modifier_item_evo_tome_of_gaben_newell.prototype.GetModifierBonusStats_Intellect(self)
    return self.bonusInt or 12
end
function modifier_item_evo_tome_of_gaben_newell.prototype.GetModifierConstantManaRegen(self)
    return self.bonusManaRegen or 2.5
end
function modifier_item_evo_tome_of_gaben_newell.prototype.GetModifierPercentageCooldown(self, _event)
    return getActiveItemCdr(
        nil,
        self:GetParent(),
        self:GetAbility(),
        self.cooldownReduction or 25
    )
end
modifier_item_evo_tome_of_gaben_newell = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_item_evo_tome_of_gaben_newell")},
    modifier_item_evo_tome_of_gaben_newell
)
____exports.modifier_item_evo_tome_of_gaben_newell = modifier_item_evo_tome_of_gaben_newell
return ____exports
