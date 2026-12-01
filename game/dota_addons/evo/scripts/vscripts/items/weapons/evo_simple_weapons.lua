local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local __TS__ClassExtends = ____lualib.__TS__ClassExtends
local __TS__DecorateLegacy = ____lualib.__TS__DecorateLegacy
local __TS__SparseArrayNew = ____lualib.__TS__SparseArrayNew
local __TS__SparseArrayPush = ____lualib.__TS__SparseArrayPush
local __TS__SparseArraySpread = ____lualib.__TS__SparseArraySpread
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["12"] = 1,["13"] = 1,["14"] = 1,["15"] = 1,["16"] = 1,["17"] = 1,["18"] = 2,["19"] = 2,["20"] = 2,["21"] = 4,["22"] = 6,["23"] = 7,["24"] = 8,["25"] = 9,["26"] = 10,["27"] = 11,["28"] = 12,["29"] = 13,["30"] = 32,["31"] = 33,["32"] = 33,["34"] = 34,["35"] = 35,["36"] = 32,["37"] = 38,["38"] = 39,["39"] = 38,["40"] = 39,["41"] = 40,["42"] = 40,["43"] = 40,["44"] = 41,["45"] = 41,["46"] = 41,["47"] = 42,["48"] = 42,["49"] = 42,["50"] = 43,["51"] = 43,["52"] = 43,["53"] = 39,["54"] = 38,["55"] = 39,["57"] = 39,["58"] = 46,["59"] = 46,["60"] = 46,["62"] = 46,["63"] = 47,["64"] = 48,["65"] = 49,["66"] = 50,["67"] = 51,["68"] = 52,["69"] = 46,["70"] = 54,["71"] = 55,["72"] = 55,["73"] = 55,["74"] = 55,["75"] = 55,["76"] = 55,["77"] = 55,["78"] = 55,["79"] = 54,["80"] = 58,["81"] = 59,["82"] = 60,["83"] = 61,["84"] = 62,["85"] = 63,["86"] = 64,["87"] = 65,["88"] = 66,["89"] = 58,["90"] = 69,["91"] = 69,["92"] = 69,["93"] = 70,["94"] = 70,["95"] = 70,["96"] = 71,["97"] = 71,["98"] = 71,["99"] = 72,["100"] = 72,["101"] = 72,["102"] = 74,["103"] = 75,["104"] = 76,["107"] = 77,["108"] = 78,["109"] = 79,["110"] = 79,["111"] = 79,["112"] = 79,["113"] = 79,["114"] = 79,["116"] = 74,["117"] = 83,["118"] = 84,["119"] = 83,["120"] = 87,["121"] = 88,["124"] = 89,["125"] = 90,["128"] = 92,["131"] = 93,["133"] = 91,["134"] = 91,["135"] = 91,["136"] = 91,["137"] = 95,["138"] = 96,["140"] = 87,["141"] = 100,["142"] = 101,["143"] = 101,["144"] = 101,["145"] = 101,["146"] = 101,["147"] = 101,["148"] = 100,["149"] = 109,["150"] = 109,["151"] = 109,["152"] = 110,["153"] = 110,["154"] = 110,["155"] = 111,["156"] = 111,["157"] = 111,["158"] = 113,["159"] = 114,["160"] = 114,["162"] = 115,["163"] = 115,["165"] = 116,["166"] = 117,["167"] = 117,["169"] = 118,["170"] = 118,["172"] = 119,["173"] = 120,["174"] = 120,["176"] = 121,["177"] = 113,["178"] = 127,["179"] = 128,["180"] = 127,["181"] = 128,["182"] = 129,["183"] = 129,["184"] = 129,["185"] = 128,["186"] = 127,["187"] = 128,["189"] = 128,["190"] = 132,["191"] = 133,["192"] = 132,["193"] = 133,["194"] = 134,["195"] = 134,["196"] = 134,["197"] = 135,["198"] = 136,["199"] = 136,["200"] = 136,["201"] = 136,["202"] = 136,["203"] = 136,["204"] = 136,["205"] = 136,["206"] = 135,["207"] = 133,["208"] = 132,["209"] = 133,["211"] = 133,["212"] = 140,["213"] = 141,["214"] = 140,["215"] = 141,["216"] = 142,["217"] = 142,["218"] = 142,["219"] = 141,["220"] = 140,["221"] = 141,["223"] = 141,["224"] = 145,["225"] = 146,["226"] = 145,["227"] = 146,["228"] = 147,["229"] = 147,["230"] = 147,["231"] = 148,["232"] = 149,["233"] = 149,["234"] = 149,["235"] = 149,["236"] = 149,["237"] = 149,["238"] = 149,["239"] = 149,["240"] = 148,["241"] = 146,["242"] = 145,["243"] = 146,["245"] = 146,["246"] = 153,["247"] = 153,["248"] = 153,["250"] = 153,["251"] = 154,["252"] = 155,["253"] = 156,["254"] = 157,["255"] = 158,["256"] = 153,["257"] = 160,["258"] = 161,["259"] = 161,["260"] = 161,["261"] = 161,["262"] = 161,["263"] = 161,["264"] = 161,["265"] = 160,["266"] = 164,["267"] = 165,["268"] = 166,["269"] = 167,["270"] = 168,["271"] = 169,["272"] = 170,["273"] = 171,["274"] = 164,["275"] = 174,["276"] = 174,["277"] = 174,["278"] = 175,["279"] = 175,["280"] = 175,["281"] = 176,["282"] = 176,["283"] = 176,["284"] = 177,["285"] = 177,["286"] = 177,["287"] = 178,["288"] = 178,["289"] = 178,["290"] = 179,["291"] = 179,["292"] = 179,["293"] = 181,["294"] = 182,["295"] = 182,["296"] = 182,["297"] = 182,["298"] = 182,["299"] = 181,["300"] = 189,["301"] = 189,["302"] = 189,["303"] = 191,["304"] = 192,["305"] = 192,["307"] = 193,["308"] = 194,["309"] = 194,["311"] = 195,["312"] = 195,["314"] = 196,["315"] = 191,["316"] = 201,["317"] = 202,["320"] = 203,["323"] = 204,["324"] = 205,["327"] = 206,["330"] = 207,["333"] = 208,["336"] = 210,["337"] = 211,["338"] = 212,["339"] = 213,["340"] = 214,["341"] = 215,["342"] = 215,["343"] = 215,["344"] = 215,["345"] = 216,["346"] = 221,["348"] = 201,["349"] = 226,["350"] = 227,["351"] = 226,["352"] = 227,["353"] = 228,["354"] = 228,["355"] = 228,["356"] = 227,["357"] = 226,["358"] = 227,["360"] = 227,["361"] = 231,["362"] = 232,["363"] = 231,["364"] = 232,["365"] = 233,["366"] = 233,["367"] = 233,["368"] = 234,["369"] = 235,["370"] = 235,["371"] = 235,["372"] = 235,["373"] = 235,["374"] = 235,["375"] = 235,["376"] = 234,["377"] = 232,["378"] = 231,["379"] = 232,["381"] = 232,["382"] = 239,["383"] = 240,["384"] = 239,["385"] = 240,["386"] = 241,["387"] = 241,["388"] = 241,["389"] = 240,["390"] = 239,["391"] = 240,["393"] = 240,["394"] = 244,["395"] = 245,["396"] = 244,["397"] = 245,["398"] = 246,["399"] = 246,["400"] = 246,["401"] = 247,["402"] = 248,["403"] = 248,["404"] = 248,["405"] = 248,["406"] = 248,["407"] = 248,["408"] = 248,["409"] = 247,["410"] = 245,["411"] = 244,["412"] = 245,["414"] = 245,["415"] = 252,["416"] = 253,["417"] = 252,["418"] = 253,["419"] = 254,["420"] = 254,["421"] = 254,["422"] = 253,["423"] = 252,["424"] = 253,["426"] = 253,["427"] = 257,["428"] = 258,["429"] = 257,["430"] = 258,["432"] = 258,["433"] = 259,["434"] = 260,["435"] = 261,["436"] = 262,["437"] = 263,["438"] = 257,["439"] = 265,["440"] = 266,["441"] = 267,["442"] = 268,["443"] = 269,["444"] = 270,["445"] = 271,["446"] = 265,["447"] = 274,["448"] = 274,["449"] = 274,["450"] = 275,["451"] = 275,["452"] = 275,["453"] = 276,["454"] = 276,["455"] = 276,["456"] = 277,["457"] = 277,["458"] = 277,["459"] = 278,["460"] = 278,["461"] = 278,["462"] = 279,["463"] = 279,["464"] = 279,["465"] = 281,["466"] = 282,["467"] = 282,["468"] = 282,["469"] = 282,["470"] = 282,["471"] = 282,["472"] = 282,["473"] = 281,["474"] = 291,["475"] = 291,["476"] = 291,["477"] = 292,["478"] = 292,["479"] = 292,["480"] = 293,["481"] = 293,["482"] = 293,["483"] = 294,["484"] = 294,["485"] = 294,["486"] = 296,["487"] = 297,["490"] = 298,["491"] = 299,["494"] = 300,["497"] = 301,["500"] = 302,["501"] = 303,["503"] = 305,["504"] = 305,["505"] = 305,["506"] = 305,["507"] = 305,["508"] = 305,["509"] = 296,["510"] = 258,["511"] = 257,["512"] = 258,["514"] = 258,["515"] = 311,["516"] = 312,["517"] = 311,["518"] = 312,["520"] = 312,["521"] = 313,["522"] = 311,["523"] = 315,["524"] = 316,["525"] = 316,["526"] = 316,["527"] = 316,["528"] = 316,["529"] = 316,["530"] = 317,["531"] = 315,["532"] = 320,["533"] = 320,["534"] = 320,["535"] = 321,["536"] = 321,["537"] = 321,["538"] = 322,["539"] = 322,["540"] = 322,["541"] = 323,["542"] = 323,["543"] = 323,["544"] = 324,["545"] = 324,["546"] = 324,["547"] = 325,["548"] = 325,["549"] = 325,["550"] = 326,["551"] = 326,["552"] = 326,["553"] = 327,["554"] = 327,["555"] = 327,["556"] = 312,["557"] = 311,["558"] = 312,["560"] = 312,["561"] = 330,["562"] = 331,["563"] = 330,["564"] = 331,["565"] = 332,["566"] = 332,["567"] = 332,["568"] = 331,["569"] = 330,["570"] = 331,["572"] = 331,["573"] = 335,["574"] = 336,["575"] = 335,["576"] = 336,["578"] = 336,["579"] = 342,["580"] = 343,["581"] = 344,["582"] = 345,["583"] = 346,["584"] = 347,["585"] = 348,["586"] = 349,["587"] = 350,["588"] = 351,["589"] = 335,["590"] = 337,["591"] = 337,["592"] = 337,["593"] = 338,["594"] = 338,["595"] = 338,["596"] = 339,["597"] = 339,["598"] = 339,["599"] = 340,["600"] = 340,["601"] = 340,["602"] = 353,["603"] = 354,["604"] = 355,["605"] = 356,["606"] = 357,["607"] = 358,["608"] = 359,["609"] = 360,["610"] = 361,["611"] = 362,["612"] = 363,["613"] = 364,["614"] = 353,["615"] = 367,["616"] = 367,["617"] = 367,["618"] = 368,["619"] = 368,["620"] = 368,["621"] = 370,["622"] = 371,["623"] = 371,["624"] = 371,["625"] = 371,["626"] = 371,["627"] = 371,["628"] = 371,["629"] = 371,["630"] = 371,["631"] = 371,["632"] = 370,["633"] = 383,["634"] = 383,["635"] = 383,["636"] = 384,["637"] = 384,["638"] = 384,["639"] = 385,["640"] = 385,["641"] = 385,["642"] = 386,["643"] = 386,["644"] = 386,["645"] = 387,["646"] = 387,["647"] = 387,["648"] = 388,["649"] = 388,["650"] = 388,["651"] = 390,["652"] = 391,["653"] = 391,["655"] = 392,["656"] = 393,["657"] = 393,["659"] = 394,["660"] = 395,["662"] = 397,["663"] = 397,["665"] = 398,["666"] = 390,["667"] = 401,["668"] = 402,["671"] = 403,["672"] = 404,["675"] = 407,["678"] = 408,["681"] = 409,["682"] = 410,["685"] = 412,["686"] = 412,["687"] = 412,["688"] = 412,["689"] = 412,["690"] = 412,["691"] = 412,["692"] = 412,["693"] = 412,["694"] = 412,["695"] = 401,["696"] = 336,["697"] = 335,["698"] = 336,["700"] = 336});
local ____exports = {}
local ____dota_ts_adapter = require("lib.dota_ts_adapter")
local BaseItem = ____dota_ts_adapter.BaseItem
local BaseModifier = ____dota_ts_adapter.BaseModifier
local dotaModifierFunction = ____dota_ts_adapter.dotaModifierFunction
local registerItem = ____dota_ts_adapter.registerItem
local registerModifier = ____dota_ts_adapter.registerModifier
local ____item_helpers = require("items.item_helpers")
local isHeroOrBoss = ____item_helpers.isHeroOrBoss
local isValidUnit = ____item_helpers.isValidUnit
local SCRIPT_PATH = "items/weapons/evo_simple_weapons"
LinkLuaModifier("modifier_evo_no_crit", SCRIPT_PATH, 0)
LinkLuaModifier("modifier_evo_armor_plate", SCRIPT_PATH, 0)
LinkLuaModifier("modifier_evo_advanced_armor_plate", SCRIPT_PATH, 0)
LinkLuaModifier("modifier_evo_blood_scythe", SCRIPT_PATH, 0)
LinkLuaModifier("modifier_evo_bloodsucker", SCRIPT_PATH, 0)
LinkLuaModifier("modifier_evo_armorbreaker", SCRIPT_PATH, 0)
LinkLuaModifier("modifier_evo_armorbreaker_rend", SCRIPT_PATH, 0)
LinkLuaModifier("modifier_evo_battle_wrath", SCRIPT_PATH, 0)
local function getAbilitySpecialOr(self, ability, key, fallback)
    if not ability or ability:IsNull() then
        return fallback
    end
    local value = ability:GetSpecialValueFor(key)
    return value ~= 0 and value or fallback
