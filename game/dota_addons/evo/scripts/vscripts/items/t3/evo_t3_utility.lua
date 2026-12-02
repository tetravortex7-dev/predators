local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local __TS__ClassExtends = ____lualib.__TS__ClassExtends
local __TS__DecorateLegacy = ____lualib.__TS__DecorateLegacy
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["8"] = 1,["9"] = 1,["10"] = 1,["11"] = 1,["12"] = 1,["13"] = 1,["14"] = 1,["15"] = 2,["16"] = 2,["17"] = 2,["18"] = 4,["19"] = 5,["20"] = 7,["21"] = 8,["22"] = 9,["23"] = 10,["24"] = 11,["25"] = 12,["26"] = 13,["27"] = 14,["28"] = 15,["29"] = 20,["30"] = 21,["31"] = 20,["32"] = 24,["33"] = 25,["34"] = 25,["36"] = 26,["38"] = 27,["39"] = 27,["40"] = 28,["41"] = 29,["42"] = 30,["44"] = 27,["47"] = 33,["48"] = 24,["49"] = 36,["50"] = 37,["51"] = 37,["52"] = 37,["53"] = 37,["54"] = 37,["55"] = 37,["56"] = 37,["57"] = 37,["58"] = 37,["59"] = 37,["60"] = 37,["61"] = 36,["62"] = 40,["63"] = 41,["64"] = 40,["65"] = 41,["66"] = 42,["67"] = 42,["68"] = 42,["69"] = 41,["70"] = 40,["71"] = 41,["73"] = 41,["74"] = 45,["75"] = 46,["76"] = 45,["77"] = 46,["78"] = 53,["79"] = 53,["80"] = 53,["81"] = 54,["82"] = 54,["83"] = 54,["84"] = 55,["85"] = 55,["86"] = 55,["87"] = 56,["88"] = 56,["89"] = 56,["90"] = 57,["91"] = 57,["92"] = 57,["93"] = 58,["94"] = 58,["95"] = 58,["96"] = 59,["97"] = 60,["98"] = 61,["99"] = 62,["100"] = 63,["101"] = 64,["102"] = 65,["103"] = 66,["104"] = 67,["107"] = 68,["108"] = 68,["109"] = 68,["110"] = 68,["111"] = 68,["112"] = 68,["113"] = 68,["114"] = 69,["115"] = 69,["117"] = 59,["118"] = 71,["119"] = 71,["120"] = 71,["121"] = 72,["122"] = 73,["123"] = 73,["124"] = 73,["125"] = 73,["126"] = 73,["127"] = 73,["128"] = 73,["129"] = 72,["130"] = 75,["131"] = 75,["132"] = 75,["133"] = 76,["134"] = 76,["135"] = 76,["136"] = 77,["137"] = 77,["138"] = 77,["139"] = 78,["140"] = 78,["141"] = 78,["142"] = 79,["143"] = 80,["146"] = 81,["147"] = 82,["148"] = 83,["151"] = 84,["154"] = 85,["155"] = 86,["158"] = 87,["161"] = 88,["162"] = 89,["163"] = 90,["164"] = 90,["165"] = 90,["166"] = 90,["167"] = 90,["168"] = 90,["169"] = 90,["170"] = 91,["171"] = 92,["172"] = 92,["176"] = 95,["177"] = 96,["178"] = 96,["179"] = 96,["181"] = 97,["182"] = 98,["183"] = 98,["184"] = 98,["186"] = 79,["187"] = 46,["188"] = 45,["189"] = 46,["191"] = 46,["192"] = 102,["193"] = 103,["194"] = 102,["195"] = 103,["196"] = 104,["197"] = 104,["198"] = 104,["199"] = 103,["200"] = 102,["201"] = 103,["203"] = 103,["204"] = 107,["205"] = 108,["206"] = 107,["207"] = 108,["208"] = 112,["209"] = 112,["210"] = 112,["211"] = 113,["212"] = 113,["213"] = 113,["214"] = 114,["215"] = 114,["216"] = 114,["217"] = 115,["218"] = 116,["219"] = 117,["220"] = 118,["221"] = 119,["222"] = 115,["223"] = 121,["224"] = 121,["225"] = 121,["226"] = 122,["227"] = 123,["228"] = 123,["229"] = 123,["230"] = 123,["231"] = 123,["232"] = 122,["233"] = 125,["234"] = 125,["235"] = 125,["236"] = 126,["237"] = 126,["238"] = 126,["239"] = 127,["240"] = 128,["243"] = 129,["244"] = 130,["245"] = 131,["248"] = 132,["251"] = 133,["252"] = 134,["255"] = 135,["258"] = 136,["259"] = 127,["260"] = 108,["261"] = 107,["262"] = 108,["264"] = 108,["265"] = 140,["266"] = 141,["267"] = 140,["268"] = 141,["269"] = 145,["270"] = 145,["271"] = 145,["272"] = 146,["273"] = 146,["274"] = 146,["275"] = 147,["276"] = 147,["277"] = 147,["278"] = 148,["279"] = 148,["280"] = 148,["281"] = 149,["282"] = 149,["283"] = 149,["284"] = 149,["286"] = 149,["287"] = 150,["288"] = 150,["289"] = 150,["290"] = 151,["291"] = 152,["292"] = 153,["293"] = 154,["294"] = 155,["295"] = 151,["296"] = 157,["297"] = 158,["298"] = 158,["299"] = 158,["300"] = 158,["301"] = 158,["302"] = 158,["303"] = 157,["304"] = 160,["305"] = 160,["306"] = 160,["307"] = 161,["308"] = 161,["309"] = 161,["310"] = 162,["311"] = 162,["312"] = 162,["313"] = 163,["314"] = 163,["315"] = 163,["316"] = 164,["317"] = 165,["320"] = 166,["321"] = 167,["322"] = 168,["323"] = 169,["326"] = 170,["327"] = 170,["328"] = 170,["329"] = 170,["330"] = 170,["331"] = 170,["332"] = 170,["333"] = 164,["334"] = 141,["335"] = 140,["336"] = 141,["338"] = 141,["339"] = 174,["340"] = 175,["341"] = 174,["342"] = 175,["343"] = 176,["344"] = 176,["345"] = 176,["346"] = 177,["347"] = 177,["348"] = 177,["349"] = 178,["350"] = 179,["351"] = 180,["352"] = 180,["354"] = 181,["355"] = 182,["356"] = 183,["357"] = 184,["358"] = 184,["362"] = 187,["363"] = 178,["364"] = 189,["365"] = 190,["366"] = 191,["367"] = 192,["368"] = 193,["369"] = 193,["370"] = 193,["372"] = 193,["374"] = 193,["375"] = 194,["377"] = 196,["378"] = 189,["379"] = 198,["380"] = 199,["383"] = 200,["384"] = 201,["387"] = 202,["388"] = 203,["391"] = 204,["392"] = 205,["393"] = 206,["394"] = 207,["395"] = 207,["397"] = 198,["398"] = 175,["399"] = 174,["400"] = 175,["402"] = 175,["403"] = 211,["404"] = 212,["405"] = 211,["406"] = 212,["407"] = 218,["408"] = 218,["409"] = 218,["410"] = 219,["411"] = 219,["412"] = 219,["413"] = 220,["414"] = 220,["415"] = 220,["416"] = 221,["417"] = 221,["418"] = 221,["419"] = 222,["420"] = 223,["421"] = 224,["424"] = 225,["425"] = 226,["426"] = 222,["427"] = 228,["428"] = 228,["429"] = 228,["430"] = 229,["431"] = 230,["432"] = 231,["433"] = 232,["434"] = 233,["435"] = 234,["436"] = 235,["437"] = 229,["438"] = 237,["439"] = 238,["440"] = 238,["441"] = 238,["442"] = 238,["443"] = 238,["444"] = 238,["445"] = 238,["446"] = 237,["447"] = 240,["448"] = 241,["449"] = 242,["450"] = 242,["452"] = 243,["453"] = 240,["454"] = 245,["455"] = 245,["456"] = 245,["457"] = 246,["458"] = 246,["459"] = 246,["460"] = 247,["461"] = 247,["462"] = 247,["463"] = 248,["464"] = 248,["465"] = 248,["466"] = 212,["467"] = 211,["468"] = 212,["470"] = 212,["471"] = 251,["472"] = 252,["473"] = 251,["474"] = 252,["475"] = 253,["476"] = 253,["477"] = 253,["478"] = 254,["479"] = 255,["482"] = 256,["483"] = 257,["486"] = 258,["487"] = 259,["488"] = 260,["489"] = 260,["490"] = 260,["491"] = 260,["492"] = 260,["494"] = 261,["495"] = 261,["497"] = 262,["498"] = 263,["499"] = 263,["500"] = 263,["501"] = 263,["502"] = 263,["503"] = 263,["504"] = 263,["508"] = 265,["509"] = 254,["510"] = 252,["511"] = 251,["512"] = 252,["514"] = 252,["515"] = 269,["516"] = 270,["517"] = 269,["518"] = 270,["519"] = 274,["520"] = 274,["521"] = 274,["522"] = 275,["523"] = 275,["524"] = 275,["525"] = 276,["526"] = 276,["527"] = 276,["528"] = 277,["529"] = 278,["530"] = 279,["531"] = 280,["532"] = 281,["533"] = 277,["534"] = 283,["535"] = 283,["536"] = 283,["537"] = 284,["538"] = 285,["539"] = 285,["540"] = 285,["541"] = 285,["542"] = 285,["543"] = 284,["544"] = 287,["545"] = 287,["546"] = 287,["547"] = 288,["548"] = 288,["549"] = 288,["550"] = 289,["551"] = 290,["554"] = 291,["555"] = 292,["556"] = 293,["559"] = 294,["562"] = 295,["563"] = 295,["564"] = 295,["565"] = 295,["568"] = 296,["571"] = 297,["572"] = 298,["575"] = 299,["578"] = 300,["579"] = 301,["580"] = 302,["581"] = 303,["582"] = 304,["584"] = 289,["585"] = 270,["586"] = 269,["587"] = 270,["589"] = 270,["590"] = 309,["591"] = 310,["592"] = 309,["593"] = 310,["594"] = 312,["595"] = 312,["596"] = 312,["597"] = 313,["598"] = 313,["599"] = 313,["600"] = 314,["601"] = 314,["602"] = 314,["603"] = 315,["604"] = 315,["605"] = 315,["606"] = 316,["607"] = 316,["608"] = 316,["609"] = 316,["610"] = 316,["611"] = 316,["612"] = 316,["613"] = 316,["614"] = 317,["615"] = 317,["616"] = 317,["617"] = 317,["618"] = 317,["619"] = 317,["620"] = 317,["621"] = 317,["622"] = 318,["623"] = 318,["624"] = 318,["625"] = 318,["626"] = 318,["627"] = 318,["628"] = 319,["629"] = 320,["630"] = 320,["632"] = 321,["633"] = 322,["634"] = 322,["636"] = 323,["637"] = 323,["639"] = 324,["640"] = 319,["641"] = 326,["642"] = 326,["643"] = 326,["644"] = 310,["645"] = 309,["646"] = 310,["648"] = 310,["649"] = 329,["650"] = 330,["651"] = 329,["652"] = 330,["653"] = 331,["654"] = 331,["655"] = 331,["656"] = 332,["657"] = 333,["660"] = 334,["661"] = 335,["664"] = 336,["665"] = 337,["666"] = 337,["667"] = 337,["668"] = 337,["669"] = 338,["670"] = 338,["671"] = 338,["672"] = 338,["673"] = 338,["674"] = 338,["675"] = 338,["676"] = 339,["677"] = 339,["678"] = 339,["679"] = 339,["680"] = 339,["681"] = 339,["682"] = 339,["684"] = 340,["685"] = 340,["686"] = 340,["687"] = 340,["688"] = 340,["689"] = 340,["690"] = 340,["691"] = 341,["692"] = 342,["693"] = 343,["694"] = 343,["695"] = 343,["696"] = 343,["697"] = 343,["699"] = 344,["700"] = 344,["702"] = 345,["703"] = 345,["704"] = 345,["705"] = 345,["706"] = 345,["707"] = 345,["708"] = 345,["713"] = 348,["714"] = 332,["715"] = 330,["716"] = 329,["717"] = 330,["719"] = 330,["720"] = 352,["721"] = 353,["722"] = 352,["723"] = 353,["724"] = 358,["725"] = 358,["726"] = 358,["727"] = 359,["728"] = 359,["729"] = 359,["730"] = 360,["731"] = 360,["732"] = 360,["733"] = 361,["734"] = 362,["735"] = 363,["736"] = 364,["737"] = 365,["738"] = 366,["739"] = 361,["740"] = 368,["741"] = 368,["742"] = 368,["743"] = 369,["744"] = 370,["745"] = 370,["746"] = 370,["747"] = 370,["748"] = 370,["749"] = 370,["750"] = 369,["751"] = 372,["752"] = 372,["753"] = 372,["754"] = 373,["755"] = 373,["756"] = 373,["757"] = 374,["758"] = 374,["759"] = 374,["760"] = 375,["761"] = 375,["762"] = 375,["763"] = 353,["764"] = 352,["765"] = 353,["767"] = 353,["768"] = 378,["769"] = 379,["770"] = 378,["771"] = 379,["772"] = 380,["773"] = 380,["774"] = 380,["775"] = 381,["776"] = 382,["779"] = 383,["780"] = 384,["783"] = 385,["784"] = 386,["785"] = 386,["786"] = 386,["787"] = 386,["788"] = 386,["789"] = 386,["790"] = 386,["791"] = 387,["792"] = 387,["793"] = 387,["794"] = 387,["795"] = 387,["796"] = 387,["797"] = 388,["798"] = 381,["799"] = 379,["800"] = 378,["801"] = 379,["803"] = 379,["804"] = 392,["805"] = 393,["806"] = 392,["807"] = 393,["808"] = 398,["809"] = 398,["810"] = 398,["811"] = 399,["812"] = 399,["813"] = 399,["814"] = 400,["815"] = 400,["816"] = 400,["817"] = 401,["818"] = 402,["819"] = 403,["820"] = 404,["821"] = 405,["822"] = 406,["823"] = 401,["824"] = 408,["825"] = 408,["826"] = 408,["827"] = 409,["828"] = 410,["829"] = 410,["830"] = 410,["831"] = 410,["832"] = 410,["833"] = 410,["834"] = 409,["835"] = 412,["836"] = 412,["837"] = 412,["838"] = 413,["839"] = 413,["840"] = 413,["841"] = 414,["842"] = 414,["843"] = 414,["844"] = 415,["845"] = 416,["846"] = 417,["847"] = 417,["849"] = 418,["850"] = 418,["852"] = 419,["853"] = 415,["854"] = 393,["855"] = 392,["856"] = 393,["858"] = 393,["859"] = 423,["860"] = 424,["861"] = 423,["862"] = 424,["863"] = 426,["864"] = 426,["865"] = 426,["866"] = 427,["867"] = 427,["868"] = 427,["869"] = 428,["870"] = 428,["871"] = 428,["872"] = 429,["873"] = 429,["874"] = 429,["875"] = 430,["876"] = 430,["877"] = 430,["878"] = 430,["879"] = 430,["880"] = 430,["881"] = 430,["882"] = 430,["883"] = 431,["884"] = 431,["885"] = 431,["886"] = 431,["887"] = 431,["888"] = 431,["889"] = 431,["890"] = 431,["891"] = 432,["892"] = 432,["893"] = 432,["894"] = 433,["895"] = 433,["896"] = 433,["897"] = 434,["898"] = 434,["899"] = 434,["900"] = 424,["901"] = 423,["902"] = 424,["904"] = 424});
local ____exports = {}
local ____dota_ts_adapter = require("lib.dota_ts_adapter")
local BaseItem = ____dota_ts_adapter.BaseItem
local BaseModifier = ____dota_ts_adapter.BaseModifier
local dotaModifierFunction = ____dota_ts_adapter.dotaModifierFunction
local dotaModifierState = ____dota_ts_adapter.dotaModifierState
local registerItem = ____dota_ts_adapter.registerItem
local registerModifier = ____dota_ts_adapter.registerModifier
local ____item_helpers = require("items.item_helpers")
local getItemPotencyMultiplier = ____item_helpers.getItemPotencyMultiplier
local isValidUnit = ____item_helpers.isValidUnit
local SCRIPT_PATH = "items/t3/evo_t3_utility"
local mf = dotaModifierFunction
LinkLuaModifier("modifier_evo_brawlers_gauntlets", SCRIPT_PATH, 0)
LinkLuaModifier("modifier_evo_fireblend_passive", SCRIPT_PATH, 0)
LinkLuaModifier("modifier_evo_fireblend_cauterize", SCRIPT_PATH, 0)
LinkLuaModifier("modifier_evo_greater_treads", SCRIPT_PATH, 0)
LinkLuaModifier("modifier_evo_cute_broonch_passive", SCRIPT_PATH, 0)
LinkLuaModifier("modifier_evo_cute_broonch_debuff", SCRIPT_PATH, 0)
LinkLuaModifier("modifier_evo_helm_of_the_martyr_passive", SCRIPT_PATH, 0)
LinkLuaModifier("modifier_evo_sleipnir_boots_passive", SCRIPT_PATH, 0)
LinkLuaModifier("modifier_evo_sleipnir_boots_active", SCRIPT_PATH, 0)
local function readSpecial(self, ab, key, fallback)
    return ab and not ab:IsNull() and ab:GetSpecialValueFor(key) or fallback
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
local function findEnemiesInRadius(self, caster, radius)
    return FindUnitsInRadius(
        caster:GetTeamNumber(),
        caster:GetAbsOrigin(),
        nil,
        radius,
        2,
        bit.bor(1, 18),
        0,
        0,
        false
    )
