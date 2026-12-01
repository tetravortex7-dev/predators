local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local __TS__ClassExtends = ____lualib.__TS__ClassExtends
local __TS__DecorateLegacy = ____lualib.__TS__DecorateLegacy
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["8"] = 1,["9"] = 1,["10"] = 1,["11"] = 1,["12"] = 1,["13"] = 1,["14"] = 1,["15"] = 2,["16"] = 2,["17"] = 2,["18"] = 4,["19"] = 5,["20"] = 7,["21"] = 8,["22"] = 9,["23"] = 10,["24"] = 11,["25"] = 12,["26"] = 13,["27"] = 14,["28"] = 15,["29"] = 20,["30"] = 21,["31"] = 20,["32"] = 24,["33"] = 25,["34"] = 25,["36"] = 26,["38"] = 27,["39"] = 27,["40"] = 28,["41"] = 29,["42"] = 30,["44"] = 27,["47"] = 33,["48"] = 24,["49"] = 36,["50"] = 37,["51"] = 37,["52"] = 37,["53"] = 37,["54"] = 37,["55"] = 37,["56"] = 37,["57"] = 37,["58"] = 37,["59"] = 37,["60"] = 37,["61"] = 36,["62"] = 40,["63"] = 41,["64"] = 40,["65"] = 41,["66"] = 42,["67"] = 42,["68"] = 42,["69"] = 41,["70"] = 40,["71"] = 41,["73"] = 41,["74"] = 45,["75"] = 46,["76"] = 45,["77"] = 46,["78"] = 53,["79"] = 53,["80"] = 53,["81"] = 54,["82"] = 54,["83"] = 54,["84"] = 55,["85"] = 55,["86"] = 55,["87"] = 56,["88"] = 56,["89"] = 56,["90"] = 57,["91"] = 57,["92"] = 57,["93"] = 58,["94"] = 58,["95"] = 58,["96"] = 59,["97"] = 60,["98"] = 61,["99"] = 62,["100"] = 63,["101"] = 64,["102"] = 65,["103"] = 66,["104"] = 67,["107"] = 68,["108"] = 68,["109"] = 68,["110"] = 68,["111"] = 68,["112"] = 68,["113"] = 68,["114"] = 69,["115"] = 69,["117"] = 59,["118"] = 71,["119"] = 71,["120"] = 71,["121"] = 72,["122"] = 73,["123"] = 73,["124"] = 73,["125"] = 73,["126"] = 73,["127"] = 73,["128"] = 73,["129"] = 72,["130"] = 75,["131"] = 75,["132"] = 75,["133"] = 76,["134"] = 76,["135"] = 76,["136"] = 77,["137"] = 77,["138"] = 77,["139"] = 78,["140"] = 78,["141"] = 78,["142"] = 79,["143"] = 80,["146"] = 81,["147"] = 82,["148"] = 83,["151"] = 84,["154"] = 85,["155"] = 86,["158"] = 87,["161"] = 88,["162"] = 89,["163"] = 90,["164"] = 90,["165"] = 90,["166"] = 90,["167"] = 90,["168"] = 90,["169"] = 90,["170"] = 91,["171"] = 92,["172"] = 92,["176"] = 95,["177"] = 96,["178"] = 96,["179"] = 96,["181"] = 97,["182"] = 98,["183"] = 98,["184"] = 98,["186"] = 79,["187"] = 46,["188"] = 45,["189"] = 46,["191"] = 46,["192"] = 102,["193"] = 103,["194"] = 102,["195"] = 103,["196"] = 104,["197"] = 104,["198"] = 104,["199"] = 103,["200"] = 102,["201"] = 103,["203"] = 103,["204"] = 107,["205"] = 108,["206"] = 107,["207"] = 108,["208"] = 112,["209"] = 112,["210"] = 112,["211"] = 113,["212"] = 113,["213"] = 113,["214"] = 114,["215"] = 114,["216"] = 114,["217"] = 115,["218"] = 116,["219"] = 117,["220"] = 118,["221"] = 119,["222"] = 115,["223"] = 121,["224"] = 121,["225"] = 121,["226"] = 122,["227"] = 123,["228"] = 123,["229"] = 123,["230"] = 123,["231"] = 123,["232"] = 122,["233"] = 125,["234"] = 125,["235"] = 125,["236"] = 126,["237"] = 126,["238"] = 126,["239"] = 127,["240"] = 128,["243"] = 129,["244"] = 130,["245"] = 131,["248"] = 132,["251"] = 133,["252"] = 134,["255"] = 135,["258"] = 136,["259"] = 127,["260"] = 108,["261"] = 107,["262"] = 108,["264"] = 108,["265"] = 140,["266"] = 141,["267"] = 140,["268"] = 141,["269"] = 145,["270"] = 145,["271"] = 145,["272"] = 146,["273"] = 146,["274"] = 146,["275"] = 147,["276"] = 147,["277"] = 147,["278"] = 148,["279"] = 148,["280"] = 148,["281"] = 149,["282"] = 149,["283"] = 149,["284"] = 149,["286"] = 149,["287"] = 150,["288"] = 150,["289"] = 150,["290"] = 151,["291"] = 152,["292"] = 153,["293"] = 154,["294"] = 155,["295"] = 151,["296"] = 157,["297"] = 158,["298"] = 158,["299"] = 158,["300"] = 158,["301"] = 158,["302"] = 158,["303"] = 157,["304"] = 160,["305"] = 160,["306"] = 160,["307"] = 161,["308"] = 161,["309"] = 161,["310"] = 162,["311"] = 162,["312"] = 162,["313"] = 163,["314"] = 163,["315"] = 163,["316"] = 164,["317"] = 165,["320"] = 166,["321"] = 167,["322"] = 168,["323"] = 169,["326"] = 170,["327"] = 170,["328"] = 170,["329"] = 170,["330"] = 170,["331"] = 170,["332"] = 170,["333"] = 164,["334"] = 141,["335"] = 140,["336"] = 141,["338"] = 141,["339"] = 174,["340"] = 175,["341"] = 174,["342"] = 175,["343"] = 176,["344"] = 176,["345"] = 176,["346"] = 177,["347"] = 177,["348"] = 177,["349"] = 178,["350"] = 179,["351"] = 180,["352"] = 180,["354"] = 181,["355"] = 182,["356"] = 183,["357"] = 184,["358"] = 184,["362"] = 187,["363"] = 178,["364"] = 189,["365"] = 190,["366"] = 191,["367"] = 192,["368"] = 193,["369"] = 194,["371"] = 196,["372"] = 189,["373"] = 198,["374"] = 199,["377"] = 200,["378"] = 201,["381"] = 202,["382"] = 203,["385"] = 204,["386"] = 205,["387"] = 206,["388"] = 207,["389"] = 207,["391"] = 198,["392"] = 175,["393"] = 174,["394"] = 175,["396"] = 175,["397"] = 211,["398"] = 212,["399"] = 211,["400"] = 212,["401"] = 218,["402"] = 218,["403"] = 218,["404"] = 219,["405"] = 219,["406"] = 219,["407"] = 220,["408"] = 220,["409"] = 220,["410"] = 221,["411"] = 221,["412"] = 221,["413"] = 222,["414"] = 223,["415"] = 224,["418"] = 225,["419"] = 226,["420"] = 222,["421"] = 228,["422"] = 228,["423"] = 228,["424"] = 229,["425"] = 230,["426"] = 231,["427"] = 232,["428"] = 233,["429"] = 234,["430"] = 235,["431"] = 229,["432"] = 237,["433"] = 238,["434"] = 238,["435"] = 238,["436"] = 238,["437"] = 238,["438"] = 238,["439"] = 238,["440"] = 237,["441"] = 240,["442"] = 241,["443"] = 242,["444"] = 242,["446"] = 243,["447"] = 240,["448"] = 245,["449"] = 245,["450"] = 245,["451"] = 246,["452"] = 246,["453"] = 246,["454"] = 247,["455"] = 247,["456"] = 247,["457"] = 248,["458"] = 248,["459"] = 248,["460"] = 212,["461"] = 211,["462"] = 212,["464"] = 212,["465"] = 251,["466"] = 252,["467"] = 251,["468"] = 252,["469"] = 253,["470"] = 253,["471"] = 253,["472"] = 254,["473"] = 255,["476"] = 256,["477"] = 257,["480"] = 258,["481"] = 259,["482"] = 260,["483"] = 260,["484"] = 260,["485"] = 260,["486"] = 260,["488"] = 261,["489"] = 261,["491"] = 262,["492"] = 263,["493"] = 263,["494"] = 263,["495"] = 263,["496"] = 263,["497"] = 263,["498"] = 263,["502"] = 265,["503"] = 254,["504"] = 252,["505"] = 251,["506"] = 252,["508"] = 252,["509"] = 269,["510"] = 270,["511"] = 269,["512"] = 270,["513"] = 274,["514"] = 274,["515"] = 274,["516"] = 275,["517"] = 275,["518"] = 275,["519"] = 276,["520"] = 276,["521"] = 276,["522"] = 277,["523"] = 278,["524"] = 279,["525"] = 280,["526"] = 281,["527"] = 277,["528"] = 283,["529"] = 283,["530"] = 283,["531"] = 284,["532"] = 285,["533"] = 285,["534"] = 285,["535"] = 285,["536"] = 285,["537"] = 284,["538"] = 287,["539"] = 287,["540"] = 287,["541"] = 288,["542"] = 288,["543"] = 288,["544"] = 289,["545"] = 290,["548"] = 291,["549"] = 292,["550"] = 293,["553"] = 294,["556"] = 295,["557"] = 295,["558"] = 295,["559"] = 295,["562"] = 296,["565"] = 297,["566"] = 298,["569"] = 299,["572"] = 300,["573"] = 301,["574"] = 302,["575"] = 303,["576"] = 304,["578"] = 289,["579"] = 270,["580"] = 269,["581"] = 270,["583"] = 270,["584"] = 309,["585"] = 310,["586"] = 309,["587"] = 310,["588"] = 312,["589"] = 312,["590"] = 312,["591"] = 313,["592"] = 313,["593"] = 313,["594"] = 314,["595"] = 314,["596"] = 314,["597"] = 315,["598"] = 315,["599"] = 315,["600"] = 316,["601"] = 316,["602"] = 316,["603"] = 316,["604"] = 316,["605"] = 316,["606"] = 316,["607"] = 316,["608"] = 317,["609"] = 317,["610"] = 317,["611"] = 317,["612"] = 317,["613"] = 317,["614"] = 317,["615"] = 317,["616"] = 318,["617"] = 318,["618"] = 318,["619"] = 318,["620"] = 318,["621"] = 318,["622"] = 319,["623"] = 320,["624"] = 320,["626"] = 321,["627"] = 322,["628"] = 322,["630"] = 323,["631"] = 323,["633"] = 324,["634"] = 319,["635"] = 326,["636"] = 326,["637"] = 326,["638"] = 310,["639"] = 309,["640"] = 310,["642"] = 310,["643"] = 329,["644"] = 330,["645"] = 329,["646"] = 330,["647"] = 331,["648"] = 331,["649"] = 331,["650"] = 332,["651"] = 333,["654"] = 334,["655"] = 335,["658"] = 336,["659"] = 337,["660"] = 337,["661"] = 337,["662"] = 337,["663"] = 338,["664"] = 338,["665"] = 338,["666"] = 338,["667"] = 338,["668"] = 338,["669"] = 338,["670"] = 339,["671"] = 339,["672"] = 339,["673"] = 339,["674"] = 339,["675"] = 339,["676"] = 339,["678"] = 340,["679"] = 340,["680"] = 340,["681"] = 340,["682"] = 340,["683"] = 340,["684"] = 340,["685"] = 341,["686"] = 342,["687"] = 343,["688"] = 343,["689"] = 343,["690"] = 343,["691"] = 343,["693"] = 344,["694"] = 344,["696"] = 345,["697"] = 345,["698"] = 345,["699"] = 345,["700"] = 345,["701"] = 345,["702"] = 345,["707"] = 348,["708"] = 332,["709"] = 330,["710"] = 329,["711"] = 330,["713"] = 330,["714"] = 352,["715"] = 353,["716"] = 352,["717"] = 353,["718"] = 358,["719"] = 358,["720"] = 358,["721"] = 359,["722"] = 359,["723"] = 359,["724"] = 360,["725"] = 360,["726"] = 360,["727"] = 361,["728"] = 362,["729"] = 363,["730"] = 364,["731"] = 365,["732"] = 366,["733"] = 361,["734"] = 368,["735"] = 368,["736"] = 368,["737"] = 369,["738"] = 370,["739"] = 370,["740"] = 370,["741"] = 370,["742"] = 370,["743"] = 370,["744"] = 369,["745"] = 372,["746"] = 372,["747"] = 372,["748"] = 373,["749"] = 373,["750"] = 373,["751"] = 374,["752"] = 374,["753"] = 374,["754"] = 375,["755"] = 375,["756"] = 375,["757"] = 353,["758"] = 352,["759"] = 353,["761"] = 353,["762"] = 378,["763"] = 379,["764"] = 378,["765"] = 379,["766"] = 380,["767"] = 380,["768"] = 380,["769"] = 381,["770"] = 382,["773"] = 383,["774"] = 384,["777"] = 385,["778"] = 386,["779"] = 386,["780"] = 386,["781"] = 386,["782"] = 386,["783"] = 386,["784"] = 386,["785"] = 387,["786"] = 387,["787"] = 387,["788"] = 387,["789"] = 387,["790"] = 387,["791"] = 388,["792"] = 381,["793"] = 379,["794"] = 378,["795"] = 379,["797"] = 379,["798"] = 392,["799"] = 393,["800"] = 392,["801"] = 393,["802"] = 398,["803"] = 398,["804"] = 398,["805"] = 399,["806"] = 399,["807"] = 399,["808"] = 400,["809"] = 400,["810"] = 400,["811"] = 401,["812"] = 402,["813"] = 403,["814"] = 404,["815"] = 405,["816"] = 406,["817"] = 401,["818"] = 408,["819"] = 408,["820"] = 408,["821"] = 409,["822"] = 410,["823"] = 410,["824"] = 410,["825"] = 410,["826"] = 410,["827"] = 410,["828"] = 409,["829"] = 412,["830"] = 412,["831"] = 412,["832"] = 413,["833"] = 413,["834"] = 413,["835"] = 414,["836"] = 414,["837"] = 414,["838"] = 415,["839"] = 416,["840"] = 417,["841"] = 417,["843"] = 418,["844"] = 418,["846"] = 419,["847"] = 415,["848"] = 393,["849"] = 392,["850"] = 393,["852"] = 393,["853"] = 423,["854"] = 424,["855"] = 423,["856"] = 424,["857"] = 426,["858"] = 426,["859"] = 426,["860"] = 427,["861"] = 427,["862"] = 427,["863"] = 428,["864"] = 428,["865"] = 428,["866"] = 429,["867"] = 429,["868"] = 429,["869"] = 430,["870"] = 430,["871"] = 430,["872"] = 430,["873"] = 430,["874"] = 430,["875"] = 430,["876"] = 430,["877"] = 431,["878"] = 431,["879"] = 431,["880"] = 431,["881"] = 431,["882"] = 431,["883"] = 431,["884"] = 431,["885"] = 432,["886"] = 432,["887"] = 432,["888"] = 433,["889"] = 433,["890"] = 433,["891"] = 434,["892"] = 434,["893"] = 434,["894"] = 424,["895"] = 423,["896"] = 424,["898"] = 424});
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
    if isValidUnit(nil, caster) then
        local ownMod = self:findOwnModifier()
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