end
____exports.modifier_evo_no_crit = __TS__Class()
local modifier_evo_no_crit = ____exports.modifier_evo_no_crit
modifier_evo_no_crit.name = "modifier_evo_no_crit"
__TS__ClassExtends(modifier_evo_no_crit, BaseModifier)
function modifier_evo_no_crit.prototype.IsHidden(self)
    return true
end
function modifier_evo_no_crit.prototype.IsDebuff(self)
    return false
end
function modifier_evo_no_crit.prototype.IsPurgable(self)
    return false
end
function modifier_evo_no_crit.prototype.RemoveOnDeath(self)
    return false
end
modifier_evo_no_crit = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_no_crit")},
    modifier_evo_no_crit
)
____exports.modifier_evo_no_crit = modifier_evo_no_crit
local ArmorPlateModifierBase = __TS__Class()
ArmorPlateModifierBase.name = "ArmorPlateModifierBase"
__TS__ClassExtends(ArmorPlateModifierBase, BaseModifier)
function ArmorPlateModifierBase.prototype.____constructor(self, ...)
    BaseModifier.prototype.____constructor(self, ...)
    self.bonusHealth = 0
    self.bonusHealthRegen = 0
    self.bonusArmor = 0
    self.blockChance = 0
    self.blockMelee = 0
    self.blockRanged = 0
