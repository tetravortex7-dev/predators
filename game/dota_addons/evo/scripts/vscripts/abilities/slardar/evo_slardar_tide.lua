local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local __TS__ClassExtends = ____lualib.__TS__ClassExtends
local __TS__DecorateLegacy = ____lualib.__TS__DecorateLegacy
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["8"] = 1,["9"] = 1,["10"] = 1,["11"] = 1,["12"] = 1,["13"] = 2,["14"] = 3,["15"] = 4,["16"] = 5,["17"] = 6,["18"] = 7,["19"] = 8,["20"] = 9,["21"] = 12,["22"] = 14,["23"] = 14,["24"] = 14,["25"] = 14,["26"] = 14,["27"] = 14,["28"] = 14,["29"] = 14,["30"] = 14,["31"] = 24,["32"] = 25,["34"] = 28,["35"] = 29,["36"] = 29,["38"] = 30,["39"] = 31,["40"] = 28,["41"] = 34,["42"] = 35,["43"] = 34,["44"] = 35,["45"] = 36,["46"] = 36,["47"] = 36,["48"] = 35,["49"] = 34,["50"] = 35,["52"] = 35,["53"] = 39,["54"] = 40,["55"] = 39,["56"] = 40,["57"] = 40,["58"] = 39,["59"] = 40,["61"] = 40,["62"] = 42,["63"] = 43,["64"] = 42,["65"] = 43,["66"] = 44,["67"] = 44,["68"] = 44,["69"] = 45,["70"] = 45,["71"] = 45,["72"] = 46,["73"] = 46,["74"] = 46,["75"] = 47,["76"] = 48,["79"] = 49,["80"] = 50,["81"] = 47,["82"] = 52,["83"] = 52,["84"] = 52,["85"] = 53,["86"] = 54,["89"] = 55,["90"] = 56,["91"] = 57,["94"] = 58,["95"] = 59,["98"] = 62,["99"] = 63,["100"] = 64,["101"] = 65,["104"] = 68,["106"] = 53,["107"] = 71,["108"] = 72,["111"] = 73,["112"] = 74,["113"] = 75,["115"] = 71,["116"] = 43,["117"] = 42,["118"] = 43,["120"] = 43,["121"] = 80,["122"] = 81,["123"] = 80,["124"] = 81,["126"] = 81,["127"] = 82,["128"] = 83,["129"] = 84,["130"] = 85,["131"] = 86,["132"] = 87,["133"] = 88,["134"] = 89,["135"] = 90,["136"] = 80,["137"] = 92,["138"] = 92,["139"] = 92,["140"] = 93,["141"] = 93,["142"] = 93,["143"] = 94,["144"] = 94,["145"] = 94,["146"] = 95,["147"] = 95,["148"] = 95,["149"] = 96,["150"] = 97,["151"] = 98,["152"] = 99,["153"] = 100,["154"] = 101,["155"] = 102,["156"] = 103,["157"] = 104,["158"] = 105,["159"] = 106,["160"] = 107,["161"] = 108,["164"] = 109,["165"] = 110,["166"] = 96,["167"] = 112,["168"] = 112,["169"] = 112,["170"] = 113,["171"] = 114,["174"] = 115,["175"] = 116,["178"] = 117,["179"] = 118,["180"] = 118,["181"] = 118,["183"] = 118,["185"] = 118,["186"] = 119,["187"] = 120,["188"] = 121,["189"] = 122,["190"] = 123,["191"] = 124,["192"] = 125,["194"] = 113,["195"] = 128,["196"] = 129,["197"] = 128,["198"] = 131,["199"] = 132,["200"] = 133,["201"] = 131,["202"] = 135,["203"] = 136,["204"] = 136,["205"] = 136,["206"] = 136,["207"] = 136,["208"] = 136,["209"] = 136,["210"] = 136,["211"] = 136,["212"] = 135,["213"] = 146,["214"] = 146,["215"] = 146,["216"] = 147,["217"] = 147,["218"] = 147,["219"] = 148,["220"] = 148,["221"] = 148,["222"] = 149,["223"] = 149,["224"] = 149,["225"] = 150,["226"] = 150,["227"] = 150,["228"] = 151,["229"] = 151,["230"] = 151,["231"] = 152,["232"] = 152,["233"] = 152,["234"] = 81,["235"] = 80,["236"] = 81,["238"] = 81,["239"] = 155,["240"] = 156,["241"] = 155,["242"] = 156,["243"] = 157,["244"] = 158,["247"] = 159,["248"] = 160,["251"] = 161,["252"] = 162,["253"] = 163,["254"] = 164,["255"] = 165,["256"] = 157,["257"] = 156,["258"] = 155,["259"] = 156,["261"] = 156,["262"] = 169,["263"] = 170,["264"] = 169,["265"] = 170,["266"] = 170,["267"] = 169,["268"] = 170,["270"] = 170,["271"] = 172,["272"] = 173,["273"] = 172,["274"] = 173,["276"] = 173,["277"] = 174,["278"] = 175,["279"] = 172,["280"] = 177,["281"] = 177,["282"] = 177,["283"] = 178,["284"] = 178,["285"] = 178,["286"] = 179,["287"] = 179,["288"] = 179,["289"] = 180,["290"] = 180,["291"] = 180,["292"] = 181,["293"] = 181,["294"] = 181,["295"] = 182,["296"] = 182,["297"] = 182,["298"] = 183,["299"] = 184,["300"] = 184,["301"] = 184,["302"] = 184,["303"] = 184,["304"] = 184,["305"] = 185,["306"] = 186,["307"] = 187,["310"] = 188,["311"] = 189,["312"] = 183,["313"] = 191,["314"] = 191,["315"] = 191,["316"] = 192,["317"] = 193,["320"] = 194,["321"] = 195,["324"] = 196,["325"] = 197,["326"] = 198,["327"] = 199,["329"] = 192,["330"] = 202,["331"] = 202,["332"] = 202,["333"] = 203,["334"] = 203,["335"] = 203,["336"] = 204,["337"] = 204,["338"] = 204,["339"] = 205,["340"] = 205,["341"] = 205,["342"] = 206,["343"] = 207,["344"] = 208,["345"] = 206,["346"] = 173,["347"] = 172,["348"] = 173,["350"] = 173,["351"] = 212,["352"] = 213,["353"] = 212,["354"] = 213,["355"] = 214,["356"] = 214,["357"] = 214,["358"] = 215,["359"] = 215,["360"] = 215,["361"] = 216,["362"] = 216,["363"] = 216,["364"] = 217,["365"] = 217,["366"] = 217,["367"] = 218,["368"] = 218,["369"] = 218,["370"] = 219,["371"] = 219,["372"] = 219,["373"] = 220,["374"] = 220,["375"] = 220,["376"] = 213,["377"] = 212,["378"] = 213,["380"] = 213,["381"] = 223,["382"] = 224,["383"] = 223,["384"] = 224,["385"] = 225,["386"] = 225,["387"] = 225,["388"] = 226,["389"] = 227,["392"] = 228,["393"] = 229,["396"] = 231,["397"] = 232,["398"] = 233,["399"] = 234,["400"] = 235,["401"] = 236,["402"] = 237,["403"] = 238,["404"] = 239,["405"] = 241,["406"] = 242,["407"] = 247,["408"] = 248,["409"] = 248,["410"] = 248,["411"] = 248,["412"] = 248,["413"] = 249,["414"] = 251,["415"] = 251,["416"] = 251,["417"] = 251,["418"] = 251,["419"] = 251,["420"] = 251,["421"] = 251,["422"] = 251,["423"] = 251,["424"] = 251,["425"] = 251,["426"] = 251,["427"] = 251,["428"] = 251,["429"] = 261,["430"] = 261,["431"] = 261,["432"] = 261,["433"] = 261,["434"] = 261,["435"] = 261,["436"] = 261,["437"] = 261,["438"] = 261,["439"] = 261,["440"] = 272,["442"] = 273,["443"] = 273,["445"] = 274,["446"] = 275,["447"] = 276,["448"] = 276,["449"] = 276,["450"] = 276,["451"] = 276,["452"] = 276,["453"] = 276,["455"] = 278,["456"] = 279,["461"] = 226,["462"] = 224,["463"] = 223,["464"] = 224,["466"] = 224,["467"] = 285,["468"] = 286,["469"] = 285,["470"] = 286,["471"] = 286,["472"] = 285,["473"] = 286,["475"] = 286,["476"] = 288,["477"] = 289,["478"] = 288,["479"] = 289,["480"] = 290,["481"] = 290,["482"] = 290,["483"] = 289,["484"] = 288,["485"] = 289,["487"] = 289,["488"] = 293,["489"] = 294,["490"] = 293,["491"] = 294,["492"] = 294,["493"] = 293,["494"] = 294,["496"] = 294,["497"] = 296,["498"] = 297,["499"] = 296,["500"] = 297,["502"] = 297,["503"] = 298,["504"] = 296,["505"] = 300,["506"] = 300,["507"] = 300,["508"] = 301,["509"] = 301,["510"] = 301,["511"] = 302,["512"] = 302,["513"] = 302,["514"] = 303,["515"] = 303,["516"] = 303,["517"] = 304,["518"] = 304,["519"] = 304,["520"] = 305,["521"] = 305,["522"] = 305,["523"] = 306,["524"] = 306,["525"] = 306,["526"] = 307,["527"] = 307,["528"] = 307,["529"] = 308,["530"] = 309,["533"] = 310,["534"] = 311,["537"] = 312,["540"] = 313,["541"] = 308,["542"] = 315,["543"] = 316,["546"] = 317,["547"] = 318,["548"] = 319,["551"] = 320,["554"] = 322,["555"] = 323,["556"] = 324,["557"] = 325,["560"] = 328,["561"] = 329,["562"] = 331,["563"] = 332,["564"] = 333,["565"] = 337,["566"] = 338,["567"] = 339,["568"] = 340,["569"] = 342,["570"] = 343,["571"] = 344,["572"] = 349,["573"] = 350,["574"] = 350,["575"] = 350,["576"] = 350,["577"] = 350,["578"] = 351,["579"] = 353,["580"] = 354,["581"] = 355,["582"] = 356,["583"] = 356,["584"] = 356,["585"] = 356,["586"] = 356,["587"] = 356,["588"] = 356,["590"] = 359,["591"] = 360,["592"] = 361,["593"] = 362,["594"] = 362,["595"] = 362,["596"] = 362,["597"] = 362,["598"] = 362,["599"] = 362,["600"] = 362,["601"] = 362,["602"] = 362,["603"] = 362,["604"] = 373,["606"] = 374,["607"] = 374,["609"] = 375,["610"] = 376,["611"] = 377,["612"] = 378,["613"] = 379,["614"] = 380,["615"] = 380,["617"] = 381,["618"] = 382,["619"] = 383,["620"] = 383,["621"] = 383,["622"] = 383,["623"] = 383,["624"] = 383,["625"] = 383,["630"] = 315,["631"] = 297,["632"] = 296,["633"] = 297,["635"] = 297,["636"] = 389,["637"] = 390,["638"] = 389,["639"] = 390,["640"] = 391,["641"] = 392,["644"] = 393,["645"] = 394,["646"] = 395,["649"] = 396,["650"] = 397,["651"] = 398,["652"] = 399,["653"] = 399,["654"] = 399,["655"] = 399,["656"] = 399,["657"] = 399,["658"] = 399,["659"] = 399,["660"] = 399,["661"] = 399,["662"] = 399,["663"] = 399,["664"] = 399,["665"] = 391,["666"] = 390,["667"] = 389,["668"] = 390,["670"] = 390,["671"] = 409,["672"] = 410,["673"] = 409,["674"] = 410,["675"] = 410,["676"] = 409,["677"] = 410,["679"] = 410,["680"] = 412,["681"] = 413,["682"] = 412,["683"] = 413,["684"] = 414,["685"] = 415,["688"] = 416,["689"] = 417,["692"] = 418,["693"] = 419,["694"] = 420,["695"] = 414,["696"] = 413,["697"] = 412,["698"] = 413,["700"] = 413,["701"] = 424,["702"] = 425,["703"] = 424,["704"] = 425,["706"] = 425,["707"] = 426,["708"] = 427,["709"] = 428,["710"] = 429,["711"] = 430,["712"] = 424,["713"] = 432,["714"] = 432,["715"] = 432,["716"] = 433,["717"] = 433,["718"] = 433,["719"] = 434,["720"] = 434,["721"] = 434,["722"] = 435,["723"] = 435,["724"] = 435,["725"] = 436,["726"] = 437,["727"] = 438,["728"] = 439,["729"] = 440,["730"] = 441,["731"] = 442,["732"] = 436,["733"] = 444,["734"] = 445,["735"] = 446,["736"] = 447,["737"] = 444,["738"] = 449,["739"] = 450,["740"] = 449,["741"] = 452,["742"] = 452,["743"] = 452,["744"] = 453,["745"] = 454,["748"] = 455,["749"] = 456,["752"] = 457,["753"] = 458,["756"] = 460,["757"] = 461,["760"] = 462,["761"] = 464,["762"] = 465,["763"] = 466,["764"] = 466,["765"] = 468,["766"] = 469,["767"] = 470,["769"] = 472,["770"] = 473,["771"] = 477,["772"] = 477,["773"] = 477,["774"] = 477,["775"] = 477,["776"] = 477,["777"] = 477,["778"] = 477,["779"] = 477,["780"] = 477,["781"] = 478,["782"] = 479,["783"] = 480,["784"] = 466,["785"] = 466,["786"] = 466,["787"] = 453,["788"] = 425,["789"] = 424,["790"] = 425,["792"] = 425,["793"] = 487,["794"] = 488,["795"] = 487,["796"] = 488,["798"] = 488,["799"] = 489,["800"] = 487,["801"] = 491,["802"] = 491,["803"] = 491,["804"] = 492,["805"] = 492,["806"] = 492,["807"] = 493,["808"] = 494,["809"] = 493,["810"] = 496,["811"] = 496,["812"] = 496,["813"] = 497,["814"] = 497,["815"] = 497,["816"] = 498,["817"] = 498,["818"] = 498,["819"] = 488,["820"] = 487,["821"] = 488,["823"] = 488});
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
local spawnSlardarPuddle = ____slardar_water.spawnSlardarPuddle
local SCRIPT_PATH = "abilities/slardar/evo_slardar_tide"
local TIDE_MODS = {
    "modifier_evo_slardar_tide_innate_passive",
    "modifier_evo_slardar_tide_innate_buff",
    "modifier_evo_slardar_tide_q_buff",
    "modifier_evo_slardar_tide_q_slow_immune",
    "modifier_evo_slardar_tide_e_passive",
    "modifier_evo_slardar_tide_r_buff",
    "modifier_evo_slardar_tide_r_phantom_strike"
}
for ____, modName in ipairs(TIDE_MODS) do
    LinkLuaModifier(modName, SCRIPT_PATH, 0)
