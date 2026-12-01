local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local __TS__ClassExtends = ____lualib.__TS__ClassExtends
local __TS__DecorateLegacy = ____lualib.__TS__DecorateLegacy
local __TS__SparseArrayNew = ____lualib.__TS__SparseArrayNew
local __TS__SparseArrayPush = ____lualib.__TS__SparseArrayPush
local __TS__SparseArraySpread = ____lualib.__TS__SparseArraySpread
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["11"] = 1,["12"] = 1,["13"] = 1,["14"] = 1,["15"] = 1,["16"] = 2,["17"] = 3,["18"] = 4,["19"] = 5,["20"] = 6,["21"] = 7,["22"] = 8,["23"] = 11,["24"] = 13,["25"] = 13,["26"] = 13,["27"] = 13,["28"] = 13,["29"] = 13,["30"] = 13,["31"] = 13,["32"] = 13,["33"] = 13,["34"] = 24,["35"] = 25,["37"] = 28,["38"] = 29,["39"] = 29,["41"] = 30,["42"] = 31,["43"] = 28,["44"] = 34,["45"] = 35,["46"] = 34,["47"] = 35,["48"] = 36,["49"] = 36,["50"] = 36,["51"] = 35,["52"] = 34,["53"] = 35,["55"] = 35,["56"] = 39,["57"] = 40,["58"] = 39,["59"] = 40,["60"] = 40,["61"] = 39,["62"] = 40,["64"] = 40,["65"] = 42,["66"] = 43,["67"] = 42,["68"] = 43,["69"] = 44,["70"] = 44,["71"] = 44,["72"] = 45,["73"] = 45,["74"] = 45,["75"] = 46,["76"] = 46,["77"] = 46,["78"] = 47,["79"] = 48,["82"] = 49,["83"] = 50,["84"] = 47,["85"] = 52,["86"] = 52,["87"] = 52,["88"] = 53,["89"] = 54,["92"] = 55,["93"] = 56,["94"] = 57,["97"] = 58,["98"] = 59,["101"] = 62,["102"] = 63,["103"] = 64,["104"] = 65,["107"] = 68,["109"] = 53,["110"] = 71,["111"] = 72,["114"] = 73,["115"] = 74,["116"] = 75,["118"] = 71,["119"] = 43,["120"] = 42,["121"] = 43,["123"] = 43,["124"] = 80,["125"] = 81,["126"] = 80,["127"] = 81,["129"] = 81,["130"] = 82,["131"] = 83,["132"] = 84,["133"] = 85,["134"] = 86,["135"] = 80,["136"] = 88,["137"] = 88,["138"] = 88,["139"] = 89,["140"] = 89,["141"] = 89,["142"] = 90,["143"] = 90,["144"] = 90,["145"] = 91,["146"] = 91,["147"] = 91,["148"] = 92,["149"] = 93,["150"] = 94,["151"] = 95,["152"] = 96,["153"] = 97,["154"] = 98,["155"] = 99,["156"] = 100,["159"] = 101,["160"] = 102,["161"] = 92,["162"] = 104,["163"] = 104,["164"] = 104,["165"] = 105,["166"] = 106,["169"] = 107,["170"] = 108,["173"] = 109,["174"] = 110,["175"] = 111,["176"] = 112,["177"] = 113,["179"] = 105,["180"] = 116,["181"] = 116,["182"] = 116,["183"] = 117,["184"] = 117,["185"] = 117,["186"] = 118,["187"] = 119,["188"] = 118,["189"] = 126,["190"] = 126,["191"] = 126,["192"] = 127,["193"] = 127,["194"] = 127,["195"] = 128,["196"] = 128,["197"] = 128,["198"] = 129,["199"] = 129,["200"] = 129,["201"] = 81,["202"] = 80,["203"] = 81,["205"] = 81,["206"] = 132,["207"] = 133,["208"] = 132,["209"] = 133,["210"] = 134,["211"] = 135,["214"] = 136,["215"] = 137,["218"] = 138,["219"] = 139,["220"] = 140,["221"] = 134,["222"] = 133,["223"] = 132,["224"] = 133,["226"] = 133,["227"] = 144,["228"] = 145,["229"] = 144,["230"] = 145,["231"] = 145,["232"] = 144,["233"] = 145,["235"] = 145,["236"] = 147,["237"] = 148,["238"] = 147,["239"] = 148,["241"] = 148,["242"] = 149,["243"] = 150,["244"] = 151,["245"] = 152,["246"] = 153,["247"] = 154,["248"] = 147,["249"] = 156,["250"] = 156,["251"] = 156,["252"] = 157,["253"] = 157,["254"] = 157,["255"] = 158,["256"] = 158,["257"] = 158,["258"] = 159,["259"] = 159,["260"] = 159,["261"] = 160,["262"] = 160,["263"] = 160,["264"] = 161,["265"] = 161,["266"] = 161,["267"] = 162,["268"] = 163,["269"] = 164,["270"] = 165,["271"] = 166,["272"] = 167,["273"] = 168,["274"] = 169,["275"] = 170,["276"] = 171,["279"] = 172,["280"] = 172,["281"] = 172,["282"] = 172,["283"] = 173,["284"] = 174,["285"] = 162,["286"] = 176,["287"] = 176,["288"] = 176,["289"] = 177,["290"] = 178,["293"] = 179,["294"] = 180,["295"] = 181,["296"] = 182,["297"] = 183,["298"] = 184,["300"] = 186,["301"] = 187,["302"] = 188,["304"] = 177,["305"] = 191,["306"] = 191,["307"] = 191,["308"] = 192,["309"] = 192,["310"] = 192,["311"] = 193,["312"] = 193,["313"] = 193,["314"] = 194,["315"] = 195,["316"] = 194,["317"] = 201,["318"] = 201,["319"] = 201,["320"] = 202,["321"] = 202,["322"] = 202,["323"] = 203,["324"] = 203,["325"] = 203,["326"] = 148,["327"] = 147,["328"] = 148,["330"] = 148,["331"] = 206,["332"] = 207,["333"] = 206,["334"] = 207,["335"] = 208,["336"] = 208,["337"] = 208,["338"] = 209,["339"] = 210,["342"] = 211,["343"] = 212,["346"] = 214,["347"] = 215,["348"] = 216,["349"] = 217,["350"] = 218,["351"] = 219,["352"] = 220,["353"] = 221,["354"] = 222,["355"] = 224,["356"] = 225,["357"] = 230,["358"] = 231,["359"] = 231,["360"] = 231,["361"] = 231,["362"] = 231,["363"] = 232,["364"] = 234,["365"] = 236,["366"] = 236,["367"] = 236,["368"] = 236,["369"] = 236,["370"] = 236,["371"] = 236,["372"] = 236,["373"] = 236,["374"] = 236,["375"] = 236,["376"] = 247,["378"] = 248,["379"] = 248,["381"] = 249,["382"] = 250,["383"] = 251,["384"] = 251,["385"] = 251,["386"] = 251,["387"] = 251,["388"] = 251,["389"] = 251,["391"] = 253,["392"] = 254,["393"] = 255,["398"] = 209,["399"] = 207,["400"] = 206,["401"] = 207,["403"] = 207,["404"] = 261,["405"] = 262,["406"] = 261,["407"] = 262,["408"] = 262,["409"] = 261,["410"] = 262,["412"] = 262,["413"] = 264,["414"] = 265,["415"] = 264,["416"] = 265,["418"] = 265,["419"] = 266,["420"] = 264,["421"] = 268,["422"] = 268,["423"] = 268,["424"] = 269,["425"] = 269,["426"] = 269,["427"] = 270,["428"] = 270,["429"] = 270,["430"] = 271,["431"] = 271,["432"] = 271,["433"] = 272,["434"] = 273,["435"] = 273,["436"] = 273,["437"] = 273,["438"] = 273,["439"] = 273,["440"] = 272,["441"] = 275,["442"] = 275,["443"] = 275,["444"] = 276,["445"] = 276,["446"] = 276,["447"] = 277,["448"] = 277,["449"] = 277,["450"] = 265,["451"] = 264,["452"] = 265,["454"] = 265,["455"] = 280,["456"] = 281,["457"] = 280,["458"] = 281,["460"] = 281,["461"] = 282,["462"] = 283,["463"] = 280,["464"] = 285,["465"] = 285,["466"] = 285,["467"] = 286,["468"] = 286,["469"] = 286,["470"] = 287,["471"] = 287,["472"] = 287,["473"] = 288,["474"] = 288,["475"] = 288,["476"] = 289,["477"] = 290,["478"] = 291,["479"] = 292,["480"] = 289,["481"] = 294,["482"] = 294,["483"] = 294,["484"] = 295,["485"] = 295,["486"] = 295,["487"] = 296,["488"] = 296,["489"] = 296,["490"] = 297,["491"] = 298,["494"] = 299,["495"] = 300,["498"] = 301,["499"] = 302,["500"] = 303,["501"] = 304,["502"] = 304,["503"] = 304,["504"] = 304,["505"] = 304,["506"] = 304,["507"] = 304,["509"] = 297,["510"] = 281,["511"] = 280,["512"] = 281,["514"] = 281,["515"] = 309,["516"] = 310,["517"] = 309,["518"] = 310,["519"] = 311,["520"] = 311,["521"] = 311,["522"] = 312,["523"] = 313,["524"] = 313,["526"] = 314,["527"] = 315,["528"] = 315,["530"] = 316,["531"] = 317,["532"] = 318,["533"] = 319,["534"] = 321,["535"] = 322,["536"] = 323,["537"] = 323,["538"] = 323,["539"] = 323,["540"] = 323,["541"] = 323,["542"] = 323,["544"] = 325,["545"] = 312,["546"] = 310,["547"] = 309,["548"] = 310,["550"] = 310,["551"] = 329,["552"] = 330,["553"] = 329,["554"] = 330,["555"] = 330,["556"] = 329,["557"] = 330,["559"] = 330,["560"] = 332,["561"] = 333,["562"] = 332,["563"] = 333,["564"] = 334,["565"] = 334,["566"] = 334,["567"] = 335,["568"] = 335,["569"] = 335,["570"] = 336,["571"] = 336,["572"] = 336,["573"] = 337,["574"] = 338,["577"] = 339,["578"] = 337,["579"] = 341,["580"] = 342,["583"] = 343,["584"] = 341,["585"] = 345,["586"] = 346,["589"] = 347,["590"] = 348,["591"] = 349,["594"] = 350,["597"] = 352,["598"] = 353,["599"] = 354,["600"] = 355,["601"] = 357,["602"] = 357,["603"] = 357,["604"] = 357,["605"] = 357,["606"] = 357,["607"] = 357,["608"] = 357,["609"] = 357,["610"] = 357,["611"] = 357,["612"] = 368,["613"] = 369,["614"] = 370,["616"] = 371,["617"] = 371,["619"] = 372,["620"] = 372,["622"] = 372,["627"] = 374,["630"] = 374,["632"] = 374,["633"] = 375,["635"] = 376,["636"] = 376,["637"] = 377,["638"] = 377,["639"] = 377,["640"] = 377,["641"] = 377,["642"] = 377,["643"] = 377,["644"] = 377,["645"] = 377,["646"] = 377,["647"] = 376,["650"] = 345,["651"] = 333,["652"] = 332,["653"] = 333,["655"] = 333,["656"] = 391,["657"] = 392,["658"] = 391,["659"] = 392,["661"] = 392,["662"] = 393,["663"] = 391,["664"] = 395,["665"] = 395,["666"] = 395,["667"] = 396,["668"] = 396,["669"] = 396,["670"] = 397,["671"] = 397,["672"] = 397,["673"] = 398,["674"] = 398,["675"] = 398,["676"] = 399,["677"] = 400,["678"] = 400,["679"] = 400,["680"] = 400,["681"] = 400,["682"] = 400,["683"] = 399,["684"] = 402,["685"] = 402,["686"] = 402,["687"] = 403,["688"] = 403,["689"] = 403,["690"] = 404,["691"] = 404,["692"] = 404,["693"] = 392,["694"] = 391,["695"] = 392,["697"] = 392,["698"] = 407,["699"] = 408,["700"] = 407,["701"] = 408,["702"] = 409,["703"] = 409,["704"] = 409,["705"] = 410,["706"] = 411,["709"] = 412,["710"] = 413,["713"] = 414,["714"] = 415,["715"] = 416,["716"] = 417,["717"] = 419,["718"] = 420,["719"] = 420,["720"] = 420,["721"] = 420,["722"] = 420,["723"] = 420,["724"] = 420,["725"] = 420,["726"] = 420,["727"] = 420,["728"] = 420,["729"] = 431,["731"] = 432,["732"] = 432,["734"] = 433,["735"] = 433,["736"] = 433,["737"] = 433,["738"] = 433,["739"] = 433,["740"] = 433,["741"] = 433,["742"] = 433,["743"] = 433,["744"] = 433,["745"] = 433,["746"] = 433,["750"] = 410,["751"] = 408,["752"] = 407,["753"] = 408,["755"] = 408,["756"] = 444,["757"] = 445,["758"] = 444,["759"] = 445,["760"] = 445,["761"] = 444,["762"] = 445,["764"] = 445,["765"] = 447,["766"] = 448,["767"] = 447,["768"] = 448,["769"] = 448,["770"] = 447,["771"] = 448,["773"] = 448,["774"] = 450,["775"] = 451,["776"] = 450,["777"] = 451,["778"] = 452,["779"] = 453,["782"] = 454,["783"] = 455,["786"] = 456,["787"] = 457,["788"] = 458,["789"] = 452,["790"] = 451,["791"] = 450,["792"] = 451,["794"] = 451,["795"] = 462,["796"] = 463,["797"] = 462,["798"] = 463,["800"] = 463,["801"] = 464,["802"] = 465,["803"] = 462,["804"] = 467,["805"] = 467,["806"] = 467,["807"] = 468,["808"] = 468,["809"] = 468,["810"] = 469,["811"] = 469,["812"] = 469,["813"] = 470,["814"] = 470,["815"] = 470,["816"] = 471,["817"] = 472,["818"] = 473,["819"] = 474,["820"] = 471,["821"] = 476,["822"] = 476,["823"] = 476,["824"] = 477,["825"] = 478,["826"] = 477,["827"] = 480,["828"] = 480,["829"] = 480,["830"] = 481,["831"] = 482,["834"] = 483,["835"] = 484,["838"] = 485,["839"] = 485,["840"] = 485,["841"] = 485,["844"] = 486,["847"] = 487,["848"] = 488,["849"] = 489,["850"] = 489,["851"] = 489,["852"] = 489,["853"] = 490,["854"] = 495,["856"] = 481,["857"] = 463,["858"] = 462,["859"] = 463,["861"] = 463});
local ____exports = {}
local ____dota_ts_adapter = require("lib.dota_ts_adapter")
local BaseAbility = ____dota_ts_adapter.BaseAbility
local BaseModifier = ____dota_ts_adapter.BaseModifier
local registerAbility = ____dota_ts_adapter.registerAbility
local registerModifier = ____dota_ts_adapter.registerModifier
local ____slardar_water = require("abilities.slardar.slardar_water")
local applySlardarMark = ____slardar_water.applySlardarMark
local df = ____slardar_water.df
local ds = ____slardar_water.ds
local isUnitInWater = ____slardar_water.isUnitInWater
local isValidSlardarEnemy = ____slardar_water.isValidSlardarEnemy
local isValidSlardarUnit = ____slardar_water.isValidSlardarUnit
local SCRIPT_PATH = "abilities/slardar/evo_slardar_exec"
local EXEC_MODS = {
    "modifier_evo_slardar_exec_innate_passive",
    "modifier_evo_slardar_exec_innate_buff",
    "modifier_evo_slardar_exec_q_buff",
    "modifier_evo_slardar_exec_w_slow",
    "modifier_evo_slardar_exec_w_buff",
    "modifier_evo_slardar_exec_e_passive",
    "modifier_evo_slardar_exec_e_slow",
    "modifier_evo_slardar_exec_r_buff"
}
for ____, modName in ipairs(EXEC_MODS) do
    LinkLuaModifier(modName, SCRIPT_PATH, 0)