end
function ArmorPlateModifierBase.prototype.getDefaults(self)
    return {
        bonusHealth = 250,
        bonusHealthRegen = 5,
        bonusArmor = 8,
        blockChance = 60,
        blockMelee = 60,
        blockRanged = 30
    }
end
function ArmorPlateModifierBase.prototype.loadValues(self)
    local d = self:getDefaults()
    local a = self:GetAbility()
    self.bonusHealth = getAbilitySpecialOr(nil, a, "bonus_health", d.bonusHealth)
    self.bonusHealthRegen = getAbilitySpecialOr(nil, a, "bonus_health_regen", d.bonusHealthRegen)
    self.bonusArmor = getAbilitySpecialOr(nil, a, "bonus_armor", d.bonusArmor)
    self.blockChance = getAbilitySpecialOr(nil, a, "block_chance", d.blockChance)
    self.blockMelee = getAbilitySpecialOr(nil, a, "block_damage_melee", d.blockMelee)
    self.blockRanged = getAbilitySpecialOr(nil, a, "block_damage_ranged", d.blockRanged)
end
function ArmorPlateModifierBase.prototype.IsHidden(self)
    return true
end
function ArmorPlateModifierBase.prototype.IsPurgable(self)
    return false
end
function ArmorPlateModifierBase.prototype.RemoveOnDeath(self)
    return false