end
____exports.item_evo_brawlers_gauntlets = __TS__Class()
local item_evo_brawlers_gauntlets = ____exports.item_evo_brawlers_gauntlets
item_evo_brawlers_gauntlets.name = "item_evo_brawlers_gauntlets"
__TS__ClassExtends(item_evo_brawlers_gauntlets, BaseItem)
function item_evo_brawlers_gauntlets.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_brawlers_gauntlets"
end
item_evo_brawlers_gauntlets = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_brawlers_gauntlets")},
    item_evo_brawlers_gauntlets
)
____exports.item_evo_brawlers_gauntlets = item_evo_brawlers_gauntlets
____exports.modifier_evo_brawlers_gauntlets = __TS__Class()
local modifier_evo_brawlers_gauntlets = ____exports.modifier_evo_brawlers_gauntlets
modifier_evo_brawlers_gauntlets.name = "modifier_evo_brawlers_gauntlets"
__TS__ClassExtends(modifier_evo_brawlers_gauntlets, BaseModifier)
function modifier_evo_brawlers_gauntlets.prototype.IsHidden(self)
    return false
end
function modifier_evo_brawlers_gauntlets.prototype.IsDebuff(self)
    return false
end
function modifier_evo_brawlers_gauntlets.prototype.IsPurgable(self)
    return false