end
local function readPosSpecial(self, ab, key, fallback)
    if not ab or ab:IsNull() then
        return fallback
    end
    local v = ab:GetSpecialValueFor(key)
    return v > 0 and v or fallback
end
____exports.evo_slardar_exec_innate = __TS__Class()
local evo_slardar_exec_innate = ____exports.evo_slardar_exec_innate
evo_slardar_exec_innate.name = "evo_slardar_exec_innate"
__TS__ClassExtends(evo_slardar_exec_innate, BaseAbility)
function evo_slardar_exec_innate.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_slardar_exec_innate_passive"
end
evo_slardar_exec_innate = __TS__DecorateLegacy(
    {registerAbility(nil, "evo_slardar_exec_innate")},
    evo_slardar_exec_innate
)
____exports.evo_slardar_exec_innate = evo_slardar_exec_innate
____exports.evo_slardar_exec_innate_t3 = __TS__Class()
local evo_slardar_exec_innate_t3 = ____exports.evo_slardar_exec_innate_t3
evo_slardar_exec_innate_t3.name = "evo_slardar_exec_innate_t3"
__TS__ClassExtends(evo_slardar_exec_innate_t3, ____exports.evo_slardar_exec_innate)
evo_slardar_exec_innate_t3 = __TS__DecorateLegacy(
    {registerAbility(nil, "evo_slardar_exec_innate_t3")},
    evo_slardar_exec_innate_t3
)
____exports.evo_slardar_exec_innate_t3 = evo_slardar_exec_innate_t3
____exports.modifier_evo_slardar_exec_innate_passive = __TS__Class()
local modifier_evo_slardar_exec_innate_passive = ____exports.modifier_evo_slardar_exec_innate_passive
modifier_evo_slardar_exec_innate_passive.name = "modifier_evo_slardar_exec_innate_passive"
__TS__ClassExtends(modifier_evo_slardar_exec_innate_passive, BaseModifier)
function modifier_evo_slardar_exec_innate_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_slardar_exec_innate_passive.prototype.IsPurgable(self)
    return false