end
function ArmorPlateModifierBase.prototype.GetAttributes(self)
    return 2
end
function ArmorPlateModifierBase.prototype.OnCreated(self, _params)
    self:loadValues()
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if isValidUnit(nil, parent) and not parent:HasModifier("modifier_evo_no_crit") then
        parent:AddNewModifier(
            parent,
            self:GetAbility(),
            "modifier_evo_no_crit",
            {}
        )
    end
end
function ArmorPlateModifierBase.prototype.OnRefresh(self, params)
    self:OnCreated(params)
end
function ArmorPlateModifierBase.prototype.OnDestroy(self)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) then
        return
    end
    local ____array_0 = __TS__SparseArrayNew(unpack(parent:FindAllModifiersByName("modifier_evo_armor_plate")))
    __TS__SparseArrayPush(
        ____array_0,
        unpack(parent:FindAllModifiersByName("modifier_evo_advanced_armor_plate"))
    )
    local remaining = __TS__ArrayFilter(
        {__TS__SparseArraySpread(____array_0)},
        function(____, mod) return mod ~= self end
    )
    if #remaining == 0 then
        parent:RemoveModifierByName("modifier_evo_no_crit")
    end
end
function ArmorPlateModifierBase.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_HEALTH_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_PHYSICAL_CONSTANT_BLOCK")
    }
end
function ArmorPlateModifierBase.prototype.GetModifierHealthBonus(self)
    return self.bonusHealth or self:getDefaults().bonusHealth
end
function ArmorPlateModifierBase.prototype.GetModifierConstantHealthRegen(self)
    return self.bonusHealthRegen or self:getDefaults().bonusHealthRegen
end
function ArmorPlateModifierBase.prototype.GetModifierPhysicalArmorBonus(self)
    return self.bonusArmor or self:getDefaults().bonusArmor
end
function ArmorPlateModifierBase.prototype.GetModifierPhysical_ConstantBlock(self, params)
    if not IsServer() then
        return 0
    end
    if bit.band(params.damage_flags, 16) ~= 0 then
        return 0
    end
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) or params.target ~= parent then
        return 0
    end
    if params.damage_category ~= 1 then
        return 0
    end
    local chance = self.blockChance or self:getDefaults().blockChance
    if not RollPercentage(chance) then
        return 0
    end
    return parent:IsRangedAttacker() and (self.blockRanged or self:getDefaults().blockRanged) or (self.blockMelee or self:getDefaults().blockMelee)
end
____exports.item_evo_armor_plate = __TS__Class()
local item_evo_armor_plate = ____exports.item_evo_armor_plate
item_evo_armor_plate.name = "item_evo_armor_plate"
__TS__ClassExtends(item_evo_armor_plate, BaseItem)
function item_evo_armor_plate.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_armor_plate"
end
item_evo_armor_plate = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_armor_plate")},
    item_evo_armor_plate
)
____exports.item_evo_armor_plate = item_evo_armor_plate
____exports.modifier_evo_armor_plate = __TS__Class()
local modifier_evo_armor_plate = ____exports.modifier_evo_armor_plate
modifier_evo_armor_plate.name = "modifier_evo_armor_plate"
__TS__ClassExtends(modifier_evo_armor_plate, ArmorPlateModifierBase)
function modifier_evo_armor_plate.prototype.IsHidden(self)
    return true