end
function modifier_evo_brawlers_gauntlets.prototype.RemoveOnDeath(self)
    return false
end
function modifier_evo_brawlers_gauntlets.prototype.GetAttributes(self)
    return 2
end
function modifier_evo_brawlers_gauntlets.prototype.GetTexture(self)
    return "item_glovs"
end
function modifier_evo_brawlers_gauntlets.prototype.OnCreated(self)
    local ab = self:GetAbility()
    self.bonusDamage = readSpecial(nil, ab, "bonus_damage", 26)
    self.bonusArmor = readSpecial(nil, ab, "bonus_armor", 5)
    self.bonusHpRegen = readSpecial(nil, ab, "bonus_hp_regen", 5)
    self.creepsPerCharge = readSpecial(nil, ab, "creeps_per_charge", 33)
    self.maxCharges = readSpecial(nil, ab, "max_charges", 20)
    self.damagePerCharge = readSpecial(nil, ab, "damage_per_charge", 2)
    if not IsServer() or not ab or ab:IsNull() then
        return
    end
    local charges = math.min(
        self.maxCharges,
        math.max(
            0,
            ab:GetCurrentCharges()
        )
    )
    if self:GetStackCount() ~= charges then
        self:SetStackCount(charges)
    end
end
function modifier_evo_brawlers_gauntlets.prototype.OnRefresh(self)
    self:OnCreated()