end
local function readPosSpecial(self, ab, key, fallback)
    if not ab or ab:IsNull() then
        return fallback
    end
    local v = ab:GetSpecialValueFor(key)
    return v > 0 and v or fallback
end
____exports.evo_slardar_tide_innate = __TS__Class()
local evo_slardar_tide_innate = ____exports.evo_slardar_tide_innate
evo_slardar_tide_innate.name = "evo_slardar_tide_innate"
__TS__ClassExtends(evo_slardar_tide_innate, BaseAbility)
function evo_slardar_tide_innate.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_slardar_tide_innate_passive"
end
evo_slardar_tide_innate = __TS__DecorateLegacy(
    {registerAbility(nil, "evo_slardar_tide_innate")},
    evo_slardar_tide_innate
)
____exports.evo_slardar_tide_innate = evo_slardar_tide_innate
____exports.evo_slardar_tide_innate_t3 = __TS__Class()
local evo_slardar_tide_innate_t3 = ____exports.evo_slardar_tide_innate_t3
evo_slardar_tide_innate_t3.name = "evo_slardar_tide_innate_t3"
__TS__ClassExtends(evo_slardar_tide_innate_t3, ____exports.evo_slardar_tide_innate)
evo_slardar_tide_innate_t3 = __TS__DecorateLegacy(
    {registerAbility(nil, "evo_slardar_tide_innate_t3")},
    evo_slardar_tide_innate_t3
)
____exports.evo_slardar_tide_innate_t3 = evo_slardar_tide_innate_t3
____exports.modifier_evo_slardar_tide_innate_passive = __TS__Class()
local modifier_evo_slardar_tide_innate_passive = ____exports.modifier_evo_slardar_tide_innate_passive
modifier_evo_slardar_tide_innate_passive.name = "modifier_evo_slardar_tide_innate_passive"
__TS__ClassExtends(modifier_evo_slardar_tide_innate_passive, BaseModifier)
function modifier_evo_slardar_tide_innate_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_slardar_tide_innate_passive.prototype.IsPurgable(self)
    return false