end
function modifier_evo_armor_plate.prototype.getDefaults(self)
    return {
        bonusHealth = 250,
        bonusHealthRegen = 5,
        bonusArmor = 8,
        blockChance = 60,
        blockMelee = 60,
        blockRanged = 30
    }
end
modifier_evo_armor_plate = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_armor_plate")},
    modifier_evo_armor_plate
)
____exports.modifier_evo_armor_plate = modifier_evo_armor_plate
____exports.item_evo_advanced_armor_plate = __TS__Class()
local item_evo_advanced_armor_plate = ____exports.item_evo_advanced_armor_plate
item_evo_advanced_armor_plate.name = "item_evo_advanced_armor_plate"
__TS__ClassExtends(item_evo_advanced_armor_plate, BaseItem)
function item_evo_advanced_armor_plate.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_advanced_armor_plate"
end
item_evo_advanced_armor_plate = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_advanced_armor_plate")},
    item_evo_advanced_armor_plate
)
____exports.item_evo_advanced_armor_plate = item_evo_advanced_armor_plate
____exports.modifier_evo_advanced_armor_plate = __TS__Class()
local modifier_evo_advanced_armor_plate = ____exports.modifier_evo_advanced_armor_plate
modifier_evo_advanced_armor_plate.name = "modifier_evo_advanced_armor_plate"
__TS__ClassExtends(modifier_evo_advanced_armor_plate, ArmorPlateModifierBase)
function modifier_evo_advanced_armor_plate.prototype.IsHidden(self)
    return true
end
function modifier_evo_advanced_armor_plate.prototype.getDefaults(self)
    return {
        bonusHealth = 300,
        bonusHealthRegen = 7,
        bonusArmor = 14,
        blockChance = 70,
        blockMelee = 80,
        blockRanged = 40
    }
end
modifier_evo_advanced_armor_plate = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_advanced_armor_plate")},
    modifier_evo_advanced_armor_plate
)
____exports.modifier_evo_advanced_armor_plate = modifier_evo_advanced_armor_plate
local BloodLifestealCritModifierBase = __TS__Class()
BloodLifestealCritModifierBase.name = "BloodLifestealCritModifierBase"
__TS__ClassExtends(BloodLifestealCritModifierBase, BaseModifier)
function BloodLifestealCritModifierBase.prototype.____constructor(self, ...)
    BaseModifier.prototype.____constructor(self, ...)
    self.bonusDamage = 0
    self.lifestealPct = 0
    self.lifestealCreepsPct = 0
    self.critChance = 0
    self.critDamage = 0
end
function BloodLifestealCritModifierBase.prototype.getDefaults(self)
    return {
        bonusDamage = 36,
        lifestealPct = 18,
        lifestealCreepsPct = 50,
        critChance = 30,
        critDamage = 160
    }
end
function BloodLifestealCritModifierBase.prototype.loadValues(self)
    local d = self:getDefaults()
    local a = self:GetAbility()
    self.bonusDamage = getAbilitySpecialOr(nil, a, "bonus_damage", d.bonusDamage)
    self.lifestealPct = getAbilitySpecialOr(nil, a, "lifesteal_pct", d.lifestealPct)
    self.lifestealCreepsPct = getAbilitySpecialOr(nil, a, "lifesteal_creeps_pct", d.lifestealCreepsPct)
    self.critChance = getAbilitySpecialOr(nil, a, "crit_chance", d.critChance)
    self.critDamage = getAbilitySpecialOr(nil, a, "crit_damage", d.critDamage)
end
function BloodLifestealCritModifierBase.prototype.IsHidden(self)
    return true
end
function BloodLifestealCritModifierBase.prototype.IsPurgable(self)
    return false
end
function BloodLifestealCritModifierBase.prototype.RemoveOnDeath(self)
    return false
end
function BloodLifestealCritModifierBase.prototype.GetAttributes(self)
    return 2
end
function BloodLifestealCritModifierBase.prototype.OnCreated(self, _params)
    self:loadValues()
end
function BloodLifestealCritModifierBase.prototype.OnRefresh(self, _params)
    self:loadValues()
end
function BloodLifestealCritModifierBase.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_PREATTACK_CRITICALSTRIKE"),
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_TAKEDAMAGE")
    }
end
function BloodLifestealCritModifierBase.prototype.GetModifierPreAttack_BonusDamage(self)
    return self.bonusDamage or self:getDefaults().bonusDamage
end
function BloodLifestealCritModifierBase.prototype.GetModifierPreAttack_CriticalStrike(self, params)
    if not IsServer() then
        return 0
    end
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) or params.attacker ~= parent then
        return 0
    end
    if not isValidUnit(nil, params.target) or params.target:IsBuilding() or params.target:IsOther() then
        return 0
    end
    return RollPercentage(self.critChance or self:getDefaults().critChance) and (self.critDamage or self:getDefaults().critDamage) or 0