end
function modifier_evo_brawlers_gauntlets.prototype.DeclareFunctions(self)
    return {
        mf(nil, "MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE"),
        mf(nil, "MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS"),
        mf(nil, "MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT"),
        mf(nil, "MODIFIER_PROPERTY_TOOLTIP"),
        mf(nil, "MODIFIER_EVENT_ON_DEATH")
    }
end
function modifier_evo_brawlers_gauntlets.prototype.GetModifierPreAttack_BonusDamage(self)
    return (self.bonusDamage or 26) + self:GetStackCount() * (self.damagePerCharge or 2)
end
function modifier_evo_brawlers_gauntlets.prototype.GetModifierPhysicalArmorBonus(self)
    return self.bonusArmor or 5
end
function modifier_evo_brawlers_gauntlets.prototype.GetModifierConstantHealthRegen(self)
    return self.bonusHpRegen or 5
end
function modifier_evo_brawlers_gauntlets.prototype.OnTooltip(self)
    return self:GetStackCount() * (self.damagePerCharge or 2)
end
function modifier_evo_brawlers_gauntlets.prototype.OnDeath(self, params)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or not ab or ab:IsNull() or parent:IsIllusion() or not parent:IsRealHero() then
        return
    end
    if not isPrimaryItemCopy(nil, parent, ab) or params.attacker ~= parent then
        return
    end
    local victim = params.unit
    if not isValidUnit(nil, victim) or victim == parent or victim:IsHero() or victim:IsBuilding() or victim:IsOther() then
        return
    end
    if victim:GetTeamNumber() == parent:GetTeamNumber() then
        return
    end
    local maxCharges = self.maxCharges or 20
    local perCharge = math.max(1, self.creepsPerCharge or 33)
    local charges = math.min(
        maxCharges,
        math.max(
            0,
            ab:GetCurrentCharges()
        )
    )
    if charges >= maxCharges then
        if self:GetStackCount() ~= charges then
            self:SetStackCount(charges)
        end
        return
    end
    local kills = (ab.__brawlerCreepKills or 0) + 1
    while charges < maxCharges and kills >= perCharge do
        kills = kills - perCharge
        charges = charges + 1
    end
    ab.__brawlerCreepKills = charges >= maxCharges and 0 or kills
    if charges ~= ab:GetCurrentCharges() then
        ab:SetCurrentCharges(charges)
        self:SetStackCount(charges)
    end
end
modifier_evo_brawlers_gauntlets = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_brawlers_gauntlets")},
    modifier_evo_brawlers_gauntlets
)
____exports.modifier_evo_brawlers_gauntlets = modifier_evo_brawlers_gauntlets
____exports.item_evo_fireblend = __TS__Class()
local item_evo_fireblend = ____exports.item_evo_fireblend
item_evo_fireblend.name = "item_evo_fireblend"
__TS__ClassExtends(item_evo_fireblend, BaseItem)
function item_evo_fireblend.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_fireblend_passive"
end
item_evo_fireblend = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_fireblend")},
    item_evo_fireblend
)
____exports.item_evo_fireblend = item_evo_fireblend
____exports.modifier_evo_fireblend_passive = __TS__Class()
local modifier_evo_fireblend_passive = ____exports.modifier_evo_fireblend_passive
modifier_evo_fireblend_passive.name = "modifier_evo_fireblend_passive"
__TS__ClassExtends(modifier_evo_fireblend_passive, BaseModifier)
function modifier_evo_fireblend_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_fireblend_passive.prototype.IsPurgable(self)
    return false
end
function modifier_evo_fireblend_passive.prototype.GetAttributes(self)
    return 2
end
function modifier_evo_fireblend_passive.prototype.OnCreated(self)
    local ab = self:GetAbility()
    self.bonusDamage = readSpecial(nil, ab, "bonus_damage", 26)
    self.bonusHealth = readSpecial(nil, ab, "bonus_health", 250)
    self.debuffDuration = readSpecial(nil, ab, "debuff_duration", 3.5)
end
function modifier_evo_fireblend_passive.prototype.OnRefresh(self)
    self:OnCreated()
end
function modifier_evo_fireblend_passive.prototype.DeclareFunctions(self)
    return {
        mf(nil, "MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE"),
        mf(nil, "MODIFIER_PROPERTY_HEALTH_BONUS"),
        mf(nil, "MODIFIER_EVENT_ON_ATTACK_LANDED")
    }
end
function modifier_evo_fireblend_passive.prototype.GetModifierPreAttack_BonusDamage(self)
    return self.bonusDamage or 26
end
function modifier_evo_fireblend_passive.prototype.GetModifierHealthBonus(self)
    return self.bonusHealth or 250
end
function modifier_evo_fireblend_passive.prototype.OnAttackLanded(self, params)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or not ab or ab:IsNull() or parent:IsIllusion() then
        return
    end
    if params.attacker ~= parent or not isPrimaryItemCopy(nil, parent, ab) then
        return
    end
    local target = params.target
    if not isValidUnit(nil, target) or not target:IsAlive() or target:IsBuilding() or target:IsOther() then
        return
    end
    if target:GetTeamNumber() == parent:GetTeamNumber() then
        return
    end
    target:AddNewModifier(parent, ab, "modifier_evo_fireblend_cauterize", {duration = self.debuffDuration or 3.5})