end
function modifier_evo_slardar_tide_innate_passive.prototype.RemoveOnDeath(self)
    return false
end
function modifier_evo_slardar_tide_innate_passive.prototype.OnCreated(self)
    if not IsServer() then
        return
    end
    self:StartIntervalThink(0.15)
    self:OnIntervalThink()
end
function modifier_evo_slardar_tide_innate_passive.prototype.OnRefresh(self)
    self:OnCreated()
end
function modifier_evo_slardar_tide_innate_passive.prototype.OnIntervalThink(self)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not parent or parent:IsNull() or not IsValidEntity(parent) then
        return
    end
    if not parent:IsAlive() or parent:PassivesDisabled() or not ab or ab:IsNull() then
        parent:RemoveModifierByName("modifier_evo_slardar_tide_innate_buff")
        return
    end
    if isUnitInWater(nil, parent) then
        local existing = parent:FindModifierByName("modifier_evo_slardar_tide_innate_buff")
        if not existing or existing:IsNull() or existing:GetAbility() ~= ab then
            parent:AddNewModifier(parent, ab, "modifier_evo_slardar_tide_innate_buff", {})
        end
    else
        parent:RemoveModifierByName("modifier_evo_slardar_tide_innate_buff")
    end
end
function modifier_evo_slardar_tide_innate_passive.prototype.OnDestroy(self)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if parent and not parent:IsNull() and IsValidEntity(parent) then
        parent:RemoveModifierByName("modifier_evo_slardar_tide_innate_buff")
    end