end
function modifier_evo_slardar_exec_innate_passive.prototype.RemoveOnDeath(self)
    return false
end
function modifier_evo_slardar_exec_innate_passive.prototype.OnCreated(self)
    if not IsServer() then
        return
    end
    self:StartIntervalThink(0.15)
    self:OnIntervalThink()
end
function modifier_evo_slardar_exec_innate_passive.prototype.OnRefresh(self)
    self:OnCreated()
end
function modifier_evo_slardar_exec_innate_passive.prototype.OnIntervalThink(self)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not parent or parent:IsNull() or not IsValidEntity(parent) then
        return
    end
    if not parent:IsAlive() or parent:PassivesDisabled() or not ab or ab:IsNull() then
        parent:RemoveModifierByName("modifier_evo_slardar_exec_innate_buff")
        return
    end
    if isUnitInWater(nil, parent) then
        local existing = parent:FindModifierByName("modifier_evo_slardar_exec_innate_buff")
        if not existing or existing:IsNull() or existing:GetAbility() ~= ab then
            parent:AddNewModifier(parent, ab, "modifier_evo_slardar_exec_innate_buff", {})
        end
    else
        parent:RemoveModifierByName("modifier_evo_slardar_exec_innate_buff")
    end
end
function modifier_evo_slardar_exec_innate_passive.prototype.OnDestroy(self)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if parent and not parent:IsNull() and IsValidEntity(parent) then
        parent:RemoveModifierByName("modifier_evo_slardar_exec_innate_buff")
    end