end
modifier_evo_fireblend_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_fireblend_passive")},
    modifier_evo_fireblend_passive
)
____exports.modifier_evo_fireblend_passive = modifier_evo_fireblend_passive
____exports.modifier_evo_fireblend_cauterize = __TS__Class()
local modifier_evo_fireblend_cauterize = ____exports.modifier_evo_fireblend_cauterize
modifier_evo_fireblend_cauterize.name = "modifier_evo_fireblend_cauterize"
__TS__ClassExtends(modifier_evo_fireblend_cauterize, BaseModifier)
function modifier_evo_fireblend_cauterize.prototype.IsHidden(self)
    return false
end
function modifier_evo_fireblend_cauterize.prototype.IsDebuff(self)
    return true
end
function modifier_evo_fireblend_cauterize.prototype.IsPurgable(self)
    return true
end
function modifier_evo_fireblend_cauterize.prototype.GetTexture(self)
    return "item_fireblend"
end
function modifier_evo_fireblend_cauterize.prototype.OnCreated(self)
    self:initValues()
    if IsServer() then
        self:StartIntervalThink(self.tickInterval)
    end
end
function modifier_evo_fireblend_cauterize.prototype.OnRefresh(self)
    self:initValues()
end
function modifier_evo_fireblend_cauterize.prototype.initValues(self)
    local ab = self:GetAbility()
    self.healReduction = readSpecial(nil, ab, "heal_reduction", 33)
    self.dps = readSpecial(nil, ab, "dps", 25)
    self.tickInterval = readSpecial(nil, ab, "tick_interval", 0.5)
end
function modifier_evo_fireblend_cauterize.prototype.DeclareFunctions(self)
    return {
        mf(nil, "MODIFIER_PROPERTY_HEAL_AMPLIFY_PERCENTAGE_TARGET"),
        mf(nil, "MODIFIER_PROPERTY_HP_REGEN_AMPLIFY_PERCENTAGE"),
        mf(nil, "MODIFIER_PROPERTY_LIFESTEAL_AMPLIFY_PERCENTAGE"),
        mf(nil, "MODIFIER_PROPERTY_TOOLTIP")
    }
end
function modifier_evo_fireblend_cauterize.prototype.GetModifierHealAmplify_PercentageTarget(self)
    return -(self.healReduction or 33)
end
function modifier_evo_fireblend_cauterize.prototype.GetModifierHPRegenAmplify_Percentage(self)
    return -(self.healReduction or 33)
end
function modifier_evo_fireblend_cauterize.prototype.GetModifierLifestealRegenAmplify_Percentage(self)
    return -(self.healReduction or 33)
end
function modifier_evo_fireblend_cauterize.prototype.OnTooltip(self)
    return self.dps or 25
end
function modifier_evo_fireblend_cauterize.prototype.OnIntervalThink(self)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local caster = self:GetCaster()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or not parent:IsAlive() or not isValidUnit(nil, caster) then
        return
    end
    ApplyDamage({
        victim = parent,
        attacker = caster,
        ability = ab and not ab:IsNull() and ab or nil,
        damage = (self.dps or 25) * (self.tickInterval or 0.5),
        damage_type = 2
    })
end
modifier_evo_fireblend_cauterize = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_fireblend_cauterize")},
    modifier_evo_fireblend_cauterize
)
____exports.modifier_evo_fireblend_cauterize = modifier_evo_fireblend_cauterize
____exports.item_evo_greater_treads = __TS__Class()
local item_evo_greater_treads = ____exports.item_evo_greater_treads
item_evo_greater_treads.name = "item_evo_greater_treads"
__TS__ClassExtends(item_evo_greater_treads, BaseItem)
function item_evo_greater_treads.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_greater_treads"
end
function item_evo_greater_treads.prototype.ProcsMagicStick(self)
    return false
end
function item_evo_greater_treads.prototype.findOwnModifier(self)
    local caster = self:GetCaster()
    if not isValidUnit(nil, caster) then
        return nil
    end
    local finder = caster.FindAllModifiersByName
    if finder ~= nil then
        for ____, mod in ipairs(caster:FindAllModifiersByName("modifier_evo_greater_treads")) do
            if mod and not mod:IsNull() and mod:GetAbility() == self then
                return mod
            end
        end
    end
    return nil
end
function item_evo_greater_treads.prototype.GetAbilityTextureName(self)
    local caster = self:GetCaster()
    local idx = 0
    if caster and not caster:IsNull() then
        local ____IsServer_result_0
        if IsServer() then
            ____IsServer_result_0 = self:findOwnModifier()
        else
            ____IsServer_result_0 = nil
        end
        local ownMod = ____IsServer_result_0
        idx = ownMod and ownMod:GetStackCount() or caster:GetModifierStackCount("modifier_evo_greater_treads", caster)
    end
    return idx == 1 and "item_bootz_agi" or (idx == 2 and "item_bootz_int" or "item_bootz_str")
end
function item_evo_greater_treads.prototype.OnSpellStart(self)
    if not IsServer() then
        return
    end
    local caster = self:GetCaster()
    if not isValidUnit(nil, caster) then
        return
    end
    local mod = self:findOwnModifier()
    if not mod then
        return
    end
    local next = (mod:GetStackCount() + 1) % 3
    self.__treadsAttrIndex = next
    mod:SetStackCount(next)
    if caster:IsHero() then
        caster:CalculateStatBonus(true)
    end
end
item_evo_greater_treads = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_greater_treads")},
    item_evo_greater_treads
)
____exports.item_evo_greater_treads = item_evo_greater_treads
____exports.modifier_evo_greater_treads = __TS__Class()
local modifier_evo_greater_treads = ____exports.modifier_evo_greater_treads
modifier_evo_greater_treads.name = "modifier_evo_greater_treads"
__TS__ClassExtends(modifier_evo_greater_treads, BaseModifier)
function modifier_evo_greater_treads.prototype.IsHidden(self)
    return true
end
function modifier_evo_greater_treads.prototype.IsPurgable(self)
    return false
end
function modifier_evo_greater_treads.prototype.RemoveOnDeath(self)
    return false
end
function modifier_evo_greater_treads.prototype.GetAttributes(self)
    return 2
end
function modifier_evo_greater_treads.prototype.OnCreated(self)
    self:initValues()
    if not IsServer() then
        return
    end
    local ab = self:GetAbility()
    self:SetStackCount((ab and not ab:IsNull() and (ab.__treadsAttrIndex or 0) or 0) % 3)