end
modifier_evo_slardar_tide_innate_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_slardar_tide_innate_passive")},
    modifier_evo_slardar_tide_innate_passive
)
____exports.modifier_evo_slardar_tide_innate_passive = modifier_evo_slardar_tide_innate_passive
____exports.modifier_evo_slardar_tide_innate_buff = __TS__Class()
local modifier_evo_slardar_tide_innate_buff = ____exports.modifier_evo_slardar_tide_innate_buff
modifier_evo_slardar_tide_innate_buff.name = "modifier_evo_slardar_tide_innate_buff"
__TS__ClassExtends(modifier_evo_slardar_tide_innate_buff, BaseModifier)
function modifier_evo_slardar_tide_innate_buff.prototype.____constructor(self, ...)
    BaseModifier.prototype.____constructor(self, ...)
    self.maxWaterMs = 650
    self.bonusMsPct = 12
    self.hpRegen = 4
    self.bonusArmor = 3
    self.msToAsPct = 18
    self.waterEvasion = 12
    self.cachedBonusAs = 0
    self.evasionActive = true
    self.lastPos = nil
end
function modifier_evo_slardar_tide_innate_buff.prototype.IsHidden(self)
    return false
end
function modifier_evo_slardar_tide_innate_buff.prototype.IsDebuff(self)
    return false
end
function modifier_evo_slardar_tide_innate_buff.prototype.IsPurgable(self)
    return false
end
function modifier_evo_slardar_tide_innate_buff.prototype.GetTexture(self)
    return "slardar_seaborn_sentinel"
end
function modifier_evo_slardar_tide_innate_buff.prototype.OnCreated(self)
    local ab = self:GetAbility()
    self.maxWaterMs = readPosSpecial(nil, ab, "max_water_ms", 650)
    self.bonusMsPct = readPosSpecial(nil, ab, "bonus_ms_pct", 12)
    self.hpRegen = readPosSpecial(nil, ab, "hp_regen", 4)
    self.bonusArmor = readPosSpecial(nil, ab, "bonus_armor", 3)
    self.msToAsPct = readPosSpecial(nil, ab, "ms_to_as_pct", 18)
    self.waterEvasion = readPosSpecial(nil, ab, "water_evasion", 12)
    self.cachedBonusAs = 0
    self.evasionActive = true
    self.lastPos = nil
    self:SetHasCustomTransmitterData(true)
    if not IsServer() then
        return
    end
    self:StartIntervalThink(0.15)
    self:OnIntervalThink()
end
function modifier_evo_slardar_tide_innate_buff.prototype.OnRefresh(self)
    self:OnCreated()
end
function modifier_evo_slardar_tide_innate_buff.prototype.OnIntervalThink(self)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not isValidSlardarUnit(nil, parent) then
        return
    end
    local pos = parent:GetAbsOrigin()
    local ____table_lastPos_0
    if self.lastPos then
        ____table_lastPos_0 = pos:__sub(self.lastPos):Length2D() > 3
    else
        ____table_lastPos_0 = false
    end
    local moved = ____table_lastPos_0
    self.lastPos = pos
    local nextEvasion = isUnitInWater(nil, parent) or moved
    local nextAs = math.floor(parent:GetIdealSpeed() * ((self.msToAsPct or 18) / 100))
    if nextAs ~= self.cachedBonusAs or nextEvasion ~= self.evasionActive then
        self.cachedBonusAs = nextAs
        self.evasionActive = nextEvasion
        self:SendBuffRefreshToClients()
    end
end
function modifier_evo_slardar_tide_innate_buff.prototype.AddCustomTransmitterData(self)
    return {bonusAs = self.cachedBonusAs or 0, evasion = self.evasionActive and 1 or 0}
end
function modifier_evo_slardar_tide_innate_buff.prototype.HandleCustomTransmitterData(self, data)
    self.cachedBonusAs = data.bonusAs or 0
    self.evasionActive = (data.evasion or 1) == 1
end
function modifier_evo_slardar_tide_innate_buff.prototype.DeclareFunctions(self)
    return df(nil, {
        "MODIFIER_PROPERTY_MOVESPEED_LIMIT",
        "MODIFIER_PROPERTY_IGNORE_MOVESPEED_LIMIT",
        "MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE",
        "MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT",
        "MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS",
        "MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT",
        "MODIFIER_PROPERTY_EVASION_CONSTANT"
    })
end
function modifier_evo_slardar_tide_innate_buff.prototype.GetModifierMoveSpeed_Limit(self)
    return self.maxWaterMs or 650
end
function modifier_evo_slardar_tide_innate_buff.prototype.GetModifierIgnoreMovespeedLimit(self)
    return 1
end
function modifier_evo_slardar_tide_innate_buff.prototype.GetModifierMoveSpeedBonus_Percentage(self)
    return self.bonusMsPct or 12
end
function modifier_evo_slardar_tide_innate_buff.prototype.GetModifierConstantHealthRegen(self)
    return self.hpRegen or 4
end
function modifier_evo_slardar_tide_innate_buff.prototype.GetModifierPhysicalArmorBonus(self)
    return self.bonusArmor or 3
end
function modifier_evo_slardar_tide_innate_buff.prototype.GetModifierAttackSpeedBonus_Constant(self)
    return self.cachedBonusAs or 0
end
function modifier_evo_slardar_tide_innate_buff.prototype.GetModifierEvasion_Constant(self)
    return self.evasionActive and (self.waterEvasion or 12) or 0
end
modifier_evo_slardar_tide_innate_buff = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_slardar_tide_innate_buff")},
    modifier_evo_slardar_tide_innate_buff
)
____exports.modifier_evo_slardar_tide_innate_buff = modifier_evo_slardar_tide_innate_buff
____exports.evo_slardar_tide_q = __TS__Class()
local evo_slardar_tide_q = ____exports.evo_slardar_tide_q
evo_slardar_tide_q.name = "evo_slardar_tide_q"
__TS__ClassExtends(evo_slardar_tide_q, BaseAbility)
function evo_slardar_tide_q.prototype.OnSpellStart(self)
    if not IsServer() then
        return
    end
    local caster = self:GetCaster()
    if not isValidSlardarUnit(nil, caster) then
        return
    end
    local duration = self:GetSpecialValueFor("duration") or 4
    local slowImmuneDur = self:GetSpecialValueFor("slow_immune_duration") or 2.5
    caster:EmitSound("Hero_Slardar.Sprint")
    caster:AddNewModifier(caster, self, "modifier_evo_slardar_tide_q_buff", {duration = duration})
    caster:AddNewModifier(caster, self, "modifier_evo_slardar_tide_q_slow_immune", {duration = slowImmuneDur})