end
modifier_evo_slardar_exec_innate_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_slardar_exec_innate_passive")},
    modifier_evo_slardar_exec_innate_passive
)
____exports.modifier_evo_slardar_exec_innate_passive = modifier_evo_slardar_exec_innate_passive
____exports.modifier_evo_slardar_exec_innate_buff = __TS__Class()
local modifier_evo_slardar_exec_innate_buff = ____exports.modifier_evo_slardar_exec_innate_buff
modifier_evo_slardar_exec_innate_buff.name = "modifier_evo_slardar_exec_innate_buff"
__TS__ClassExtends(modifier_evo_slardar_exec_innate_buff, BaseModifier)
function modifier_evo_slardar_exec_innate_buff.prototype.____constructor(self, ...)
    BaseModifier.prototype.____constructor(self, ...)
    self.bonusMsPct = 12
    self.manaRegen = 4
    self.spellAmp = 10
    self.intToAttackPct = 0
    self.cachedIntAttack = 0
end
function modifier_evo_slardar_exec_innate_buff.prototype.IsHidden(self)
    return false
end
function modifier_evo_slardar_exec_innate_buff.prototype.IsDebuff(self)
    return false
end
function modifier_evo_slardar_exec_innate_buff.prototype.IsPurgable(self)
    return false
end
function modifier_evo_slardar_exec_innate_buff.prototype.GetTexture(self)
    return "slardar_seaborn_sentinel"
end
function modifier_evo_slardar_exec_innate_buff.prototype.OnCreated(self)
    local ab = self:GetAbility()
    self.bonusMsPct = readPosSpecial(nil, ab, "bonus_ms_pct", 12)
    self.manaRegen = readPosSpecial(nil, ab, "mana_regen", 4)
    self.spellAmp = readPosSpecial(nil, ab, "spell_amp", 10)
    self.intToAttackPct = readPosSpecial(nil, ab, "int_to_attack_pct", 0)
    self.cachedIntAttack = 0
    self:SetHasCustomTransmitterData(true)
    if not IsServer() then
        return
    end
    self:StartIntervalThink(0.2)
    self:OnIntervalThink()
end
function modifier_evo_slardar_exec_innate_buff.prototype.OnRefresh(self)
    self:OnCreated()
end
function modifier_evo_slardar_exec_innate_buff.prototype.OnIntervalThink(self)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not isValidSlardarUnit(nil, parent) then
        return
    end
    local intVal = parent:IsRealHero() and parent:GetIntellect(false) or 0
    local nextAtk = math.floor(intVal * ((self.intToAttackPct or 0) / 100))
    if nextAtk ~= self.cachedIntAttack then
        self.cachedIntAttack = nextAtk
        self:SendBuffRefreshToClients()
    end
end
function modifier_evo_slardar_exec_innate_buff.prototype.AddCustomTransmitterData(self)
    return {intAtk = self.cachedIntAttack or 0}
end
function modifier_evo_slardar_exec_innate_buff.prototype.HandleCustomTransmitterData(self, data)
    self.cachedIntAttack = data.intAtk or 0
end
function modifier_evo_slardar_exec_innate_buff.prototype.DeclareFunctions(self)
    return df(nil, {"MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE", "MODIFIER_PROPERTY_MANA_REGEN_CONSTANT", "MODIFIER_PROPERTY_SPELL_AMPLIFY_PERCENTAGE", "MODIFIER_PROPERTY_BASEATTACK_BONUSDAMAGE"})
end
function modifier_evo_slardar_exec_innate_buff.prototype.GetModifierMoveSpeedBonus_Percentage(self)
    return self.bonusMsPct or 12
end
function modifier_evo_slardar_exec_innate_buff.prototype.GetModifierConstantManaRegen(self)
    return self.manaRegen or 4
end
function modifier_evo_slardar_exec_innate_buff.prototype.GetModifierSpellAmplify_Percentage(self)
    return self.spellAmp or 10
end
function modifier_evo_slardar_exec_innate_buff.prototype.GetModifierBaseAttack_BonusDamage(self)
    return self.cachedIntAttack or 0
end
modifier_evo_slardar_exec_innate_buff = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_slardar_exec_innate_buff")},
    modifier_evo_slardar_exec_innate_buff
)
____exports.modifier_evo_slardar_exec_innate_buff = modifier_evo_slardar_exec_innate_buff
____exports.evo_slardar_exec_q = __TS__Class()
local evo_slardar_exec_q = ____exports.evo_slardar_exec_q
evo_slardar_exec_q.name = "evo_slardar_exec_q"
__TS__ClassExtends(evo_slardar_exec_q, BaseAbility)
function evo_slardar_exec_q.prototype.OnSpellStart(self)
    if not IsServer() then
        return
    end
    local caster = self:GetCaster()
    if not isValidSlardarUnit(nil, caster) then
        return
    end
    local duration = self:GetSpecialValueFor("duration") or 9
    caster:EmitSound("Hero_Slardar.Sprint")
    caster:AddNewModifier(caster, self, "modifier_evo_slardar_exec_q_buff", {duration = duration})
end
evo_slardar_exec_q = __TS__DecorateLegacy(
    {registerAbility(nil, "evo_slardar_exec_q")},
    evo_slardar_exec_q
)
____exports.evo_slardar_exec_q = evo_slardar_exec_q
____exports.evo_slardar_exec_q_t3 = __TS__Class()
local evo_slardar_exec_q_t3 = ____exports.evo_slardar_exec_q_t3
evo_slardar_exec_q_t3.name = "evo_slardar_exec_q_t3"
__TS__ClassExtends(evo_slardar_exec_q_t3, ____exports.evo_slardar_exec_q)
evo_slardar_exec_q_t3 = __TS__DecorateLegacy(
    {registerAbility(nil, "evo_slardar_exec_q_t3")},
    evo_slardar_exec_q_t3
)
____exports.evo_slardar_exec_q_t3 = evo_slardar_exec_q_t3
____exports.modifier_evo_slardar_exec_q_buff = __TS__Class()
local modifier_evo_slardar_exec_q_buff = ____exports.modifier_evo_slardar_exec_q_buff
modifier_evo_slardar_exec_q_buff.name = "modifier_evo_slardar_exec_q_buff"
__TS__ClassExtends(modifier_evo_slardar_exec_q_buff, BaseModifier)
function modifier_evo_slardar_exec_q_buff.prototype.____constructor(self, ...)
    BaseModifier.prototype.____constructor(self, ...)
    self.bonusMsPct = 14
    self.bonusAs = 13
    self.peakDuration = 2.5
    self.endStatusResist = 12
    self.totalDuration = 9
    self.currentStatusResist = 100