end
function modifier_evo_greater_treads.prototype.OnRefresh(self)
    self:initValues()
end
function modifier_evo_greater_treads.prototype.initValues(self)
    local ab = self:GetAbility()
    self.bonusMsMelee = readSpecial(nil, ab, "bonus_ms_melee", 60)
    self.bonusMsRanged = readSpecial(nil, ab, "bonus_ms_ranged", 50)
    self.bonusAs = readSpecial(nil, ab, "bonus_attack_speed", 30)
    self.bonusAll = readSpecial(nil, ab, "bonus_all_stats", 6)
    self.bonusSelected = readSpecial(nil, ab, "bonus_selected_stat", 14)
end
function modifier_evo_greater_treads.prototype.DeclareFunctions(self)
    return {
        mf(nil, "MODIFIER_PROPERTY_MOVESPEED_BONUS_UNIQUE"),
        mf(nil, "MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT"),
        mf(nil, "MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
        mf(nil, "MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
        mf(nil, "MODIFIER_PROPERTY_STATS_INTELLECT_BONUS")
    }
end
function modifier_evo_greater_treads.prototype.GetModifierMoveSpeedBonus_Special_Boots(self)
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) then
        return self.bonusMsMelee or 60
    end
    return parent:IsRangedAttacker() and (self.bonusMsRanged or 50) or (self.bonusMsMelee or 60)
end
function modifier_evo_greater_treads.prototype.GetModifierAttackSpeedBonus_Constant(self)
    return self.bonusAs or 30
end
function modifier_evo_greater_treads.prototype.GetModifierBonusStats_Strength(self)
    return (self.bonusAll or 6) + (self:GetStackCount() == 0 and (self.bonusSelected or 14) or 0)
end
function modifier_evo_greater_treads.prototype.GetModifierBonusStats_Agility(self)
    return (self.bonusAll or 6) + (self:GetStackCount() == 1 and (self.bonusSelected or 14) or 0)
end
function modifier_evo_greater_treads.prototype.GetModifierBonusStats_Intellect(self)
    return (self.bonusAll or 6) + (self:GetStackCount() == 2 and (self.bonusSelected or 14) or 0)
end
modifier_evo_greater_treads = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_greater_treads")},
    modifier_evo_greater_treads
)
____exports.modifier_evo_greater_treads = modifier_evo_greater_treads
____exports.item_evo_cute_broonch = __TS__Class()
local item_evo_cute_broonch = ____exports.item_evo_cute_broonch
item_evo_cute_broonch.name = "item_evo_cute_broonch"
__TS__ClassExtends(item_evo_cute_broonch, BaseItem)
function item_evo_cute_broonch.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_cute_broonch_passive"
end
function item_evo_cute_broonch.prototype.OnSpellStart(self)
    if not IsServer() then
        return
    end
    local caster = self:GetCaster()
    if not isValidUnit(nil, caster) then
        return
    end
    local dmg = self:GetSpecialValueFor("active_damage") * getItemPotencyMultiplier(nil, caster)
    local duration = self:GetSpecialValueFor("debuff_duration")
    for ____, enemy in ipairs(findEnemiesInRadius(
        nil,
        caster,
        self:GetSpecialValueFor("radius")
    )) do
        do
            if not isValidUnit(nil, enemy) or not enemy:IsAlive() then
                goto __continue99
            end
            enemy:AddNewModifier(caster, self, "modifier_evo_cute_broonch_debuff", {duration = duration})
            ApplyDamage({
                victim = enemy,
                attacker = caster,
                ability = self,
                damage = dmg,
                damage_type = 2
            })
        end
        ::__continue99::
    end
    caster:EmitSound("DOTA_Item.VeilofDiscord.Activate")
end
item_evo_cute_broonch = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_cute_broonch")},
    item_evo_cute_broonch
)
____exports.item_evo_cute_broonch = item_evo_cute_broonch
____exports.modifier_evo_cute_broonch_passive = __TS__Class()
local modifier_evo_cute_broonch_passive = ____exports.modifier_evo_cute_broonch_passive
modifier_evo_cute_broonch_passive.name = "modifier_evo_cute_broonch_passive"
__TS__ClassExtends(modifier_evo_cute_broonch_passive, BaseModifier)
function modifier_evo_cute_broonch_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_cute_broonch_passive.prototype.IsPurgable(self)
    return false
end
function modifier_evo_cute_broonch_passive.prototype.GetAttributes(self)
    return 2
end
function modifier_evo_cute_broonch_passive.prototype.OnCreated(self)
    local ab = self:GetAbility()
    self.bonusInt = readSpecial(nil, ab, "bonus_intellect", 22)
    self.bonusHealth = readSpecial(nil, ab, "bonus_health", 200)
    self.spellLifesteal = readSpecial(nil, ab, "spell_lifesteal", 20)
end
function modifier_evo_cute_broonch_passive.prototype.OnRefresh(self)
    self:OnCreated()