end
evo_slardar_tide_q = __TS__DecorateLegacy(
    {registerAbility(nil, "evo_slardar_tide_q")},
    evo_slardar_tide_q
)
____exports.evo_slardar_tide_q = evo_slardar_tide_q
____exports.evo_slardar_tide_q_t3 = __TS__Class()
local evo_slardar_tide_q_t3 = ____exports.evo_slardar_tide_q_t3
evo_slardar_tide_q_t3.name = "evo_slardar_tide_q_t3"
__TS__ClassExtends(evo_slardar_tide_q_t3, ____exports.evo_slardar_tide_q)
evo_slardar_tide_q_t3 = __TS__DecorateLegacy(
    {registerAbility(nil, "evo_slardar_tide_q_t3")},
    evo_slardar_tide_q_t3
)
____exports.evo_slardar_tide_q_t3 = evo_slardar_tide_q_t3
____exports.modifier_evo_slardar_tide_q_buff = __TS__Class()
local modifier_evo_slardar_tide_q_buff = ____exports.modifier_evo_slardar_tide_q_buff
modifier_evo_slardar_tide_q_buff.name = "modifier_evo_slardar_tide_q_buff"
__TS__ClassExtends(modifier_evo_slardar_tide_q_buff, BaseModifier)
function modifier_evo_slardar_tide_q_buff.prototype.____constructor(self, ...)
    BaseModifier.prototype.____constructor(self, ...)
    self.bonusMsPct = 15
    self.inWater = false
end
function modifier_evo_slardar_tide_q_buff.prototype.IsHidden(self)
    return false
end
function modifier_evo_slardar_tide_q_buff.prototype.IsDebuff(self)
    return false
end
function modifier_evo_slardar_tide_q_buff.prototype.IsPurgable(self)
    return true
end
function modifier_evo_slardar_tide_q_buff.prototype.GetTexture(self)
    return "slardar_sprint"
end
function modifier_evo_slardar_tide_q_buff.prototype.GetEffectName(self)
    return "particles/units/heroes/hero_slardar/slardar_sprint.vpcf"
end
function modifier_evo_slardar_tide_q_buff.prototype.GetEffectAttachType(self)
    return 1
end
function modifier_evo_slardar_tide_q_buff.prototype.OnCreated(self)
    self.bonusMsPct = readPosSpecial(
        nil,
        self:GetAbility(),
        "bonus_ms_pct",
        15
    )
    self.inWater = false
    self:SetHasCustomTransmitterData(true)
    if not IsServer() then
        return
    end
    self:StartIntervalThink(0.15)
    self:OnIntervalThink()
end
function modifier_evo_slardar_tide_q_buff.prototype.OnRefresh(self)
    self:OnCreated()
end
function modifier_evo_slardar_tide_q_buff.prototype.OnIntervalThink(self)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not isValidSlardarUnit(nil, parent) then
        return
    end
    local wet = isUnitInWater(nil, parent)
    if wet ~= self.inWater then
        self.inWater = wet
        self:SendBuffRefreshToClients()
    end
end
function modifier_evo_slardar_tide_q_buff.prototype.AddCustomTransmitterData(self)
    return {wet = self.inWater and 1 or 0}
end
function modifier_evo_slardar_tide_q_buff.prototype.HandleCustomTransmitterData(self, data)
    self.inWater = (data.wet or 0) == 1
end
function modifier_evo_slardar_tide_q_buff.prototype.CheckState(self)
    return ds(nil, {"MODIFIER_STATE_NO_UNIT_COLLISION"})
end
function modifier_evo_slardar_tide_q_buff.prototype.DeclareFunctions(self)
    return df(nil, {"MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE"})
end
function modifier_evo_slardar_tide_q_buff.prototype.GetModifierMoveSpeedBonus_Percentage(self)
    local base = self.bonusMsPct or 15
    return self.inWater and base * 2 or base
end
modifier_evo_slardar_tide_q_buff = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_slardar_tide_q_buff")},
    modifier_evo_slardar_tide_q_buff
)
____exports.modifier_evo_slardar_tide_q_buff = modifier_evo_slardar_tide_q_buff
____exports.modifier_evo_slardar_tide_q_slow_immune = __TS__Class()
local modifier_evo_slardar_tide_q_slow_immune = ____exports.modifier_evo_slardar_tide_q_slow_immune
modifier_evo_slardar_tide_q_slow_immune.name = "modifier_evo_slardar_tide_q_slow_immune"
__TS__ClassExtends(modifier_evo_slardar_tide_q_slow_immune, BaseModifier)
function modifier_evo_slardar_tide_q_slow_immune.prototype.IsHidden(self)
    return false
end
function modifier_evo_slardar_tide_q_slow_immune.prototype.IsDebuff(self)
    return false
end
function modifier_evo_slardar_tide_q_slow_immune.prototype.IsPurgable(self)
    return true
end
function modifier_evo_slardar_tide_q_slow_immune.prototype.GetTexture(self)
    return "slardar_sprint"
end
function modifier_evo_slardar_tide_q_slow_immune.prototype.CheckState(self)
    return ds(nil, {"MODIFIER_STATE_UNSLOWABLE"})
end
function modifier_evo_slardar_tide_q_slow_immune.prototype.DeclareFunctions(self)
    return df(nil, {"MODIFIER_PROPERTY_SLOW_RESISTANCE_STACKING"})
end
function modifier_evo_slardar_tide_q_slow_immune.prototype.GetModifierSlowResistance_Stacking(self)
    return 100
end
modifier_evo_slardar_tide_q_slow_immune = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_slardar_tide_q_slow_immune")},
    modifier_evo_slardar_tide_q_slow_immune
)
____exports.modifier_evo_slardar_tide_q_slow_immune = modifier_evo_slardar_tide_q_slow_immune
____exports.evo_slardar_tide_w = __TS__Class()
local evo_slardar_tide_w = ____exports.evo_slardar_tide_w
evo_slardar_tide_w.name = "evo_slardar_tide_w"
__TS__ClassExtends(evo_slardar_tide_w, BaseAbility)
function evo_slardar_tide_w.prototype.GetAOERadius(self)
    return self:GetSpecialValueFor("radius") or 325