end
function modifier_evo_slardar_exec_q_buff.prototype.IsHidden(self)
    return false
end
function modifier_evo_slardar_exec_q_buff.prototype.IsDebuff(self)
    return false
end
function modifier_evo_slardar_exec_q_buff.prototype.IsPurgable(self)
    return true
end
function modifier_evo_slardar_exec_q_buff.prototype.GetTexture(self)
    return "slardar_sprint"
end
function modifier_evo_slardar_exec_q_buff.prototype.GetEffectName(self)
    return "particles/units/heroes/hero_slardar/slardar_sprint.vpcf"
end
function modifier_evo_slardar_exec_q_buff.prototype.GetEffectAttachType(self)
    return 1
end
function modifier_evo_slardar_exec_q_buff.prototype.OnCreated(self)
    local ab = self:GetAbility()
    self.bonusMsPct = readPosSpecial(nil, ab, "bonus_ms_pct", 14)
    self.bonusAs = readPosSpecial(nil, ab, "bonus_attack_speed", 13)
    self.peakDuration = readPosSpecial(nil, ab, "peak_duration", 2.5)
    self.endStatusResist = readPosSpecial(nil, ab, "end_status_resist", 12)
    self.totalDuration = 9
    self.currentStatusResist = 100
    self:SetHasCustomTransmitterData(true)
    if not IsServer() then
        return
    end
    self.totalDuration = math.max(
        self.peakDuration + 0.1,
        self:GetDuration() or 9
    )
    self:StartIntervalThink(0.1)
    self:OnIntervalThink()
end
function modifier_evo_slardar_exec_q_buff.prototype.OnRefresh(self)
    self:OnCreated()
end
function modifier_evo_slardar_exec_q_buff.prototype.OnIntervalThink(self)
    if not IsServer() then
        return
    end
    local elapsed = self:GetElapsedTime()
    local nextSr = 100
    if elapsed > self.peakDuration then
        local span = math.max(0.1, self.totalDuration - self.peakDuration)
        local t = math.min(1, (elapsed - self.peakDuration) / span)
        nextSr = 100 - (100 - self.endStatusResist) * t
    end
    if math.abs(nextSr - self.currentStatusResist) >= 0.5 then
        self.currentStatusResist = nextSr
        self:SendBuffRefreshToClients()
    end
end
function modifier_evo_slardar_exec_q_buff.prototype.AddCustomTransmitterData(self)
    return {sr = math.floor((self.currentStatusResist or 100) * 10 + 0.5) / 10}
end
function modifier_evo_slardar_exec_q_buff.prototype.HandleCustomTransmitterData(self, data)
    self.currentStatusResist = data.sr or 100
end
function modifier_evo_slardar_exec_q_buff.prototype.CheckState(self)
    return ds(nil, {"MODIFIER_STATE_NO_UNIT_COLLISION"})
end
function modifier_evo_slardar_exec_q_buff.prototype.DeclareFunctions(self)
    return df(nil, {"MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE", "MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT", "MODIFIER_PROPERTY_STATUS_RESISTANCE_STACKING"})
end
function modifier_evo_slardar_exec_q_buff.prototype.GetModifierMoveSpeedBonus_Percentage(self)
    return self.bonusMsPct or 14
end
function modifier_evo_slardar_exec_q_buff.prototype.GetModifierAttackSpeedBonus_Constant(self)
    return self.bonusAs or 13
end
function modifier_evo_slardar_exec_q_buff.prototype.GetModifierStatusResistanceStacking(self)
    return self.currentStatusResist or 100
end
modifier_evo_slardar_exec_q_buff = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_slardar_exec_q_buff")},
    modifier_evo_slardar_exec_q_buff
)
____exports.modifier_evo_slardar_exec_q_buff = modifier_evo_slardar_exec_q_buff
____exports.evo_slardar_exec_w = __TS__Class()
local evo_slardar_exec_w = ____exports.evo_slardar_exec_w
evo_slardar_exec_w.name = "evo_slardar_exec_w"
__TS__ClassExtends(evo_slardar_exec_w, BaseAbility)
function evo_slardar_exec_w.prototype.GetAOERadius(self)
    return self:GetSpecialValueFor("radius") or 325
end
function evo_slardar_exec_w.prototype.OnSpellStart(self)
    if not IsServer() then
        return
    end
    local caster = self:GetCaster()
    if not isValidSlardarUnit(nil, caster) then
        return
    end
    local pos = caster:GetAbsOrigin()
    local radius = self:GetSpecialValueFor("radius") or 325
    local intVal = caster:IsRealHero() and caster:GetIntellect(false) or 0
    local dmg = self:GetSpecialValueFor("base_damage") + intVal * (self:GetSpecialValueFor("int_damage_pct") / 100)
    local creepMult = self:GetSpecialValueFor("creep_mult")
    local stunDur = self:GetSpecialValueFor("stun_duration") or 0.95
    local slowPct = self:GetSpecialValueFor("slow_pct") or 20
    local slowDur = self:GetSpecialValueFor("slow_duration") or 1.5
    local buffDur = self:GetSpecialValueFor("buff_duration") or 4.5
    caster:EmitSound("Hero_Slardar.Slithereen_Crush")
    local pfx = ParticleManager:CreateParticle("particles/units/heroes/hero_slardar/slardar_crush.vpcf", 8, caster)
    ParticleManager:SetParticleControl(pfx, 0, pos)
    ParticleManager:SetParticleControl(
        pfx,
        1,
        Vector(radius, radius, radius)
    )
    ParticleManager:ReleaseParticleIndex(pfx)
    caster:AddNewModifier(caster, self, "modifier_evo_slardar_exec_w_buff", {duration = buffDur})
    local enemies = FindUnitsInRadius(
        caster:GetTeamNumber(),
        pos,
        nil,
        radius,
        2,
        1 + 18,
        0,
        0,
        false
    )
    for ____, enemy in ipairs(enemies) do
        do
            if not isValidSlardarEnemy(nil, caster, enemy) then
                goto __continue68
            end
            local finalDmg = creepMult > 0 and not enemy:IsHero() and dmg * creepMult or dmg
            if finalDmg > 0 then
                ApplyDamage({
                    victim = enemy,
                    attacker = caster,
                    ability = self,
                    damage = finalDmg,
                    damage_type = 2
                })
            end
            if enemy:IsAlive() then
                enemy:AddNewModifier(caster, self, "modifier_stunned", {duration = stunDur})
                enemy:AddNewModifier(caster, self, "modifier_evo_slardar_exec_w_slow", {duration = slowDur, slow_pct = slowPct})
            end
        end
        ::__continue68::
    end