end
function BloodLifestealCritModifierBase.prototype.OnTakeDamage(self, params)
    if not IsServer() then
        return
    end
    if bit.band(params.damage_flags, 16) ~= 0 then
        return
    end
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) or params.attacker ~= parent then
        return
    end
    if params.damage_category ~= 1 then
        return
    end
    if not isValidUnit(nil, params.unit) or params.unit:IsBuilding() or params.unit:IsOther() then
        return
    end
    if params.damage <= 0 then
        return
    end
    local basePct = self.lifestealPct or self:getDefaults().lifestealPct
    local creepScale = (self.lifestealCreepsPct or self:getDefaults().lifestealCreepsPct) / 100
    local isCreep = params.unit:IsCreep() and not isHeroOrBoss(nil, params.unit)
    local heal = params.damage * ((isCreep and basePct * creepScale or basePct) / 100)
    if heal > 0 then
        parent:Heal(
            heal,
            self:GetAbility()
        )
        local fx = ParticleManager:CreateParticle("particles/generic_gameplay/generic_lifesteal.vpcf", 1, parent)
        ParticleManager:ReleaseParticleIndex(fx)
    end
end
____exports.item_evo_blood_scythe = __TS__Class()
local item_evo_blood_scythe = ____exports.item_evo_blood_scythe
item_evo_blood_scythe.name = "item_evo_blood_scythe"
__TS__ClassExtends(item_evo_blood_scythe, BaseItem)
function item_evo_blood_scythe.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_blood_scythe"
end
item_evo_blood_scythe = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_blood_scythe")},
    item_evo_blood_scythe
)
____exports.item_evo_blood_scythe = item_evo_blood_scythe
____exports.modifier_evo_blood_scythe = __TS__Class()
local modifier_evo_blood_scythe = ____exports.modifier_evo_blood_scythe
modifier_evo_blood_scythe.name = "modifier_evo_blood_scythe"
__TS__ClassExtends(modifier_evo_blood_scythe, BloodLifestealCritModifierBase)
function modifier_evo_blood_scythe.prototype.IsHidden(self)
    return true
end
function modifier_evo_blood_scythe.prototype.getDefaults(self)
    return {
        bonusDamage = 36,
        lifestealPct = 18,
        lifestealCreepsPct = 50,
        critChance = 30,
        critDamage = 160
    }
end
modifier_evo_blood_scythe = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_blood_scythe")},
    modifier_evo_blood_scythe
)
____exports.modifier_evo_blood_scythe = modifier_evo_blood_scythe
____exports.item_evo_bloodsucker = __TS__Class()
local item_evo_bloodsucker = ____exports.item_evo_bloodsucker
item_evo_bloodsucker.name = "item_evo_bloodsucker"
__TS__ClassExtends(item_evo_bloodsucker, BaseItem)
function item_evo_bloodsucker.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_bloodsucker"
end
item_evo_bloodsucker = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_bloodsucker")},
    item_evo_bloodsucker
)
____exports.item_evo_bloodsucker = item_evo_bloodsucker
____exports.modifier_evo_bloodsucker = __TS__Class()
local modifier_evo_bloodsucker = ____exports.modifier_evo_bloodsucker
modifier_evo_bloodsucker.name = "modifier_evo_bloodsucker"
__TS__ClassExtends(modifier_evo_bloodsucker, BloodLifestealCritModifierBase)
function modifier_evo_bloodsucker.prototype.IsHidden(self)
    return true
end
function modifier_evo_bloodsucker.prototype.getDefaults(self)
    return {
        bonusDamage = 80,
        lifestealPct = 22,
        lifestealCreepsPct = 50,
        critChance = 30,
        critDamage = 200
    }
end
modifier_evo_bloodsucker = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_bloodsucker")},
    modifier_evo_bloodsucker
)
____exports.modifier_evo_bloodsucker = modifier_evo_bloodsucker
____exports.item_evo_armorbreaker = __TS__Class()
local item_evo_armorbreaker = ____exports.item_evo_armorbreaker
item_evo_armorbreaker.name = "item_evo_armorbreaker"
__TS__ClassExtends(item_evo_armorbreaker, BaseItem)
function item_evo_armorbreaker.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_armorbreaker"
end
item_evo_armorbreaker = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_armorbreaker")},
    item_evo_armorbreaker
)
____exports.item_evo_armorbreaker = item_evo_armorbreaker
____exports.modifier_evo_armorbreaker = __TS__Class()
local modifier_evo_armorbreaker = ____exports.modifier_evo_armorbreaker
modifier_evo_armorbreaker.name = "modifier_evo_armorbreaker"
__TS__ClassExtends(modifier_evo_armorbreaker, BaseModifier)
function modifier_evo_armorbreaker.prototype.____constructor(self, ...)
    BaseModifier.prototype.____constructor(self, ...)
    self.bonusAgility = 16
    self.bonusDamage = 22
    self.bonusAttackSpeed = 15
    self.bonusMoveSpeedPct = 8
    self.rendDuration = 5