end
function evo_slardar_tide_w.prototype.OnSpellStart(self)
    if not IsServer() then
        return
    end
    local caster = self:GetCaster()
    if not isValidSlardarUnit(nil, caster) then
        return
    end
    local pos = caster:GetAbsOrigin()
    local radius = self:GetSpecialValueFor("radius") or 325
    local baseDmg = self:GetSpecialValueFor("base_damage")
    local msPct = self:GetSpecialValueFor("ms_damage_pct") / 100
    local creepMult = self:GetSpecialValueFor("creep_mult") or 1.5
    local stunDur = self:GetSpecialValueFor("stun_duration") or 0.85
    local puddleRadius = self:GetSpecialValueFor("puddle_radius") or 400
    local puddleDur = self:GetSpecialValueFor("puddle_duration") or 5.5
    local rawDmg = baseDmg + caster:GetIdealSpeed() * msPct
    caster:EmitSound("Hero_Slardar.Slithereen_Crush")
    local pfx = ParticleManager:CreateParticle("particles/units/heroes/hero_slardar/slardar_crush.vpcf", 8, caster)
    ParticleManager:SetParticleControl(pfx, 0, pos)
    ParticleManager:SetParticleControl(
        pfx,
        1,
        Vector(radius, radius, radius)
    )
    ParticleManager:ReleaseParticleIndex(pfx)
    spawnSlardarPuddle(
        nil,
        caster,
        self,
        pos,
        {
            radius = puddleRadius,
            duration = puddleDur,
            slowPct = 0,
            pullDelay = 0,
            pullDuration = 0,
            pullSpeed = 0,
            isSlime = false
        }
    )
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
                goto __continue76
            end
            local dmg = not enemy:IsHero() and rawDmg * creepMult or rawDmg
            if dmg > 0 then
                ApplyDamage({
                    victim = enemy,
                    attacker = caster,
                    ability = self,
                    damage = dmg,
                    damage_type = 1
                })
            end
            if enemy:IsAlive() then
                enemy:AddNewModifier(caster, self, "modifier_stunned", {duration = stunDur})
            end
        end
        ::__continue76::
    end
end
evo_slardar_tide_w = __TS__DecorateLegacy(
    {registerAbility(nil, "evo_slardar_tide_w")},
    evo_slardar_tide_w
)
____exports.evo_slardar_tide_w = evo_slardar_tide_w
____exports.evo_slardar_tide_w_t3 = __TS__Class()
local evo_slardar_tide_w_t3 = ____exports.evo_slardar_tide_w_t3
evo_slardar_tide_w_t3.name = "evo_slardar_tide_w_t3"
__TS__ClassExtends(evo_slardar_tide_w_t3, ____exports.evo_slardar_tide_w)
evo_slardar_tide_w_t3 = __TS__DecorateLegacy(
    {registerAbility(nil, "evo_slardar_tide_w_t3")},
    evo_slardar_tide_w_t3
)
____exports.evo_slardar_tide_w_t3 = evo_slardar_tide_w_t3
____exports.evo_slardar_tide_e = __TS__Class()
local evo_slardar_tide_e = ____exports.evo_slardar_tide_e
evo_slardar_tide_e.name = "evo_slardar_tide_e"
__TS__ClassExtends(evo_slardar_tide_e, BaseAbility)
function evo_slardar_tide_e.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_slardar_tide_e_passive"
end
evo_slardar_tide_e = __TS__DecorateLegacy(
    {registerAbility(nil, "evo_slardar_tide_e")},
    evo_slardar_tide_e
)
____exports.evo_slardar_tide_e = evo_slardar_tide_e
____exports.evo_slardar_tide_e_t3 = __TS__Class()
local evo_slardar_tide_e_t3 = ____exports.evo_slardar_tide_e_t3
evo_slardar_tide_e_t3.name = "evo_slardar_tide_e_t3"
__TS__ClassExtends(evo_slardar_tide_e_t3, ____exports.evo_slardar_tide_e)
evo_slardar_tide_e_t3 = __TS__DecorateLegacy(
    {registerAbility(nil, "evo_slardar_tide_e_t3")},
    evo_slardar_tide_e_t3
)
____exports.evo_slardar_tide_e_t3 = evo_slardar_tide_e_t3
____exports.modifier_evo_slardar_tide_e_passive = __TS__Class()
local modifier_evo_slardar_tide_e_passive = ____exports.modifier_evo_slardar_tide_e_passive
modifier_evo_slardar_tide_e_passive.name = "modifier_evo_slardar_tide_e_passive"
__TS__ClassExtends(modifier_evo_slardar_tide_e_passive, BaseModifier)
function modifier_evo_slardar_tide_e_passive.prototype.____constructor(self, ...)
    BaseModifier.prototype.____constructor(self, ...)
    self.attackCount = 0
end
function modifier_evo_slardar_tide_e_passive.prototype.IsHidden(self)
    return self:GetStackCount() <= 0
end
function modifier_evo_slardar_tide_e_passive.prototype.IsDebuff(self)
    return false
end
function modifier_evo_slardar_tide_e_passive.prototype.IsPurgable(self)
    return false
end
function modifier_evo_slardar_tide_e_passive.prototype.RemoveOnDeath(self)
    return false
end
function modifier_evo_slardar_tide_e_passive.prototype.GetTexture(self)
    return "slardar_bash"
end
function modifier_evo_slardar_tide_e_passive.prototype.OnCreated(self)
    self.attackCount = 0
end
function modifier_evo_slardar_tide_e_passive.prototype.OnRefresh(self)
    self.attackCount = self.attackCount or 0
end
function modifier_evo_slardar_tide_e_passive.prototype.DeclareFunctions(self)
    return df(nil, {"MODIFIER_EVENT_ON_ATTACK_LANDED"})