end
evo_slardar_exec_w = __TS__DecorateLegacy(
    {registerAbility(nil, "evo_slardar_exec_w")},
    evo_slardar_exec_w
)
____exports.evo_slardar_exec_w = evo_slardar_exec_w
____exports.evo_slardar_exec_w_t3 = __TS__Class()
local evo_slardar_exec_w_t3 = ____exports.evo_slardar_exec_w_t3
evo_slardar_exec_w_t3.name = "evo_slardar_exec_w_t3"
__TS__ClassExtends(evo_slardar_exec_w_t3, ____exports.evo_slardar_exec_w)
evo_slardar_exec_w_t3 = __TS__DecorateLegacy(
    {registerAbility(nil, "evo_slardar_exec_w_t3")},
    evo_slardar_exec_w_t3
)
____exports.evo_slardar_exec_w_t3 = evo_slardar_exec_w_t3
____exports.modifier_evo_slardar_exec_w_slow = __TS__Class()
local modifier_evo_slardar_exec_w_slow = ____exports.modifier_evo_slardar_exec_w_slow
modifier_evo_slardar_exec_w_slow.name = "modifier_evo_slardar_exec_w_slow"
__TS__ClassExtends(modifier_evo_slardar_exec_w_slow, BaseModifier)
function modifier_evo_slardar_exec_w_slow.prototype.____constructor(self, ...)
    BaseModifier.prototype.____constructor(self, ...)
    self.slowPct = 20
end
function modifier_evo_slardar_exec_w_slow.prototype.IsHidden(self)
    return false
end
function modifier_evo_slardar_exec_w_slow.prototype.IsDebuff(self)
    return true
end
function modifier_evo_slardar_exec_w_slow.prototype.IsPurgable(self)
    return true
end
function modifier_evo_slardar_exec_w_slow.prototype.GetTexture(self)
    return "slardar_slithereen_crush"
end
function modifier_evo_slardar_exec_w_slow.prototype.OnCreated(self, params)
    self.slowPct = params and params.slow_pct ~= nil and params.slow_pct or readPosSpecial(
        nil,
        self:GetAbility(),
        "slow_pct",
        20
    )
end
function modifier_evo_slardar_exec_w_slow.prototype.OnRefresh(self, params)
    self:OnCreated(params)
end
function modifier_evo_slardar_exec_w_slow.prototype.DeclareFunctions(self)
    return df(nil, {"MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE"})
end
function modifier_evo_slardar_exec_w_slow.prototype.GetModifierMoveSpeedBonus_Percentage(self)
    return -(self.slowPct or 20)
end
modifier_evo_slardar_exec_w_slow = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_slardar_exec_w_slow")},
    modifier_evo_slardar_exec_w_slow
)
____exports.modifier_evo_slardar_exec_w_slow = modifier_evo_slardar_exec_w_slow
____exports.modifier_evo_slardar_exec_w_buff = __TS__Class()
local modifier_evo_slardar_exec_w_buff = ____exports.modifier_evo_slardar_exec_w_buff
modifier_evo_slardar_exec_w_buff.name = "modifier_evo_slardar_exec_w_buff"
__TS__ClassExtends(modifier_evo_slardar_exec_w_buff, BaseModifier)
function modifier_evo_slardar_exec_w_buff.prototype.____constructor(self, ...)
    BaseModifier.prototype.____constructor(self, ...)
    self.bonusArmor = 4
    self.onhitIntPct = 25
end
function modifier_evo_slardar_exec_w_buff.prototype.IsHidden(self)
    return false
end
function modifier_evo_slardar_exec_w_buff.prototype.IsDebuff(self)
    return false
end
function modifier_evo_slardar_exec_w_buff.prototype.IsPurgable(self)
    return true
end
function modifier_evo_slardar_exec_w_buff.prototype.GetTexture(self)
    return "slardar_slithereen_crush"
end
function modifier_evo_slardar_exec_w_buff.prototype.OnCreated(self)
    local ab = self:GetAbility()
    self.bonusArmor = readPosSpecial(nil, ab, "bonus_armor", 4)
    self.onhitIntPct = readPosSpecial(nil, ab, "onhit_int_pct", 25)
end
function modifier_evo_slardar_exec_w_buff.prototype.OnRefresh(self)
    self:OnCreated()
end
function modifier_evo_slardar_exec_w_buff.prototype.DeclareFunctions(self)
    return df(nil, {"MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS", "MODIFIER_EVENT_ON_ATTACK_LANDED"})
end
function modifier_evo_slardar_exec_w_buff.prototype.GetModifierPhysicalArmorBonus(self)
    return self.bonusArmor or 4
end
function modifier_evo_slardar_exec_w_buff.prototype.OnAttackLanded(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not isValidSlardarUnit(nil, parent) or event.attacker ~= parent or not isValidSlardarEnemy(nil, parent, event.target) then
        return
    end
    local intVal = parent:IsRealHero() and parent:GetIntellect(false) or 0
    local dmg = intVal * ((self.onhitIntPct or 25) / 100)
    if dmg > 0 then
        ApplyDamage({
            victim = event.target,
            attacker = parent,
            ability = self:GetAbility(),
            damage = dmg,
            damage_type = 2
        })
    end
end
modifier_evo_slardar_exec_w_buff = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_slardar_exec_w_buff")},
    modifier_evo_slardar_exec_w_buff
)
____exports.modifier_evo_slardar_exec_w_buff = modifier_evo_slardar_exec_w_buff
____exports.evo_slardar_exec_e = __TS__Class()
local evo_slardar_exec_e = ____exports.evo_slardar_exec_e
evo_slardar_exec_e.name = "evo_slardar_exec_e"
__TS__ClassExtends(evo_slardar_exec_e, BaseAbility)
function evo_slardar_exec_e.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_slardar_exec_e_passive"
end
function evo_slardar_exec_e.prototype.OnProjectileHit(self, target, _location)
    if not IsServer() then
        return true
    end
    local caster = self:GetCaster()
    if not isValidSlardarUnit(nil, caster) or not isValidSlardarEnemy(nil, caster, target) then
        return true
    end
    local intVal = caster:IsRealHero() and caster:GetIntellect(false) or 0
    local dmg = self:GetSpecialValueFor("base_damage") + intVal * (self:GetSpecialValueFor("int_damage_pct") / 100)
    local slowPct = self:GetSpecialValueFor("slow_pct") or 15
    local slowDur = self:GetSpecialValueFor("slow_duration") or 1
    target:AddNewModifier(caster, self, "modifier_evo_slardar_exec_e_slow", {duration = slowDur, slow_pct = slowPct})
    if dmg > 0 then
        ApplyDamage({
            victim = target,
            attacker = caster,
            ability = self,
            damage = dmg,
            damage_type = 2
        })
    end
    return true