end
function modifier_evo_armorbreaker.prototype.loadValues(self)
    local a = self:GetAbility()
    self.bonusAgility = getAbilitySpecialOr(nil, a, "bonus_agility", 16)
    self.bonusDamage = getAbilitySpecialOr(nil, a, "bonus_damage", 22)
    self.bonusAttackSpeed = getAbilitySpecialOr(nil, a, "bonus_attack_speed", 15)
    self.bonusMoveSpeedPct = getAbilitySpecialOr(nil, a, "bonus_movement_speed_pct", 8)
    self.rendDuration = getAbilitySpecialOr(nil, a, "rend_duration", 5)
end
function modifier_evo_armorbreaker.prototype.IsHidden(self)
    return true
end
function modifier_evo_armorbreaker.prototype.IsPurgable(self)
    return false
end
function modifier_evo_armorbreaker.prototype.RemoveOnDeath(self)
    return false
end
function modifier_evo_armorbreaker.prototype.GetAttributes(self)
    return 2
end
function modifier_evo_armorbreaker.prototype.OnCreated(self, _params)
    self:loadValues()
end
function modifier_evo_armorbreaker.prototype.OnRefresh(self, _params)
    self:loadValues()
end
function modifier_evo_armorbreaker.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MOVESPEED_PERCENTAGE"),
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_ATTACK_LANDED")
    }
end
function modifier_evo_armorbreaker.prototype.GetModifierBonusStats_Agility(self)
    return self.bonusAgility or 16
end
function modifier_evo_armorbreaker.prototype.GetModifierPreAttack_BonusDamage(self)
    return self.bonusDamage or 22
end
function modifier_evo_armorbreaker.prototype.GetModifierAttackSpeedBonus_Constant(self)
    return self.bonusAttackSpeed or 15
end
function modifier_evo_armorbreaker.prototype.GetModifierMoveSpeedPercentage(self)
    return self.bonusMoveSpeedPct or 8
end
function modifier_evo_armorbreaker.prototype.OnAttackLanded(self, params)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) or params.attacker ~= parent then
        return
    end
    if not isValidUnit(nil, params.target) or params.target:IsBuilding() or params.target:IsOther() then
        return
    end
    if params.target:HasModifier("modifier_desolator_buff") then
        return
    end
    if params.target:HasModifier("modifier_blight_stone_buff") then
        params.target:RemoveModifierByName("modifier_blight_stone_buff")
    end
    params.target:AddNewModifier(
        parent,
        self:GetAbility(),
        "modifier_evo_armorbreaker_rend",
        {duration = self.rendDuration or 5}
    )
end
modifier_evo_armorbreaker = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_armorbreaker")},
    modifier_evo_armorbreaker
)
____exports.modifier_evo_armorbreaker = modifier_evo_armorbreaker
____exports.modifier_evo_armorbreaker_rend = __TS__Class()
local modifier_evo_armorbreaker_rend = ____exports.modifier_evo_armorbreaker_rend
modifier_evo_armorbreaker_rend.name = "modifier_evo_armorbreaker_rend"
__TS__ClassExtends(modifier_evo_armorbreaker_rend, BaseModifier)
function modifier_evo_armorbreaker_rend.prototype.____constructor(self, ...)
    BaseModifier.prototype.____constructor(self, ...)
    self.armorReduction = -5
end
function modifier_evo_armorbreaker_rend.prototype.loadValues(self)
    local reduction = getAbilitySpecialOr(
        nil,
        self:GetAbility(),
        "rend_armor",
        -5
    )
    self.armorReduction = reduction > 0 and -reduction or reduction
end
function modifier_evo_armorbreaker_rend.prototype.IsHidden(self)
    return false
end
function modifier_evo_armorbreaker_rend.prototype.IsDebuff(self)
    return true
end
function modifier_evo_armorbreaker_rend.prototype.IsPurgable(self)
    return true
end
function modifier_evo_armorbreaker_rend.prototype.GetTexture(self)
    return "item_armorbraker"
end
function modifier_evo_armorbreaker_rend.prototype.OnCreated(self, _params)
    self:loadValues()
end
function modifier_evo_armorbreaker_rend.prototype.OnRefresh(self, _params)
    self:loadValues()
end
function modifier_evo_armorbreaker_rend.prototype.DeclareFunctions(self)
    return {dotaModifierFunction(nil, "MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS")}
end
function modifier_evo_armorbreaker_rend.prototype.GetModifierPhysicalArmorBonus(self)
    return self.armorReduction or -5
end
modifier_evo_armorbreaker_rend = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_armorbreaker_rend")},
    modifier_evo_armorbreaker_rend
)
____exports.modifier_evo_armorbreaker_rend = modifier_evo_armorbreaker_rend
____exports.item_evo_battle_wrath = __TS__Class()
local item_evo_battle_wrath = ____exports.item_evo_battle_wrath
item_evo_battle_wrath.name = "item_evo_battle_wrath"
__TS__ClassExtends(item_evo_battle_wrath, BaseItem)
function item_evo_battle_wrath.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_battle_wrath"
end
item_evo_battle_wrath = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_battle_wrath")},
    item_evo_battle_wrath
)
____exports.item_evo_battle_wrath = item_evo_battle_wrath
____exports.modifier_evo_battle_wrath = __TS__Class()
local modifier_evo_battle_wrath = ____exports.modifier_evo_battle_wrath
modifier_evo_battle_wrath.name = "modifier_evo_battle_wrath"
__TS__ClassExtends(modifier_evo_battle_wrath, BaseModifier)
function modifier_evo_battle_wrath.prototype.____constructor(self, ...)
    BaseModifier.prototype.____constructor(self, ...)
    self.bonusDamage = 75
    self.bonusAllStats = 15
    self.bonusHealthRegen = 9
    self.bonusManaRegen = 4
    self.quellMelee = 12
    self.quellRanged = 4
    self.cleavePct = 70
    self.cleaveStartWidth = 150
    self.cleaveEndWidth = 360
    self.cleaveDistance = 650