end
function modifier_evo_slardar_tide_e_passive.prototype.OnAttackLanded(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not isValidSlardarUnit(nil, parent) or event.attacker ~= parent or parent:PassivesDisabled() then
        return
    end
    if not isValidSlardarEnemy(nil, parent, event.target) then
        return
    end
    self:recordAttackHit(event.target)
end
function modifier_evo_slardar_tide_e_passive.prototype.recordAttackHit(self, target)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not isValidSlardarUnit(nil, parent) or parent:PassivesDisabled() or not isValidSlardarEnemy(nil, parent, target) then
        return
    end
    if not ab or ab:IsNull() or ab:GetLevel() <= 0 then
        return
    end
    local req = ab:GetSpecialValueFor("attacks_required") or 4
    self.attackCount = (self.attackCount or 0) + 1
    if self.attackCount < req then
        self:SetStackCount(self.attackCount)
        return
    end
    self.attackCount = 0
    self:SetStackCount(0)
    local agi = parent:IsRealHero() and parent:GetAgility() or 0
    local ms = parent:GetIdealSpeed()
    local bonusDmg = ab:GetSpecialValueFor("base_damage") + agi * (ab:GetSpecialValueFor("agi_damage_pct") / 100) + ms * (ab:GetSpecialValueFor("ms_damage_pct") / 100)
    local creepMult = ab:GetSpecialValueFor("creep_mult") or 1.5
    local stunDur = ab:GetSpecialValueFor("bash_duration") or 0.7
    local waveRadius = ab:GetSpecialValueFor("wave_radius") or 275
    local waveBackDist = ab:GetSpecialValueFor("wave_back_distance") or 350
    local targetPos = target:GetAbsOrigin()
    target:EmitSound("Hero_Slardar.Bash")
    local pfx = ParticleManager:CreateParticle("particles/units/heroes/hero_slardar/slardar_crush.vpcf", 8, parent)
    ParticleManager:SetParticleControl(pfx, 0, targetPos)
    ParticleManager:SetParticleControl(
        pfx,
        1,
        Vector(waveRadius, waveRadius, waveRadius)
    )
    ParticleManager:ReleaseParticleIndex(pfx)
    target:AddNewModifier(parent, ab, "modifier_stunned", {duration = stunDur})
    local mainDmg = not target:IsHero() and bonusDmg * creepMult or bonusDmg
    if mainDmg > 0 then
        ApplyDamage({
            victim = target,
            attacker = parent,
            ability = ab,
            damage = mainDmg,
            damage_type = 1
        })
    end
    local dirRaw = targetPos:__sub(parent:GetAbsOrigin())
    dirRaw.z = 0
    local dir = dirRaw:Length2D() > 1 and dirRaw:Normalized() or parent:GetForwardVector()
    local candidates = FindUnitsInRadius(
        parent:GetTeamNumber(),
        targetPos,
        nil,
        waveRadius + waveBackDist,
        2,
        1 + 18,
        0,
        0,
        false
    )
    for ____, enemy in ipairs(candidates) do
        do
            if enemy == target or not isValidSlardarEnemy(nil, parent, enemy) then
                goto __continue100
            end
            local rel = enemy:GetAbsOrigin():__sub(targetPos)
            rel.z = 0
            local dist = rel:Length2D()
            local proj = rel.x * dir.x + rel.y * dir.y
            local perp = math.abs(rel.x * -dir.y + rel.y * dir.x)
            if dist > waveRadius and not (proj >= 0 and proj <= waveBackDist and perp <= waveRadius * 0.65) then
                goto __continue100
            end
            local waveDmg = not enemy:IsHero() and bonusDmg * creepMult or bonusDmg
            if waveDmg > 0 then
                ApplyDamage({
                    victim = enemy,
                    attacker = parent,
                    ability = ab,
                    damage = waveDmg,
                    damage_type = 1
                })
            end
        end
        ::__continue100::
    end
end
modifier_evo_slardar_tide_e_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_slardar_tide_e_passive")},
    modifier_evo_slardar_tide_e_passive
)
____exports.modifier_evo_slardar_tide_e_passive = modifier_evo_slardar_tide_e_passive
____exports.evo_slardar_tide_d = __TS__Class()
local evo_slardar_tide_d = ____exports.evo_slardar_tide_d
evo_slardar_tide_d.name = "evo_slardar_tide_d"
__TS__ClassExtends(evo_slardar_tide_d, BaseAbility)
function evo_slardar_tide_d.prototype.OnSpellStart(self)
    if not IsServer() then
        return
    end
    local caster = self:GetCaster()
    local target = self:GetCursorTarget()
    if not isValidSlardarEnemy(nil, caster, target) or target:TriggerSpellAbsorb(self) then
        return
    end
    local duration = self:GetSpecialValueFor("duration") or 9
    local armorReduction = self:GetSpecialValueFor("armor_reduction")
    target:EmitSound("Hero_Slardar.Amplify_Damage")
    applySlardarMark(
        nil,
        caster,
        target,
        self,
        {
            duration = duration,
            armorReduction = armorReduction,
            dmgAmpPct = 0,
            isSlime = false,
            texture = "slardar_amplify_damage"
        }
    )
end
evo_slardar_tide_d = __TS__DecorateLegacy(
    {registerAbility(nil, "evo_slardar_tide_d")},
    evo_slardar_tide_d
)
____exports.evo_slardar_tide_d = evo_slardar_tide_d
____exports.evo_slardar_tide_d_t3 = __TS__Class()
local evo_slardar_tide_d_t3 = ____exports.evo_slardar_tide_d_t3
evo_slardar_tide_d_t3.name = "evo_slardar_tide_d_t3"
__TS__ClassExtends(evo_slardar_tide_d_t3, ____exports.evo_slardar_tide_d)
evo_slardar_tide_d_t3 = __TS__DecorateLegacy(
    {registerAbility(nil, "evo_slardar_tide_d_t3")},
    evo_slardar_tide_d_t3
)
____exports.evo_slardar_tide_d_t3 = evo_slardar_tide_d_t3
____exports.evo_slardar_tide_r = __TS__Class()
local evo_slardar_tide_r = ____exports.evo_slardar_tide_r
evo_slardar_tide_r.name = "evo_slardar_tide_r"
__TS__ClassExtends(evo_slardar_tide_r, BaseAbility)
function evo_slardar_tide_r.prototype.OnSpellStart(self)
    if not IsServer() then
        return
    end
    local caster = self:GetCaster()
    if not isValidSlardarUnit(nil, caster) then
        return
    end
    local duration = self:GetSpecialValueFor("duration") or 25
    caster:EmitSound("Hero_Slardar.Sprint")
    caster:AddNewModifier(caster, self, "modifier_evo_slardar_tide_r_buff", {duration = duration})