end
evo_slardar_exec_e = __TS__DecorateLegacy(
    {registerAbility(nil, "evo_slardar_exec_e")},
    evo_slardar_exec_e
)
____exports.evo_slardar_exec_e = evo_slardar_exec_e
____exports.evo_slardar_exec_e_t3 = __TS__Class()
local evo_slardar_exec_e_t3 = ____exports.evo_slardar_exec_e_t3
evo_slardar_exec_e_t3.name = "evo_slardar_exec_e_t3"
__TS__ClassExtends(evo_slardar_exec_e_t3, ____exports.evo_slardar_exec_e)
evo_slardar_exec_e_t3 = __TS__DecorateLegacy(
    {registerAbility(nil, "evo_slardar_exec_e_t3")},
    evo_slardar_exec_e_t3
)
____exports.evo_slardar_exec_e_t3 = evo_slardar_exec_e_t3
____exports.modifier_evo_slardar_exec_e_passive = __TS__Class()
local modifier_evo_slardar_exec_e_passive = ____exports.modifier_evo_slardar_exec_e_passive
modifier_evo_slardar_exec_e_passive.name = "modifier_evo_slardar_exec_e_passive"
__TS__ClassExtends(modifier_evo_slardar_exec_e_passive, BaseModifier)
function modifier_evo_slardar_exec_e_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_slardar_exec_e_passive.prototype.IsPurgable(self)
    return false
end
function modifier_evo_slardar_exec_e_passive.prototype.RemoveOnDeath(self)
    return false
end
function modifier_evo_slardar_exec_e_passive.prototype.OnCreated(self)
    if not IsServer() then
        return
    end
    self:StartIntervalThink(0.5)
end
function modifier_evo_slardar_exec_e_passive.prototype.OnRefresh(self)
    if not IsServer() then
        return
    end
    self:StartIntervalThink(0.5)