end
function modifier_evo_battle_wrath.prototype.IsHidden(self)
    return true
end
function modifier_evo_battle_wrath.prototype.IsPurgable(self)
    return false
end
function modifier_evo_battle_wrath.prototype.RemoveOnDeath(self)
    return false
end
function modifier_evo_battle_wrath.prototype.GetAttributes(self)
    return 2
end
function modifier_evo_battle_wrath.prototype.loadValues(self)
    local a = self:GetAbility()
    self.bonusDamage = getAbilitySpecialOr(nil, a, "bonus_damage", 75)
    self.bonusAllStats = getAbilitySpecialOr(nil, a, "bonus_all_stats", 15)
    self.bonusHealthRegen = getAbilitySpecialOr(nil, a, "bonus_health_regen", 9)
    self.bonusManaRegen = getAbilitySpecialOr(nil, a, "bonus_mana_regen", 4)
    self.quellMelee = getAbilitySpecialOr(nil, a, "quelling_bonus", 12)
    self.quellRanged = getAbilitySpecialOr(nil, a, "quelling_bonus_ranged", 4)
    self.cleavePct = getAbilitySpecialOr(nil, a, "cleave_damage_percent", 70)
    self.cleaveStartWidth = getAbilitySpecialOr(nil, a, "cleave_starting_width", 150)
    self.cleaveEndWidth = getAbilitySpecialOr(nil, a, "cleave_ending_width", 360)
    self.cleaveDistance = getAbilitySpecialOr(nil, a, "cleave_distance", 650)
end
function modifier_evo_battle_wrath.prototype.OnCreated(self, _params)
    self:loadValues()
end
function modifier_evo_battle_wrath.prototype.OnRefresh(self, _params)
    self:loadValues()
end
function modifier_evo_battle_wrath.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MANA_REGEN_CONSTANT"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_PROCATTACK_BONUS_DAMAGE_PHYSICAL"),
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_ATTACK_LANDED")
    }
end
function modifier_evo_battle_wrath.prototype.GetModifierPreAttack_BonusDamage(self)
    return self.bonusDamage or 75
end
function modifier_evo_battle_wrath.prototype.GetModifierBonusStats_Strength(self)
    return self.bonusAllStats or 15
end
function modifier_evo_battle_wrath.prototype.GetModifierBonusStats_Agility(self)
    return self.bonusAllStats or 15
end
function modifier_evo_battle_wrath.prototype.GetModifierBonusStats_Intellect(self)
    return self.bonusAllStats or 15
end
function modifier_evo_battle_wrath.prototype.GetModifierConstantHealthRegen(self)
    return self.bonusHealthRegen or 9
end
function modifier_evo_battle_wrath.prototype.GetModifierConstantManaRegen(self)
    return self.bonusManaRegen or 4
end
function modifier_evo_battle_wrath.prototype.GetModifierProcAttack_BonusDamage_Physical(self, params)
    if not IsServer() then
        return 0
    end
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) or params.attacker ~= parent or parent:IsIllusion() then
        return 0
    end
    if not isValidUnit(nil, params.target) or params.target:IsBuilding() or params.target:IsOther() or params.target:IsHero() then
        return 0
    end
    if params.target:GetTeamNumber() == parent:GetTeamNumber() then
        return 0
    end
    return parent:IsRangedAttacker() and (self.quellRanged or 4) or (self.quellMelee or 12)
end
function modifier_evo_battle_wrath.prototype.OnAttackLanded(self, params)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) or params.attacker ~= parent or parent:IsIllusion() or parent:IsRangedAttacker() then
        return
    end
    if not isValidUnit(nil, params.target) or params.target:IsBuilding() or params.target:IsOther() then
        return
    end
    if params.target:GetTeamNumber() == parent:GetTeamNumber() then
        return
    end
    local rawDamage = params.original_damage > 0 and params.original_damage or params.damage
    if rawDamage <= 0 then
        return
    end
    DoCleaveAttack(
        parent,
        params.target,
        self:GetAbility(),
        rawDamage * ((self.cleavePct or 70) / 100),
        self.cleaveStartWidth or 150,
        self.cleaveEndWidth or 360,
        self.cleaveDistance or 650,
        "particles/items_fx/battlefury_cleave.vpcf"
    )
end
modifier_evo_battle_wrath = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_battle_wrath")},
    modifier_evo_battle_wrath
)
____exports.modifier_evo_battle_wrath = modifier_evo_battle_wrath
return ____exports