end
function modifier_evo_cute_broonch_passive.prototype.DeclareFunctions(self)
    return {
        mf(nil, "MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
        mf(nil, "MODIFIER_PROPERTY_HEALTH_BONUS"),
        mf(nil, "MODIFIER_EVENT_ON_TAKEDAMAGE")
    }
end
function modifier_evo_cute_broonch_passive.prototype.GetModifierBonusStats_Intellect(self)
    return self.bonusInt or 22
end
function modifier_evo_cute_broonch_passive.prototype.GetModifierHealthBonus(self)
    return self.bonusHealth or 200
end
function modifier_evo_cute_broonch_passive.prototype.OnTakeDamage(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or not ab or ab:IsNull() or parent:IsIllusion() or not isPrimaryItemCopy(nil, parent, ab) then
        return
    end
    if event.attacker ~= parent or event.damage <= 0 then
        return
    end
    if bit.band(
        event.damage_flags,
        bit.bor(16, 4096)
    ) ~= 0 then
        return
    end
    if event.damage_category ~= 0 or not event.inflictor or event.inflictor:IsNull() then
        return
    end
    local victim = event.unit
    if not isValidUnit(nil, victim) or not victim:IsAlive() or victim:IsBuilding() or victim:IsOther() then
        return
    end
    if victim:GetTeamNumber() == parent:GetTeamNumber() then
        return
    end
    local heal = event.damage * ((self.spellLifesteal or 20) / 100)
    if heal > 0 then
        parent:Heal(heal, ab)
        local pfx = ParticleManager:CreateParticle("particles/generic_gameplay/generic_lifesteal.vpcf", 1, parent)
        ParticleManager:ReleaseParticleIndex(pfx)
    end
end
modifier_evo_cute_broonch_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_cute_broonch_passive")},
    modifier_evo_cute_broonch_passive
)
____exports.modifier_evo_cute_broonch_passive = modifier_evo_cute_broonch_passive
____exports.modifier_evo_cute_broonch_debuff = __TS__Class()
local modifier_evo_cute_broonch_debuff = ____exports.modifier_evo_cute_broonch_debuff
modifier_evo_cute_broonch_debuff.name = "modifier_evo_cute_broonch_debuff"
__TS__ClassExtends(modifier_evo_cute_broonch_debuff, BaseModifier)
function modifier_evo_cute_broonch_debuff.prototype.IsHidden(self)
    return false
end
function modifier_evo_cute_broonch_debuff.prototype.IsDebuff(self)
    return true
end
function modifier_evo_cute_broonch_debuff.prototype.IsPurgable(self)
    return true
end
function modifier_evo_cute_broonch_debuff.prototype.GetTexture(self)
    return "item_broonch"
end
function modifier_evo_cute_broonch_debuff.prototype.OnCreated(self)
    self.spellAmpDebuff = readSpecial(
        nil,
        self:GetAbility(),
        "spell_amp_debuff",
        12
    )
end
function modifier_evo_cute_broonch_debuff.prototype.OnRefresh(self)
    self.spellAmpDebuff = readSpecial(
        nil,
        self:GetAbility(),
        "spell_amp_debuff",
        12
    )
end
function modifier_evo_cute_broonch_debuff.prototype.DeclareFunctions(self)
    return {
        mf(nil, "MODIFIER_PROPERTY_INCOMING_DAMAGE_PERCENTAGE"),
        mf(nil, "MODIFIER_PROPERTY_TOOLTIP")
    }
end
function modifier_evo_cute_broonch_debuff.prototype.GetModifierIncomingDamage_Percentage(self, event)
    if event.damage_category ~= 0 then
        return 0
    end
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) then
        return 0
    end
    if parent:HasModifier("modifier_item_veil_of_discord_debuff") or parent:HasModifier("modifier_item_bloodstone_aura") or parent:HasModifier("modifier_item_bloodstone_drained") or parent:HasModifier("modifier_evo_archmages_staff_debuff") then
        return 0
    end
    return self.spellAmpDebuff or 12
end
function modifier_evo_cute_broonch_debuff.prototype.OnTooltip(self)
    return self.spellAmpDebuff or 12
end
modifier_evo_cute_broonch_debuff = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_cute_broonch_debuff")},
    modifier_evo_cute_broonch_debuff
)
____exports.modifier_evo_cute_broonch_debuff = modifier_evo_cute_broonch_debuff
____exports.item_evo_helm_of_the_martyr = __TS__Class()
local item_evo_helm_of_the_martyr = ____exports.item_evo_helm_of_the_martyr
item_evo_helm_of_the_martyr.name = "item_evo_helm_of_the_martyr"
__TS__ClassExtends(item_evo_helm_of_the_martyr, BaseItem)
function item_evo_helm_of_the_martyr.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_helm_of_the_martyr_passive"
end
function item_evo_helm_of_the_martyr.prototype.OnSpellStart(self)
    if not IsServer() then
        return
    end
    local caster = self:GetCaster()
    if not isValidUnit(nil, caster) or not caster:IsAlive() then
        return
    end
    local currentHp = caster:GetHealth()
    local spend = math.min(
        self:GetSpecialValueFor("max_hp_cost"),
        math.floor(currentHp * (self:GetSpecialValueFor("hp_cost_pct") / 100))
    )
    local actualSpend = math.min(
        spend,
        math.max(
            0,
            math.floor(currentHp) - 1
        )
    )
    if actualSpend > 0 then
        caster:ModifyHealth(
            math.max(1, currentHp - actualSpend),
            self,
            false,
            0
        )
    end
    caster:Purge(
        false,
        true,
        false,
        false,
        false
    )
    if actualSpend > 0 then
        local dmg = actualSpend
        for ____, enemy in ipairs(findEnemiesInRadius(
            nil,
            caster,
            self:GetSpecialValueFor("radius")
        )) do
            do
                if not isValidUnit(nil, enemy) or not enemy:IsAlive() then
                    goto __continue137
                end
                ApplyDamage({
                    victim = enemy,
                    attacker = caster,
                    ability = self,
                    damage = dmg,
                    damage_type = 2
                })
            end
            ::__continue137::
        end
    end
    caster:EmitSound("DOTA_Item.SoulRing.Activate")
end
item_evo_helm_of_the_martyr = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_helm_of_the_martyr")},
    item_evo_helm_of_the_martyr
)
____exports.item_evo_helm_of_the_martyr = item_evo_helm_of_the_martyr
____exports.modifier_evo_helm_of_the_martyr_passive = __TS__Class()
local modifier_evo_helm_of_the_martyr_passive = ____exports.modifier_evo_helm_of_the_martyr_passive
modifier_evo_helm_of_the_martyr_passive.name = "modifier_evo_helm_of_the_martyr_passive"
__TS__ClassExtends(modifier_evo_helm_of_the_martyr_passive, BaseModifier)
function modifier_evo_helm_of_the_martyr_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_helm_of_the_martyr_passive.prototype.IsPurgable(self)
    return false
end
function modifier_evo_helm_of_the_martyr_passive.prototype.GetAttributes(self)
    return 2
end
function modifier_evo_helm_of_the_martyr_passive.prototype.OnCreated(self)
    local ab = self:GetAbility()
    self.bonusHealth = readSpecial(nil, ab, "bonus_health", 250)
    self.bonusStrength = readSpecial(nil, ab, "bonus_strength", 6)
    self.bonusArmor = readSpecial(nil, ab, "bonus_armor", 6)
    self.bonusHpRegen = readSpecial(nil, ab, "bonus_hp_regen", 4)
end
function modifier_evo_helm_of_the_martyr_passive.prototype.OnRefresh(self)
    self:OnCreated()