end
function modifier_evo_slardar_exec_e_passive.prototype.OnIntervalThink(self)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not isValidSlardarUnit(nil, parent) or parent:PassivesDisabled() then
        return
    end
    if not ab or ab:IsNull() or ab:GetLevel() <= 0 then
        return
    end
    local hasR = parent:HasModifier("modifier_evo_slardar_exec_r_buff")
    local radius = hasR and (ab:GetSpecialValueFor("r_radius") or 425) or (ab:GetSpecialValueFor("radius") or 350)
    local maxTargets = hasR and (ab:GetSpecialValueFor("r_targets") or 2) or 1
    local projSpeed = ab:GetSpecialValueFor("projectile_speed") or 950
    local enemies = FindUnitsInRadius(
        parent:GetTeamNumber(),
        parent:GetAbsOrigin(),
        nil,
        radius,
        2,
        1 + 18,
        0,
        1,
        false
    )
    local heroes = {}
    local creeps = {}
    for ____, e in ipairs(enemies) do
        do
            if not isValidSlardarEnemy(nil, parent, e) then
                goto __continue109
            end
            if e:IsHero() then
                heroes[#heroes + 1] = e
            else
                creeps[#creeps + 1] = e
            end
        end
        ::__continue109::
    end
    local ____array_0 = __TS__SparseArrayNew(unpack(heroes))
    __TS__SparseArrayPush(
        ____array_0,
        unpack(creeps)
    )
    local ordered = {__TS__SparseArraySpread(____array_0)}
    local count = math.min(maxTargets, #ordered)
    do
        local i = 0
        while i < count do
            ProjectileManager:CreateTrackingProjectile({
                Target = ordered[i + 1],
                Source = parent,
                Ability = ab,
                EffectName = "particles/units/heroes/hero_morphling/morphling_base_attack.vpcf",
                iMoveSpeed = projSpeed,
                bDodgeable = true,
                bProvidesVision = false,
                iSourceAttachment = 1
            })
            i = i + 1
        end
    end
end
modifier_evo_slardar_exec_e_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_slardar_exec_e_passive")},
    modifier_evo_slardar_exec_e_passive
)
____exports.modifier_evo_slardar_exec_e_passive = modifier_evo_slardar_exec_e_passive
____exports.modifier_evo_slardar_exec_e_slow = __TS__Class()
local modifier_evo_slardar_exec_e_slow = ____exports.modifier_evo_slardar_exec_e_slow
modifier_evo_slardar_exec_e_slow.name = "modifier_evo_slardar_exec_e_slow"
__TS__ClassExtends(modifier_evo_slardar_exec_e_slow, BaseModifier)
function modifier_evo_slardar_exec_e_slow.prototype.____constructor(self, ...)
    BaseModifier.prototype.____constructor(self, ...)
    self.slowPct = 15
end
function modifier_evo_slardar_exec_e_slow.prototype.IsHidden(self)
    return false
end
function modifier_evo_slardar_exec_e_slow.prototype.IsDebuff(self)
    return true
end
function modifier_evo_slardar_exec_e_slow.prototype.IsPurgable(self)
    return true
end
function modifier_evo_slardar_exec_e_slow.prototype.GetTexture(self)
    return "morphling_adaptive_strike_agi"
end
function modifier_evo_slardar_exec_e_slow.prototype.OnCreated(self, params)
    self.slowPct = params and params.slow_pct ~= nil and params.slow_pct or readPosSpecial(
        nil,
        self:GetAbility(),
        "slow_pct",
        15
    )
end
function modifier_evo_slardar_exec_e_slow.prototype.OnRefresh(self, params)
    self:OnCreated(params)
end
function modifier_evo_slardar_exec_e_slow.prototype.DeclareFunctions(self)
    return df(nil, {"MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE"})
end
function modifier_evo_slardar_exec_e_slow.prototype.GetModifierMoveSpeedBonus_Percentage(self)
    return -(self.slowPct or 15)
end
modifier_evo_slardar_exec_e_slow = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_slardar_exec_e_slow")},
    modifier_evo_slardar_exec_e_slow
)
____exports.modifier_evo_slardar_exec_e_slow = modifier_evo_slardar_exec_e_slow
____exports.evo_slardar_exec_d = __TS__Class()
local evo_slardar_exec_d = ____exports.evo_slardar_exec_d
evo_slardar_exec_d.name = "evo_slardar_exec_d"
__TS__ClassExtends(evo_slardar_exec_d, BaseAbility)
function evo_slardar_exec_d.prototype.GetAOERadius(self)
    return self:GetSpecialValueFor("radius") or 275
end
function evo_slardar_exec_d.prototype.OnSpellStart(self)
    if not IsServer() then
        return
    end
    local caster = self:GetCaster()
    if not isValidSlardarUnit(nil, caster) then
        return
    end
    local point = self:GetCursorPosition()
    local radius = self:GetSpecialValueFor("radius") or 275
    local duration = self:GetSpecialValueFor("duration") or 10
    local dmgAmpPct = self:GetSpecialValueFor("incoming_dmg_amp")
    EmitSoundOnLocationWithCaster(point, "Hero_Slardar.Amplify_Damage", caster)
    local enemies = FindUnitsInRadius(
        caster:GetTeamNumber(),
        point,
        nil,
        radius,
        2,
        1 + 18,
        0,
        0,
        false
    )
    for ____, enemy in ipairs(enemies) do
        do
            if not isValidSlardarEnemy(nil, caster, enemy) then
                goto __continue127
            end
            applySlardarMark(
                nil,
                caster,
                enemy,
                self,
                {
                    duration = duration,
                    armorReduction = 0,
                    dmgAmpPct = dmgAmpPct,
                    isSlime = false,
                    texture = "slardar_amplify_damage"
                }
            )
        end
        ::__continue127::
    end
end
evo_slardar_exec_d = __TS__DecorateLegacy(
    {registerAbility(nil, "evo_slardar_exec_d")},
    evo_slardar_exec_d
)
____exports.evo_slardar_exec_d = evo_slardar_exec_d
____exports.evo_slardar_exec_d_t3 = __TS__Class()
local evo_slardar_exec_d_t3 = ____exports.evo_slardar_exec_d_t3
evo_slardar_exec_d_t3.name = "evo_slardar_exec_d_t3"
__TS__ClassExtends(evo_slardar_exec_d_t3, ____exports.evo_slardar_exec_d)
evo_slardar_exec_d_t3 = __TS__DecorateLegacy(
    {registerAbility(nil, "evo_slardar_exec_d_t3")},
    evo_slardar_exec_d_t3
)
____exports.evo_slardar_exec_d_t3 = evo_slardar_exec_d_t3
____exports.evo_slardar_exec_d_t4 = __TS__Class()
local evo_slardar_exec_d_t4 = ____exports.evo_slardar_exec_d_t4
evo_slardar_exec_d_t4.name = "evo_slardar_exec_d_t4"
__TS__ClassExtends(evo_slardar_exec_d_t4, ____exports.evo_slardar_exec_d)
evo_slardar_exec_d_t4 = __TS__DecorateLegacy(
    {registerAbility(nil, "evo_slardar_exec_d_t4")},
    evo_slardar_exec_d_t4
)
____exports.evo_slardar_exec_d_t4 = evo_slardar_exec_d_t4
____exports.evo_slardar_exec_r = __TS__Class()
local evo_slardar_exec_r = ____exports.evo_slardar_exec_r
evo_slardar_exec_r.name = "evo_slardar_exec_r"
__TS__ClassExtends(evo_slardar_exec_r, BaseAbility)
function evo_slardar_exec_r.prototype.OnSpellStart(self)
    if not IsServer() then
        return
    end
    local caster = self:GetCaster()
    if not isValidSlardarUnit(nil, caster) then
        return
    end
    local duration = self:GetSpecialValueFor("duration") or 18
    caster:EmitSound("Hero_Slardar.Sprint")
    caster:AddNewModifier(caster, self, "modifier_evo_slardar_exec_r_buff", {duration = duration})
end
evo_slardar_exec_r = __TS__DecorateLegacy(
    {registerAbility(nil, "evo_slardar_exec_r")},
    evo_slardar_exec_r
)
____exports.evo_slardar_exec_r = evo_slardar_exec_r
____exports.modifier_evo_slardar_exec_r_buff = __TS__Class()
local modifier_evo_slardar_exec_r_buff = ____exports.modifier_evo_slardar_exec_r_buff
modifier_evo_slardar_exec_r_buff.name = "modifier_evo_slardar_exec_r_buff"
__TS__ClassExtends(modifier_evo_slardar_exec_r_buff, BaseModifier)
function modifier_evo_slardar_exec_r_buff.prototype.____constructor(self, ...)
    BaseModifier.prototype.____constructor(self, ...)
    self.bonusInt = 25
    self.spellLifesteal = 15
end
function modifier_evo_slardar_exec_r_buff.prototype.IsHidden(self)
    return false
end
function modifier_evo_slardar_exec_r_buff.prototype.IsDebuff(self)
    return false
end
function modifier_evo_slardar_exec_r_buff.prototype.IsPurgable(self)
    return false
end
function modifier_evo_slardar_exec_r_buff.prototype.GetTexture(self)
    return "ancient_apparition_chilling_touch"
end
function modifier_evo_slardar_exec_r_buff.prototype.OnCreated(self)
    local ab = self:GetAbility()
    self.bonusInt = readPosSpecial(nil, ab, "bonus_int", 25)
    self.spellLifesteal = readPosSpecial(nil, ab, "spell_lifesteal", 15)
end
function modifier_evo_slardar_exec_r_buff.prototype.OnRefresh(self)
    self:OnCreated()
end
function modifier_evo_slardar_exec_r_buff.prototype.DeclareFunctions(self)
    return df(nil, {"MODIFIER_PROPERTY_STATS_INTELLECT_BONUS", "MODIFIER_EVENT_ON_TAKEDAMAGE"})
end
function modifier_evo_slardar_exec_r_buff.prototype.GetModifierBonusStats_Intellect(self)
    return self.bonusInt or 25
end
function modifier_evo_slardar_exec_r_buff.prototype.OnTakeDamage(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not isValidSlardarUnit(nil, parent) or event.attacker ~= parent or event.damage <= 0 then
        return
    end
    if bit.band(
        event.damage_flags,
        bit.bor(16, 4096)
    ) ~= 0 then
        return
    end
    if not event.inflictor or event.inflictor:IsNull() or not isValidSlardarEnemy(nil, parent, event.unit) then
        return
    end
    local heal = event.damage * ((self.spellLifesteal or 15) / 100)
    if heal > 0 then
        parent:Heal(
            heal,
            self:GetAbility()
        )
        local pfx = ParticleManager:CreateParticle("particles/generic_gameplay/generic_lifesteal.vpcf", 1, parent)
        ParticleManager:ReleaseParticleIndex(pfx)
    end
end
modifier_evo_slardar_exec_r_buff = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_slardar_exec_r_buff")},
    modifier_evo_slardar_exec_r_buff
)
____exports.modifier_evo_slardar_exec_r_buff = modifier_evo_slardar_exec_r_buff
return ____exports