end
evo_slardar_tide_r = __TS__DecorateLegacy(
    {registerAbility(nil, "evo_slardar_tide_r")},
    evo_slardar_tide_r
)
____exports.evo_slardar_tide_r = evo_slardar_tide_r
____exports.modifier_evo_slardar_tide_r_buff = __TS__Class()
local modifier_evo_slardar_tide_r_buff = ____exports.modifier_evo_slardar_tide_r_buff
modifier_evo_slardar_tide_r_buff.name = "modifier_evo_slardar_tide_r_buff"
__TS__ClassExtends(modifier_evo_slardar_tide_r_buff, BaseModifier)
function modifier_evo_slardar_tide_r_buff.prototype.____constructor(self, ...)
    BaseModifier.prototype.____constructor(self, ...)
    self.bonusAs = 20
    self.phantomInterval = 3
    self.phantomDamagePct = 60
    self.attackCounter = 0
    self.isPhantomAttacking = false
end
function modifier_evo_slardar_tide_r_buff.prototype.IsHidden(self)
    return false
end
function modifier_evo_slardar_tide_r_buff.prototype.IsDebuff(self)
    return false
end
function modifier_evo_slardar_tide_r_buff.prototype.IsPurgable(self)
    return false
end
function modifier_evo_slardar_tide_r_buff.prototype.GetTexture(self)
    return "naga_siren_rip_tide"
end
function modifier_evo_slardar_tide_r_buff.prototype.OnCreated(self)
    local ab = self:GetAbility()
    self.bonusAs = readPosSpecial(nil, ab, "bonus_attack_speed", 20)
    self.phantomInterval = readPosSpecial(nil, ab, "phantom_interval", 3)
    self.phantomDamagePct = readPosSpecial(nil, ab, "phantom_damage_pct", 60)
    self.attackCounter = 0
    self.isPhantomAttacking = false
end
function modifier_evo_slardar_tide_r_buff.prototype.OnRefresh(self)
    local prev = self.attackCounter or 0
    self:OnCreated()
    self.attackCounter = prev
end
function modifier_evo_slardar_tide_r_buff.prototype.DeclareFunctions(self)
    return df(nil, {"MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT", "MODIFIER_EVENT_ON_ATTACK_LANDED"})
end
function modifier_evo_slardar_tide_r_buff.prototype.GetModifierAttackSpeedBonus_Constant(self)
    return self.bonusAs or 20
end
function modifier_evo_slardar_tide_r_buff.prototype.OnAttackLanded(self, event)
    if not IsServer() or self.isPhantomAttacking then
        return
    end
    local parent = self:GetParent()
    if not isValidSlardarUnit(nil, parent) or event.attacker ~= parent then
        return
    end
    local target = event.target
    if not isValidSlardarEnemy(nil, parent, target) then
        return
    end
    self.attackCounter = (self.attackCounter or 0) + 1
    if self.attackCounter < (self.phantomInterval or 3) then
        return
    end
    self.attackCounter = 0
    local ab = self:GetAbility()
    local pct = self.phantomDamagePct or 60
    GameRules:GetGameModeEntity():SetContextThink(
        DoUniqueString("evo_slardar_tide_phantom"),
        function()
            if self:IsNull() or not isValidSlardarUnit(nil, parent) or not isValidSlardarEnemy(nil, parent, target) then
                return nil
            end
            self.isPhantomAttacking = true
            parent:AddNewModifier(parent, ab, "modifier_evo_slardar_tide_r_phantom_strike", {duration = 0.1, phantom_damage_pct = pct})
            parent:PerformAttack(
                target,
                true,
                true,
                true,
                true,
                false,
                false,
                true
            )
            parent:RemoveModifierByName("modifier_evo_slardar_tide_r_phantom_strike")
            self.isPhantomAttacking = false
            return nil
        end,
        0.12
    )
end
modifier_evo_slardar_tide_r_buff = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_slardar_tide_r_buff")},
    modifier_evo_slardar_tide_r_buff
)
____exports.modifier_evo_slardar_tide_r_buff = modifier_evo_slardar_tide_r_buff
____exports.modifier_evo_slardar_tide_r_phantom_strike = __TS__Class()
local modifier_evo_slardar_tide_r_phantom_strike = ____exports.modifier_evo_slardar_tide_r_phantom_strike
modifier_evo_slardar_tide_r_phantom_strike.name = "modifier_evo_slardar_tide_r_phantom_strike"
__TS__ClassExtends(modifier_evo_slardar_tide_r_phantom_strike, BaseModifier)
function modifier_evo_slardar_tide_r_phantom_strike.prototype.____constructor(self, ...)
    BaseModifier.prototype.____constructor(self, ...)
    self.phantomDamagePct = 60
end
function modifier_evo_slardar_tide_r_phantom_strike.prototype.IsHidden(self)
    return true
end
function modifier_evo_slardar_tide_r_phantom_strike.prototype.IsPurgable(self)
    return false
end
function modifier_evo_slardar_tide_r_phantom_strike.prototype.OnCreated(self, params)
    self.phantomDamagePct = params and params.phantom_damage_pct ~= nil and params.phantom_damage_pct or 60
end
function modifier_evo_slardar_tide_r_phantom_strike.prototype.OnRefresh(self, params)
    self:OnCreated(params)
end
function modifier_evo_slardar_tide_r_phantom_strike.prototype.DeclareFunctions(self)
    return df(nil, {"MODIFIER_PROPERTY_DAMAGEOUTGOING_PERCENTAGE"})
end
function modifier_evo_slardar_tide_r_phantom_strike.prototype.GetModifierDamageOutgoing_Percentage(self)
    return (self.phantomDamagePct or 60) - 100
end
modifier_evo_slardar_tide_r_phantom_strike = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_slardar_tide_r_phantom_strike")},
    modifier_evo_slardar_tide_r_phantom_strike
)
____exports.modifier_evo_slardar_tide_r_phantom_strike = modifier_evo_slardar_tide_r_phantom_strike
return ____exports