end
function modifier_evo_helm_of_the_martyr_passive.prototype.DeclareFunctions(self)
    return {
        mf(nil, "MODIFIER_PROPERTY_HEALTH_BONUS"),
        mf(nil, "MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
        mf(nil, "MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS"),
        mf(nil, "MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT")
    }
end
function modifier_evo_helm_of_the_martyr_passive.prototype.GetModifierHealthBonus(self)
    return self.bonusHealth or 250
end
function modifier_evo_helm_of_the_martyr_passive.prototype.GetModifierBonusStats_Strength(self)
    return self.bonusStrength or 6
end
function modifier_evo_helm_of_the_martyr_passive.prototype.GetModifierPhysicalArmorBonus(self)
    return self.bonusArmor or 6
end
function modifier_evo_helm_of_the_martyr_passive.prototype.GetModifierConstantHealthRegen(self)
    return self.bonusHpRegen or 4
end
modifier_evo_helm_of_the_martyr_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_helm_of_the_martyr_passive")},
    modifier_evo_helm_of_the_martyr_passive
)
____exports.modifier_evo_helm_of_the_martyr_passive = modifier_evo_helm_of_the_martyr_passive
____exports.item_evo_sleipnir_boots = __TS__Class()
local item_evo_sleipnir_boots = ____exports.item_evo_sleipnir_boots
item_evo_sleipnir_boots.name = "item_evo_sleipnir_boots"
__TS__ClassExtends(item_evo_sleipnir_boots, BaseItem)
function item_evo_sleipnir_boots.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_sleipnir_boots_passive"
end
function item_evo_sleipnir_boots.prototype.OnSpellStart(self)
    if not IsServer() then
        return
    end
    local caster = self:GetCaster()
    if not isValidUnit(nil, caster) then
        return
    end
    caster:GiveMana(self:GetSpecialValueFor("restore_mana"))
    caster:Purge(
        false,
        true,
        false,
        false,
        false
    )
    caster:AddNewModifier(
        caster,
        self,
        "modifier_evo_sleipnir_boots_active",
        {duration = self:GetSpecialValueFor("active_duration")}
    )
    caster:EmitSound("DOTA_Item.ArcaneBoots.Activate")
end
item_evo_sleipnir_boots = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_sleipnir_boots")},
    item_evo_sleipnir_boots
)
____exports.item_evo_sleipnir_boots = item_evo_sleipnir_boots
____exports.modifier_evo_sleipnir_boots_passive = __TS__Class()
local modifier_evo_sleipnir_boots_passive = ____exports.modifier_evo_sleipnir_boots_passive
modifier_evo_sleipnir_boots_passive.name = "modifier_evo_sleipnir_boots_passive"
__TS__ClassExtends(modifier_evo_sleipnir_boots_passive, BaseModifier)
function modifier_evo_sleipnir_boots_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_sleipnir_boots_passive.prototype.IsPurgable(self)
    return false
end
function modifier_evo_sleipnir_boots_passive.prototype.GetAttributes(self)
    return 2
end
function modifier_evo_sleipnir_boots_passive.prototype.OnCreated(self)
    local ab = self:GetAbility()
    self.bonusMs = readSpecial(nil, ab, "bonus_movement_speed", 65)
    self.bonusMana = readSpecial(nil, ab, "bonus_mana", 450)
    self.bonusManaRegen = readSpecial(nil, ab, "bonus_mana_regen", 3.5)
    self.castRangeBonus = readSpecial(nil, ab, "cast_range_bonus", 225)
end
function modifier_evo_sleipnir_boots_passive.prototype.OnRefresh(self)
    self:OnCreated()
end
function modifier_evo_sleipnir_boots_passive.prototype.DeclareFunctions(self)
    return {
        mf(nil, "MODIFIER_PROPERTY_MOVESPEED_BONUS_UNIQUE"),
        mf(nil, "MODIFIER_PROPERTY_MANA_BONUS"),
        mf(nil, "MODIFIER_PROPERTY_MANA_REGEN_CONSTANT"),
        mf(nil, "MODIFIER_PROPERTY_CAST_RANGE_BONUS")
    }
end
function modifier_evo_sleipnir_boots_passive.prototype.GetModifierMoveSpeedBonus_Special_Boots(self)
    return self.bonusMs or 65
end
function modifier_evo_sleipnir_boots_passive.prototype.GetModifierManaBonus(self)
    return self.bonusMana or 450
end
function modifier_evo_sleipnir_boots_passive.prototype.GetModifierConstantManaRegen(self)
    return self.bonusManaRegen or 3.5
end
function modifier_evo_sleipnir_boots_passive.prototype.GetModifierCastRangeBonus(self)
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) then
        return 0
    end
    if parent:HasItemInInventory("item_aether_lens") or parent:HasItemInInventory("item_evo_durandal") then
        return 0
    end
    return self.castRangeBonus or 225
end
modifier_evo_sleipnir_boots_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_sleipnir_boots_passive")},
    modifier_evo_sleipnir_boots_passive
)
____exports.modifier_evo_sleipnir_boots_passive = modifier_evo_sleipnir_boots_passive
____exports.modifier_evo_sleipnir_boots_active = __TS__Class()
local modifier_evo_sleipnir_boots_active = ____exports.modifier_evo_sleipnir_boots_active
modifier_evo_sleipnir_boots_active.name = "modifier_evo_sleipnir_boots_active"
__TS__ClassExtends(modifier_evo_sleipnir_boots_active, BaseModifier)
function modifier_evo_sleipnir_boots_active.prototype.IsHidden(self)
    return false
end
function modifier_evo_sleipnir_boots_active.prototype.IsDebuff(self)
    return false
end
function modifier_evo_sleipnir_boots_active.prototype.IsPurgable(self)
    return true
end
function modifier_evo_sleipnir_boots_active.prototype.GetTexture(self)
    return "item_sleipnir"
end
function modifier_evo_sleipnir_boots_active.prototype.OnCreated(self)
    self.activeMsPct = readSpecial(
        nil,
        self:GetAbility(),
        "active_ms_pct",
        25
    )
end
function modifier_evo_sleipnir_boots_active.prototype.OnRefresh(self)
    self.activeMsPct = readSpecial(
        nil,
        self:GetAbility(),
        "active_ms_pct",
        25
    )
end
function modifier_evo_sleipnir_boots_active.prototype.DeclareFunctions(self)
    return {mf(nil, "MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE")}
end
function modifier_evo_sleipnir_boots_active.prototype.GetModifierMoveSpeedBonus_Percentage(self)
    return self.activeMsPct or 25
end
function modifier_evo_sleipnir_boots_active.prototype.CheckState(self)
    return {[dotaModifierState(nil, "MODIFIER_STATE_NO_UNIT_COLLISION")] = true}
end
modifier_evo_sleipnir_boots_active = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_sleipnir_boots_active")},
    modifier_evo_sleipnir_boots_active
)
____exports.modifier_evo_sleipnir_boots_active = modifier_evo_sleipnir_boots_active
return ____exports
