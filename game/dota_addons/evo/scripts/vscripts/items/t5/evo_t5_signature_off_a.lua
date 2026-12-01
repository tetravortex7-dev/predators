local ____lualib = require("lualib_bundle")
local __TS__ArrayMap = ____lualib.__TS__ArrayMap
local __TS__ObjectEntries = ____lualib.__TS__ObjectEntries
local __TS__Class = ____lualib.__TS__Class
local __TS__ClassExtends = ____lualib.__TS__ClassExtends
local __TS__DecorateLegacy = ____lualib.__TS__DecorateLegacy
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["10"] = 1,["11"] = 1,["12"] = 1,["13"] = 1,["14"] = 1,["15"] = 1,["16"] = 1,["17"] = 2,["18"] = 2,["19"] = 3,["20"] = 3,["21"] = 3,["22"] = 3,["23"] = 3,["24"] = 3,["25"] = 3,["26"] = 5,["27"] = 6,["28"] = 6,["29"] = 6,["30"] = 6,["31"] = 6,["32"] = 6,["33"] = 7,["34"] = 7,["35"] = 7,["36"] = 9,["37"] = 10,["38"] = 11,["39"] = 11,["40"] = 11,["41"] = 11,["43"] = 12,["44"] = 9,["45"] = 15,["46"] = 15,["47"] = 15,["48"] = 15,["49"] = 15,["50"] = 15,["51"] = 15,["52"] = 15,["53"] = 15,["54"] = 15,["55"] = 19,["57"] = 23,["58"] = 24,["59"] = 24,["61"] = 25,["63"] = 26,["64"] = 26,["65"] = 27,["66"] = 28,["67"] = 28,["69"] = 26,["72"] = 30,["73"] = 23,["74"] = 33,["75"] = 33,["76"] = 33,["77"] = 33,["78"] = 33,["79"] = 33,["80"] = 33,["81"] = 33,["82"] = 33,["83"] = 34,["84"] = 35,["85"] = 34,["86"] = 37,["87"] = 38,["88"] = 37,["89"] = 41,["90"] = 42,["93"] = 43,["94"] = 44,["97"] = 45,["98"] = 46,["99"] = 41,["100"] = 49,["101"] = 50,["102"] = 51,["103"] = 52,["104"] = 52,["105"] = 52,["106"] = 52,["107"] = 52,["108"] = 52,["109"] = 52,["110"] = 52,["111"] = 52,["112"] = 53,["113"] = 49,["114"] = 56,["115"] = 57,["116"] = 57,["118"] = 58,["119"] = 59,["120"] = 59,["122"] = 60,["123"] = 60,["125"] = 61,["126"] = 61,["128"] = 62,["129"] = 62,["131"] = 63,["132"] = 63,["134"] = 64,["135"] = 64,["137"] = 65,["138"] = 56,["139"] = 68,["140"] = 69,["141"] = 70,["142"] = 71,["143"] = 72,["144"] = 73,["145"] = 73,["149"] = 76,["150"] = 77,["151"] = 77,["153"] = 68,["154"] = 80,["155"] = 81,["156"] = 82,["157"] = 82,["159"] = 83,["160"] = 84,["161"] = 85,["162"] = 86,["163"] = 87,["164"] = 88,["165"] = 88,["167"] = 89,["168"] = 89,["170"] = 90,["171"] = 90,["173"] = 91,["174"] = 91,["175"] = 91,["176"] = 91,["177"] = 91,["178"] = 91,["179"] = 91,["180"] = 92,["181"] = 80,["182"] = 95,["183"] = 96,["184"] = 97,["185"] = 98,["186"] = 99,["187"] = 99,["188"] = 99,["189"] = 99,["190"] = 100,["191"] = 101,["192"] = 102,["193"] = 103,["194"] = 104,["195"] = 105,["196"] = 105,["197"] = 105,["198"] = 105,["199"] = 105,["200"] = 105,["201"] = 105,["202"] = 106,["203"] = 107,["204"] = 108,["205"] = 109,["208"] = 110,["209"] = 110,["210"] = 110,["211"] = 110,["212"] = 110,["213"] = 110,["214"] = 110,["215"] = 110,["218"] = 111,["224"] = 115,["225"] = 115,["226"] = 115,["227"] = 116,["228"] = 117,["229"] = 118,["230"] = 119,["231"] = 120,["232"] = 121,["233"] = 121,["234"] = 121,["235"] = 121,["236"] = 121,["237"] = 121,["238"] = 121,["239"] = 121,["240"] = 121,["241"] = 121,["242"] = 121,["245"] = 95,["246"] = 126,["247"] = 126,["248"] = 126,["249"] = 128,["250"] = 128,["251"] = 128,["252"] = 129,["253"] = 129,["254"] = 129,["255"] = 130,["256"] = 130,["257"] = 130,["258"] = 133,["259"] = 134,["260"] = 133,["261"] = 134,["262"] = 135,["263"] = 135,["264"] = 135,["265"] = 136,["266"] = 137,["269"] = 138,["270"] = 138,["271"] = 139,["274"] = 140,["275"] = 141,["276"] = 141,["277"] = 142,["278"] = 143,["279"] = 143,["280"] = 143,["281"] = 143,["282"] = 143,["283"] = 143,["284"] = 143,["285"] = 143,["286"] = 143,["287"] = 144,["288"] = 144,["289"] = 144,["290"] = 144,["291"] = 144,["292"] = 144,["293"] = 144,["294"] = 144,["295"] = 144,["296"] = 145,["297"] = 145,["298"] = 145,["299"] = 145,["300"] = 145,["301"] = 145,["302"] = 145,["303"] = 145,["304"] = 145,["305"] = 146,["306"] = 147,["307"] = 147,["309"] = 148,["310"] = 148,["311"] = 148,["312"] = 148,["313"] = 148,["314"] = 148,["315"] = 148,["317"] = 149,["318"] = 150,["319"] = 151,["320"] = 151,["323"] = 153,["324"] = 153,["325"] = 153,["326"] = 153,["327"] = 153,["328"] = 153,["329"] = 153,["330"] = 153,["331"] = 153,["333"] = 136,["334"] = 134,["335"] = 133,["336"] = 134,["338"] = 134,["339"] = 158,["340"] = 159,["341"] = 158,["342"] = 159,["343"] = 161,["344"] = 161,["345"] = 161,["346"] = 162,["347"] = 162,["348"] = 162,["349"] = 162,["350"] = 163,["351"] = 163,["352"] = 163,["353"] = 163,["354"] = 164,["355"] = 165,["356"] = 165,["357"] = 165,["358"] = 165,["359"] = 165,["360"] = 165,["361"] = 165,["362"] = 165,["363"] = 165,["364"] = 165,["365"] = 165,["366"] = 165,["367"] = 165,["368"] = 165,["369"] = 165,["370"] = 165,["371"] = 164,["372"] = 170,["373"] = 170,["374"] = 170,["375"] = 171,["376"] = 172,["377"] = 172,["378"] = 172,["379"] = 172,["380"] = 172,["381"] = 172,["382"] = 172,["383"] = 172,["384"] = 172,["385"] = 172,["386"] = 172,["387"] = 172,["388"] = 171,["389"] = 178,["390"] = 178,["391"] = 178,["392"] = 178,["393"] = 179,["394"] = 179,["395"] = 179,["396"] = 179,["397"] = 180,["398"] = 180,["399"] = 180,["400"] = 180,["401"] = 181,["402"] = 181,["403"] = 181,["404"] = 181,["405"] = 182,["406"] = 182,["407"] = 182,["408"] = 182,["409"] = 183,["410"] = 183,["411"] = 183,["412"] = 183,["413"] = 184,["414"] = 184,["415"] = 184,["416"] = 184,["417"] = 185,["418"] = 186,["419"] = 187,["420"] = 187,["421"] = 187,["422"] = 187,["423"] = 187,["424"] = 187,["426"] = 188,["427"] = 188,["428"] = 185,["429"] = 190,["430"] = 191,["431"] = 191,["432"] = 191,["433"] = 191,["436"] = 192,["437"] = 192,["438"] = 193,["441"] = 194,["444"] = 195,["447"] = 196,["450"] = 197,["453"] = 198,["454"] = 198,["455"] = 198,["456"] = 198,["457"] = 198,["458"] = 198,["459"] = 198,["461"] = 198,["463"] = 198,["464"] = 199,["465"] = 199,["467"] = 190,["468"] = 201,["469"] = 202,["472"] = 203,["473"] = 203,["474"] = 204,["477"] = 205,["480"] = 206,["481"] = 207,["482"] = 207,["483"] = 207,["486"] = 208,["487"] = 209,["488"] = 209,["489"] = 209,["490"] = 209,["491"] = 209,["492"] = 209,["493"] = 209,["494"] = 209,["495"] = 209,["496"] = 201,["497"] = 159,["498"] = 158,["499"] = 159,["501"] = 159,["502"] = 213,["503"] = 214,["504"] = 213,["505"] = 214,["506"] = 216,["507"] = 216,["508"] = 216,["509"] = 217,["510"] = 217,["511"] = 217,["512"] = 218,["513"] = 218,["514"] = 218,["515"] = 219,["516"] = 219,["517"] = 219,["518"] = 220,["519"] = 221,["520"] = 221,["521"] = 221,["522"] = 222,["523"] = 222,["525"] = 220,["526"] = 224,["527"] = 224,["528"] = 224,["530"] = 224,["531"] = 225,["532"] = 226,["533"] = 226,["534"] = 227,["535"] = 228,["536"] = 229,["537"] = 230,["538"] = 225,["539"] = 232,["540"] = 232,["541"] = 232,["542"] = 233,["543"] = 233,["544"] = 233,["545"] = 234,["546"] = 235,["547"] = 236,["548"] = 234,["549"] = 238,["550"] = 238,["551"] = 238,["552"] = 239,["553"] = 239,["554"] = 239,["555"] = 240,["556"] = 241,["559"] = 242,["560"] = 243,["563"] = 244,["564"] = 245,["565"] = 245,["566"] = 245,["567"] = 245,["568"] = 245,["569"] = 245,["570"] = 245,["571"] = 246,["572"] = 246,["573"] = 240,["574"] = 214,["575"] = 213,["576"] = 214,["578"] = 214,["579"] = 249,["580"] = 249,["581"] = 249,["582"] = 250,["583"] = 250,["584"] = 250,["585"] = 251,["586"] = 252,["587"] = 253,["590"] = 254,["591"] = 254,["592"] = 255,["595"] = 256,["596"] = 256,["597"] = 257,["598"] = 258,["599"] = 259,["600"] = 259,["601"] = 259,["603"] = 259,["605"] = 259,["606"] = 260,["607"] = 261,["608"] = 262,["609"] = 263,["610"] = 263,["612"] = 264,["613"] = 264,["614"] = 264,["616"] = 251,["617"] = 266,["618"] = 266,["619"] = 266,["620"] = 267,["621"] = 267,["622"] = 267,["623"] = 267,["624"] = 267,["625"] = 267,["626"] = 267,["627"] = 268,["628"] = 269,["629"] = 269,["630"] = 269,["631"] = 269,["632"] = 270,["633"] = 271,["634"] = 272,["635"] = 272,["637"] = 273,["638"] = 274,["639"] = 274,["640"] = 275,["641"] = 275,["643"] = 276,["645"] = 278,["646"] = 278,["649"] = 280,["650"] = 281,["651"] = 281,["654"] = 283,["655"] = 283,["657"] = 284,["658"] = 284,["659"] = 284,["660"] = 284,["661"] = 284,["662"] = 284,["663"] = 284,["664"] = 268,["665"] = 286,["666"] = 287,["669"] = 288,["670"] = 288,["671"] = 289,["674"] = 290,["675"] = 290,["676"] = 290,["677"] = 290,["678"] = 290,["679"] = 286,["680"] = 292,["681"] = 293,["684"] = 294,["685"] = 294,["686"] = 295,["689"] = 296,["690"] = 296,["691"] = 296,["692"] = 296,["693"] = 296,["694"] = 296,["695"] = 296,["697"] = 297,["698"] = 298,["699"] = 298,["701"] = 292,["702"] = 300,["703"] = 300,["704"] = 300,["705"] = 301,["706"] = 301,["707"] = 301,["708"] = 301,["709"] = 302,["710"] = 302,["711"] = 302,["712"] = 302,["713"] = 304,["714"] = 305,["715"] = 304,["716"] = 305,["717"] = 306,["718"] = 306,["719"] = 306,["720"] = 307,["721"] = 307,["722"] = 307,["723"] = 308,["724"] = 308,["725"] = 308,["726"] = 309,["727"] = 310,["730"] = 311,["731"] = 311,["732"] = 312,["735"] = 313,["738"] = 314,["739"] = 314,["741"] = 309,["742"] = 305,["743"] = 304,["744"] = 305,["746"] = 305,["747"] = 317,["748"] = 318,["749"] = 317,["750"] = 318,["751"] = 318,["752"] = 318,["753"] = 318,["754"] = 318,["755"] = 318,["756"] = 318,["757"] = 318,["758"] = 317,["759"] = 318,["761"] = 318,["762"] = 319,["763"] = 320,["764"] = 319,["765"] = 320,["766"] = 321,["767"] = 321,["768"] = 321,["769"] = 322,["770"] = 322,["771"] = 322,["772"] = 323,["773"] = 323,["774"] = 323,["775"] = 324,["776"] = 325,["779"] = 326,["780"] = 326,["781"] = 327,["784"] = 328,["787"] = 329,["790"] = 330,["791"] = 330,["794"] = 331,["797"] = 332,["798"] = 333,["799"] = 334,["800"] = 335,["801"] = 336,["802"] = 337,["803"] = 337,["804"] = 337,["805"] = 337,["806"] = 337,["807"] = 337,["808"] = 337,["809"] = 338,["810"] = 338,["811"] = 338,["812"] = 338,["813"] = 338,["814"] = 338,["816"] = 340,["817"] = 341,["818"] = 341,["819"] = 341,["820"] = 341,["821"] = 341,["822"] = 341,["823"] = 341,["824"] = 324,["825"] = 320,["826"] = 319,["827"] = 320,["829"] = 320,["830"] = 345,["831"] = 346,["832"] = 345,["833"] = 346,["834"] = 346,["835"] = 346,["836"] = 346,["837"] = 346,["838"] = 345,["839"] = 346,["841"] = 346,["842"] = 347,["843"] = 348,["844"] = 347,["845"] = 348,["846"] = 349,["847"] = 349,["848"] = 349,["849"] = 349,["850"] = 349,["851"] = 349,["852"] = 349,["853"] = 349,["854"] = 349,["855"] = 349,["856"] = 349,["857"] = 349,["858"] = 350,["859"] = 351,["860"] = 352,["861"] = 350,["862"] = 354,["863"] = 354,["864"] = 354,["865"] = 355,["866"] = 355,["867"] = 355,["868"] = 348,["869"] = 347,["870"] = 348,["872"] = 348,["873"] = 357,["874"] = 358,["875"] = 357,["876"] = 358,["877"] = 360,["878"] = 360,["879"] = 360,["880"] = 360,["881"] = 360,["882"] = 360,["883"] = 360,["884"] = 360,["885"] = 360,["886"] = 361,["887"] = 361,["888"] = 361,["889"] = 362,["890"] = 362,["891"] = 362,["892"] = 362,["893"] = 362,["894"] = 362,["895"] = 362,["896"] = 362,["897"] = 363,["898"] = 363,["899"] = 363,["900"] = 363,["901"] = 363,["902"] = 363,["903"] = 363,["904"] = 363,["905"] = 364,["906"] = 364,["907"] = 364,["908"] = 365,["909"] = 365,["910"] = 365,["911"] = 366,["912"] = 367,["915"] = 368,["916"] = 369,["919"] = 370,["920"] = 370,["921"] = 371,["924"] = 372,["925"] = 373,["926"] = 374,["927"] = 374,["928"] = 374,["929"] = 374,["930"] = 374,["931"] = 374,["932"] = 374,["933"] = 366,["934"] = 358,["935"] = 357,["936"] = 358,["938"] = 358,["939"] = 378,["940"] = 379,["941"] = 378,["942"] = 379,["943"] = 379,["944"] = 379,["945"] = 379,["946"] = 379,["947"] = 378,["948"] = 379,["950"] = 379,["951"] = 380,["952"] = 381,["953"] = 380,["954"] = 381,["955"] = 382,["956"] = 382,["957"] = 382,["958"] = 383,["959"] = 383,["960"] = 383,["961"] = 383,["962"] = 383,["963"] = 383,["964"] = 383,["965"] = 384,["966"] = 384,["967"] = 384,["968"] = 385,["969"] = 386,["970"] = 385,["971"] = 388,["972"] = 388,["973"] = 388,["974"] = 388,["975"] = 389,["976"] = 389,["977"] = 389,["978"] = 389,["979"] = 390,["980"] = 390,["981"] = 390,["982"] = 390,["983"] = 391,["984"] = 392,["987"] = 393,["988"] = 393,["989"] = 394,["992"] = 395,["995"] = 396,["997"] = 396,["1000"] = 396,["1001"] = 396,["1002"] = 396,["1003"] = 396,["1004"] = 396,["1005"] = 396,["1006"] = 396,["1008"] = 391,["1009"] = 381,["1010"] = 380,["1011"] = 381,["1013"] = 381,["1014"] = 399,["1015"] = 400,["1016"] = 399,["1017"] = 400,["1018"] = 402,["1019"] = 402,["1020"] = 402,["1021"] = 402,["1022"] = 402,["1023"] = 402,["1024"] = 402,["1025"] = 402,["1026"] = 402,["1027"] = 403,["1028"] = 403,["1029"] = 403,["1030"] = 404,["1031"] = 404,["1032"] = 404,["1033"] = 405,["1034"] = 405,["1035"] = 405,["1036"] = 406,["1037"] = 407,["1038"] = 407,["1039"] = 408,["1040"] = 408,["1041"] = 408,["1043"] = 406,["1044"] = 410,["1045"] = 410,["1046"] = 410,["1047"] = 410,["1049"] = 410,["1050"] = 411,["1051"] = 412,["1052"] = 413,["1053"] = 413,["1054"] = 413,["1055"] = 414,["1056"] = 415,["1057"] = 415,["1058"] = 415,["1060"] = 415,["1062"] = 415,["1063"] = 416,["1064"] = 411,["1065"] = 418,["1066"] = 418,["1067"] = 418,["1068"] = 419,["1069"] = 419,["1070"] = 419,["1071"] = 420,["1072"] = 421,["1073"] = 421,["1074"] = 421,["1075"] = 421,["1076"] = 421,["1077"] = 421,["1078"] = 421,["1079"] = 420,["1080"] = 423,["1081"] = 423,["1082"] = 423,["1083"] = 424,["1084"] = 424,["1085"] = 424,["1086"] = 425,["1087"] = 425,["1088"] = 425,["1089"] = 426,["1090"] = 426,["1091"] = 426,["1092"] = 427,["1093"] = 427,["1094"] = 427,["1095"] = 428,["1096"] = 429,["1099"] = 430,["1100"] = 430,["1101"] = 430,["1102"] = 431,["1105"] = 432,["1106"] = 432,["1107"] = 432,["1108"] = 432,["1109"] = 432,["1110"] = 432,["1111"] = 432,["1112"] = 428,["1113"] = 400,["1114"] = 399,["1115"] = 400,["1117"] = 400});
local ____exports = {}
local ____dota_ts_adapter = require("lib.dota_ts_adapter")
local BaseItem = ____dota_ts_adapter.BaseItem
local BaseModifier = ____dota_ts_adapter.BaseModifier
local dotaModifierFunction = ____dota_ts_adapter.dotaModifierFunction
local dotaModifierState = ____dota_ts_adapter.dotaModifierState
local registerItem = ____dota_ts_adapter.registerItem
local registerModifier = ____dota_ts_adapter.registerModifier
local ____unit_helpers = require("lib.unit_helpers")
local isEvoCreepUnit = ____unit_helpers.isEvoCreepUnit
local ____item_helpers = require("items.item_helpers")
local EvoItemStateStore = ____item_helpers.EvoItemStateStore
local getItemPotencyMultiplier = ____item_helpers.getItemPotencyMultiplier
local isHeroOrBoss = ____item_helpers.isHeroOrBoss
local isValidUnit = ____item_helpers.isValidUnit
local isWardOrBioTurret = ____item_helpers.isWardOrBioTurret
local markMidasXpBypass = ____item_helpers.markMidasXpBypass
local SCRIPT_PATH = "items/t5/evo_t5_signature_off_a"
local function df(____, names)
    return __TS__ArrayMap(
        names,
        function(____, n) return dotaModifierFunction(nil, n) end
    )
end
local function readSpecial(____, ab, key, fallback)
    return (not ab or ab:IsNull()) and fallback or (ab:GetSpecialValueFor(key) ~= 0 and ab:GetSpecialValueFor(key) or fallback)
end
local function loadSpecs(self, ab, defaults)
    local out = {}
    for ____, ____value in ipairs(__TS__ObjectEntries(defaults)) do
        local k = ____value[1]
        local d = ____value[2]
        out[k] = readSpecial(nil, ab, k, d)
    end
    return out
end
for ____, modName in ipairs({
    "modifier_evo_durandal_passive",
    "modifier_evo_durandal_spellweave",
    "modifier_evo_hand_of_midas_2_passive",
    "modifier_evo_midas_blade_passive",
    "modifier_evo_midas_blade_debuff",
    "modifier_evo_midas_recharge",
    "modifier_evo_scarlet_edge_passive",
    "modifier_evo_scarlet_edge_debuff"
}) do
    LinkLuaModifier(modName, SCRIPT_PATH, 0)
end
local function isPrimaryCopy(self, unit, item)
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
local function getCdrScale(self, unit)
    return math.max(
        0.25,
        math.min(
            1,
            unit:GetCooldownReduction()
        )
    )
end
local function isValidDamageVictim(self, parent, target)
    return isValidUnit(nil, target) and not target:IsBuilding() and not target:IsOther() and target:GetTeamNumber() ~= parent:GetTeamNumber()
end
local function isValidCombatTarget(self, parent, target)
    return isValidDamageVictim(nil, parent, target) and target:IsAlive()
end
local function saveMidas2Charges(self, unit, item, charges)
    if unit:IsIllusion() or item.__evoLastSavedCharges == charges then
        return
    end
    local pid = unit:GetPlayerOwnerID()
    if not PlayerResource:IsValidPlayerID(pid) then
        return
    end
    item.__evoLastSavedCharges = charges
    EvoItemStateStore:setSavedMidasCharges(pid, charges)
end
local function spawnMidasFx(self, caster, target)
    target:EmitSound("DOTA_Item.Hand_Of_Midas")
    local pfx = ParticleManager:CreateParticle("particles/items2_fx/hand_of_midas.vpcf", 1, target)
    ParticleManager:SetParticleControlEnt(
        pfx,
        1,
        caster,
        5,
        "attach_hitloc",
        caster:GetAbsOrigin(),
        true
    )
    ParticleManager:ReleaseParticleIndex(pfx)
end
local function midasCastFilter(self, item, target, allowHeroes)
    if not target or target:IsNull() or not IsValidEntity(target) then
        return 8
    end
    local caster = item:GetCaster()
    if not caster or caster:IsNull() then
        return 8
    end
    if target:GetTeamNumber() == caster:GetTeamNumber() then
        return 1
    end
    if item:GetCurrentCharges() <= 0 then
        return 23
    end
    if allowHeroes and target:IsHero() then
        return 0
    end
    if target:IsHero() or target:IsConsideredHero() or target:IsAncient() or target:IsBuilding() or target:IsOther() then
        return 23
    end
    if IsServer() and not isEvoCreepUnit(nil, target) then
        return 23
    end
    return 0
end
local function syncMidasRechargeBuff(self, unit, item, maxCharges, now)
    local charges = item:GetCurrentCharges()
    if charges < maxCharges and (item.__evoMidasNextChargeAt or 0) > now then
        local rem = math.max(0.1, (item.__evoMidasNextChargeAt or now) - now)
        local mod = unit:AddNewModifier(unit, item, "modifier_evo_midas_recharge", {duration = rem})
        if mod and not mod:IsNull() then
            mod:SetStackCount(math.ceil(rem))
        end
        return
    end
    local existing = unit:FindModifierByName("modifier_evo_midas_recharge")
    if existing and not existing:IsNull() and existing:GetAbility() == item then
        existing:Destroy()
    end
end
local function consumeMidasCharge(self, item, caster, saveForUpgrade)
    local prevCharges = item:GetCurrentCharges()
    if prevCharges <= 0 then
        return false
    end
    local maxCharges = readSpecial(nil, item, "max_charges", 3)
    local restoreTime = readSpecial(nil, item, "charge_restore_time", 105)
    local now = GameRules:GetDOTATime(false, false)
    local nextCharges = prevCharges - 1
    item:SetCurrentCharges(nextCharges)
    if prevCharges >= maxCharges or (item.__evoMidasNextChargeAt or 0) <= now then
        item.__evoMidasNextChargeAt = now + restoreTime * getCdrScale(nil, caster)
    end
    if nextCharges == 0 then
        item:StartCooldown(math.max(0.1, (item.__evoMidasNextChargeAt or now + restoreTime) - now))
    end
    if saveForUpgrade then
        saveMidas2Charges(nil, caster, item, nextCharges)
    end
    syncMidasRechargeBuff(
        nil,
        caster,
        item,
        maxCharges,
        now
    )
    return true
end
local function transmuteCreep(self, item, caster, target)
    local pid = caster:GetPlayerOwnerID()
    local bonusGold = readSpecial(nil, item, "bonus_gold", 160)
    local xpMult = readSpecial(nil, item, "xp_multiplier", 2.1)
    local deathXp = math.max(
        0,
        target:GetDeathXP()
    )
    local isNeutral = target:IsNeutralUnitType() or target:GetTeamNumber() == 4
    local origin = target:GetAbsOrigin()
    spawnMidasFx(nil, caster, target)
    if PlayerResource:IsValidPlayerID(pid) then
        PlayerResource:ModifyGold(pid, bonusGold, true, 13)
        SendOverheadEventMessage(
            nil,
            0,
            target,
            bonusGold,
            nil
        )
        local hero = caster:IsRealHero() and caster or PlayerResource:GetSelectedHeroEntity(pid)
        if hero and not hero:IsNull() and IsValidEntity(hero) and deathXp > 0 then
            local grantXp = math.floor(deathXp * xpMult)
            if grantXp > 0 then
                do
                    pcall(function()
                        markMidasXpBypass(nil, pid, true)
                        hero:AddExperience(
                            grantXp,
                            2,
                            false,
                            true,
                            0
                        )
                    end)
                    do
                        markMidasXpBypass(nil, pid, false)
                    end
                end
            end
        end
    end
    target:SetMinimumGoldBounty(0)
    target:SetMaximumGoldBounty(0)
    target:SetDeathXP(0)
    target:Kill(item, caster)
    if isNeutral then
        local madstone = CreateItem("item_madstone_bundle", nil, nil)
        if madstone and not madstone:IsNull() and IsValidEntity(madstone) then
            CreateItemOnPositionSync(origin, madstone)
            madstone:LaunchLoot(
                false,
                150,
                0.45,
                Vector(
                    origin.x + RandomFloat(-60, 60),
                    origin.y + RandomFloat(-60, 60),
                    origin.z
                ),
                nil
            )
        end
    end
end
local EvoOffPassiveBase = __TS__Class()
EvoOffPassiveBase.name = "EvoOffPassiveBase"
__TS__ClassExtends(EvoOffPassiveBase, BaseModifier)
function EvoOffPassiveBase.prototype.IsPurgable(self)
    return false
end
function EvoOffPassiveBase.prototype.RemoveOnDeath(self)
    return false
end
function EvoOffPassiveBase.prototype.GetAttributes(self)
    return 2
end
____exports.item_evo_durandal = __TS__Class()
local item_evo_durandal = ____exports.item_evo_durandal
item_evo_durandal.name = "item_evo_durandal"
__TS__ClassExtends(item_evo_durandal, BaseItem)
function item_evo_durandal.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_durandal_passive"
end
function item_evo_durandal.prototype.OnSpellStart(self)
    if not IsServer() then
        return
    end
    local caster = self:GetCaster()
    local target = self:GetCursorTarget()
    if not isValidUnit(nil, caster) or not isValidUnit(nil, target) or not target:IsAlive() or target:TriggerSpellAbsorb(self) then
        return
    end
    local baseDmg = readSpecial(nil, self, "burst_damage", 1000)
    caster:EmitSound("DOTA_Item.Dagon.Activate")
    target:EmitSound("DOTA_Item.Dagon5.Target")
    local pfx = ParticleManager:CreateParticle("particles/items_fx/dagon.vpcf", 1, caster)
    ParticleManager:SetParticleControlEnt(
        pfx,
        0,
        caster,
        5,
        "attach_attack1",
        caster:GetAbsOrigin(),
        true
    )
    ParticleManager:SetParticleControlEnt(
        pfx,
        1,
        target,
        5,
        "attach_hitloc",
        target:GetAbsOrigin(),
        true
    )
    ParticleManager:SetParticleControl(
        pfx,
        2,
        Vector(
            baseDmg * getItemPotencyMultiplier(nil, caster),
            0,
            0
        )
    )
    ParticleManager:ReleaseParticleIndex(pfx)
    if target:IsIllusion() then
        target:Kill(self, caster)
    else
        ApplyDamage({
            victim = target,
            attacker = caster,
            ability = self,
            damage = baseDmg,
            damage_type = 2
        })
    end
    if not caster:IsIllusion() and caster:IsAlive() then
        for ____, mod in ipairs(caster:FindAllModifiersByName("modifier_evo_durandal_passive")) do
            if mod and not mod:IsNull() then
                mod:markSpellweaveTriggered()
            end
        end
        caster:AddNewModifier(
            caster,
            self,
            "modifier_evo_durandal_spellweave",
            {
                duration = readSpecial(nil, self, "spellweave_duration", 4),
                bonusPct = readSpecial(nil, self, "burst_spellweave_bonus_pct", 30)
            }
        )
    end
end
item_evo_durandal = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_durandal")},
    item_evo_durandal
)
____exports.item_evo_durandal = item_evo_durandal
____exports.modifier_evo_durandal_passive = __TS__Class()
local modifier_evo_durandal_passive = ____exports.modifier_evo_durandal_passive
modifier_evo_durandal_passive.name = "modifier_evo_durandal_passive"
__TS__ClassExtends(modifier_evo_durandal_passive, EvoOffPassiveBase)
function modifier_evo_durandal_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_durandal_passive.prototype.OnCreated(self)
    self:initValues()
    self.lastSpellweaveAt = -999
end
function modifier_evo_durandal_passive.prototype.OnRefresh(self)
    self:initValues()
    self.lastSpellweaveAt = self.lastSpellweaveAt or -999
end
function modifier_evo_durandal_passive.prototype.initValues(self)
    self.v = loadSpecs(
        nil,
        self:GetAbility(),
        {
            bonus_all_stats = 12,
            bonus_health = 250,
            bonus_mana = 450,
            bonus_hp_regen = 5.5,
            bonus_mana_regen = 2.25,
            cast_range_bonus = 200,
            arcane_siphon_pct = 5,
            arcane_siphon_creep_pct = 50,
            spellweave_cooldown = 1.5,
            spellweave_duration = 4
        }
    )
end
function modifier_evo_durandal_passive.prototype.markSpellweaveTriggered(self)
    self.lastSpellweaveAt = GameRules:GetDOTATime(false, false)
end
function modifier_evo_durandal_passive.prototype.DeclareFunctions(self)
    return df(nil, {
        "MODIFIER_PROPERTY_STATS_STRENGTH_BONUS",
        "MODIFIER_PROPERTY_STATS_AGILITY_BONUS",
        "MODIFIER_PROPERTY_STATS_INTELLECT_BONUS",
        "MODIFIER_PROPERTY_HEALTH_BONUS",
        "MODIFIER_PROPERTY_MANA_BONUS",
        "MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT",
        "MODIFIER_PROPERTY_MANA_REGEN_CONSTANT",
        "MODIFIER_PROPERTY_CAST_RANGE_BONUS",
        "MODIFIER_EVENT_ON_TAKEDAMAGE",
        "MODIFIER_EVENT_ON_ABILITY_EXECUTED"
    })
end
function modifier_evo_durandal_passive.prototype.GetModifierBonusStats_Strength(self)
    local ____opt_0 = self.v
    return ____opt_0 and ____opt_0.bonus_all_stats or 12
end
function modifier_evo_durandal_passive.prototype.GetModifierBonusStats_Agility(self)
    local ____opt_2 = self.v
    return ____opt_2 and ____opt_2.bonus_all_stats or 12
end
function modifier_evo_durandal_passive.prototype.GetModifierBonusStats_Intellect(self)
    local ____opt_4 = self.v
    return ____opt_4 and ____opt_4.bonus_all_stats or 12
end
function modifier_evo_durandal_passive.prototype.GetModifierHealthBonus(self)
    local ____opt_6 = self.v
    return ____opt_6 and ____opt_6.bonus_health or 250
end
function modifier_evo_durandal_passive.prototype.GetModifierManaBonus(self)
    local ____opt_8 = self.v
    return ____opt_8 and ____opt_8.bonus_mana or 450
end
function modifier_evo_durandal_passive.prototype.GetModifierConstantHealthRegen(self)
    local ____opt_10 = self.v
    return ____opt_10 and ____opt_10.bonus_hp_regen or 5.5
end
function modifier_evo_durandal_passive.prototype.GetModifierConstantManaRegen(self)
    local ____opt_12 = self.v
    return ____opt_12 and ____opt_12.bonus_mana_regen or 2.25
end
function modifier_evo_durandal_passive.prototype.GetModifierCastRangeBonus(self)
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) or not isPrimaryCopy(
        nil,
        parent,
        self:GetAbility()
    ) or parent:HasItemInInventory("item_aether_lens") then
        return 0
    end
    local ____opt_14 = self.v
    return ____opt_14 and ____opt_14.cast_range_bonus or 200
end
function modifier_evo_durandal_passive.prototype.OnTakeDamage(self, event)
    if not IsServer() or bit.band(
        event.damage_flags,
        bit.bor(16, 32)
    ) ~= 0 then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or not parent:IsAlive() or parent:IsIllusion() or isWardOrBioTurret(nil, parent) then
        return
    end
    if not ab or ab:IsNull() or not isPrimaryCopy(nil, parent, ab) or event.attacker ~= parent or event.damage <= 0 then
        return
    end
    if event.damage_type ~= 2 then
        return
    end
    if event.damage_category ~= 0 and (not event.inflictor or event.inflictor:IsNull()) then
        return
    end
    if not isValidDamageVictim(nil, parent, event.unit) then
        return
    end
    local ____event_damage_18 = event.damage
    local ____opt_16 = self.v
    local ____temp_22 = ____event_damage_18 * ((____opt_16 and ____opt_16.arcane_siphon_pct or 5) / 100)
    local ____temp_21
    if not isHeroOrBoss(nil, event.unit) then
        local ____opt_19 = self.v
        ____temp_21 = (____opt_19 and ____opt_19.arcane_siphon_creep_pct or 50) / 100
    else
        ____temp_21 = 1
    end
    local mana = ____temp_22 * ____temp_21
    if mana > 0 then
        parent:GiveMana(mana)
    end
end
function modifier_evo_durandal_passive.prototype.OnAbilityExecuted(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or parent:IsIllusion() or not ab or ab:IsNull() or not isPrimaryCopy(nil, parent, ab) or event.unit ~= parent then
        return
    end
    if not event.ability or event.ability:IsNull() or event.ability == ab or event.ability:IsItem() or event.ability:IsToggle() or not event.ability:ProcsMagicStick() then
        return
    end
    local now = GameRules:GetDOTATime(false, false)
    local ____temp_25 = now - (self.lastSpellweaveAt or -999)
    local ____opt_23 = self.v
    if ____temp_25 < (____opt_23 and ____opt_23.spellweave_cooldown or 1.5) then
        return
    end
    self.lastSpellweaveAt = now
    local ____parent_AddNewModifier_28 = parent.AddNewModifier
    local ____opt_26 = self.v
    ____parent_AddNewModifier_28(
        parent,
        parent,
        ab,
        "modifier_evo_durandal_spellweave",
        {duration = ____opt_26 and ____opt_26.spellweave_duration or 4, bonusPct = 0}
    )
end
modifier_evo_durandal_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_durandal_passive")},
    modifier_evo_durandal_passive
)
____exports.modifier_evo_durandal_passive = modifier_evo_durandal_passive
____exports.modifier_evo_durandal_spellweave = __TS__Class()
local modifier_evo_durandal_spellweave = ____exports.modifier_evo_durandal_spellweave
modifier_evo_durandal_spellweave.name = "modifier_evo_durandal_spellweave"
__TS__ClassExtends(modifier_evo_durandal_spellweave, BaseModifier)
function modifier_evo_durandal_spellweave.prototype.IsHidden(self)
    return false
end
function modifier_evo_durandal_spellweave.prototype.IsDebuff(self)
    return false
end
function modifier_evo_durandal_spellweave.prototype.IsPurgable(self)
    return true
end
function modifier_evo_durandal_spellweave.prototype.GetTexture(self)
    return "item_durandal"
end
function modifier_evo_durandal_spellweave.prototype.OnCreated(self, params)
    self.bonusPct = 0
    self.spellweaveDmg = 60
    self:SetHasCustomTransmitterData(true)
    if IsServer() then
        self:updateDamage(params and params.bonusPct or 0, false)
    end
end
function modifier_evo_durandal_spellweave.prototype.OnRefresh(self, params)
    if IsServer() then
        self:updateDamage(params and params.bonusPct or 0, true)
    end
end
function modifier_evo_durandal_spellweave.prototype.updateDamage(self, incomingPct, isRefresh)
    local parent = self:GetParent()
    local ab = self:GetAbility()
    self.bonusPct = isRefresh and math.max(self.bonusPct or 0, incomingPct) or incomingPct
    local heroInt = isValidUnit(nil, parent) and parent:IsHero() and parent:GetIntellect(false) or 0
    self.spellweaveDmg = (readSpecial(nil, ab, "spellweave_base_damage", 60) + heroInt * (readSpecial(nil, ab, "spellweave_int_pct", 85) / 100)) * (1 + self.bonusPct / 100)
    self:SendBuffRefreshToClients()
end
function modifier_evo_durandal_spellweave.prototype.AddCustomTransmitterData(self)
    return {dmg = math.floor((self.spellweaveDmg or 60) + 0.5)}
end
function modifier_evo_durandal_spellweave.prototype.HandleCustomTransmitterData(self, data)
    self.spellweaveDmg = data.dmg or 60
end
function modifier_evo_durandal_spellweave.prototype.CheckState(self)
    local p = self:GetParent()
    return isValidUnit(nil, p) and not p:IsIllusion() and ({[dotaModifierState(nil, "MODIFIER_STATE_CANNOT_MISS")] = true}) or ({})
end
function modifier_evo_durandal_spellweave.prototype.DeclareFunctions(self)
    return df(nil, {"MODIFIER_PROPERTY_TOOLTIP", "MODIFIER_EVENT_ON_ATTACK_LANDED"})
end
function modifier_evo_durandal_spellweave.prototype.OnTooltip(self)
    return math.floor((self.spellweaveDmg or 60) + 0.5)
end
function modifier_evo_durandal_spellweave.prototype.OnAttackLanded(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) or parent:IsIllusion() or isWardOrBioTurret(nil, parent) or event.attacker ~= parent or not isValidCombatTarget(nil, parent, event.target) then
        return
    end
    local ab = self:GetAbility()
    ApplyDamage({
        victim = event.target,
        attacker = parent,
        ability = ab and not ab:IsNull() and ab or nil,
        damage = self.spellweaveDmg or 60,
        damage_type = 2
    })
    event.target:EmitSound("Item.Phylactery.Target")
    self:Destroy()
end
modifier_evo_durandal_spellweave = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_durandal_spellweave")},
    modifier_evo_durandal_spellweave
)
____exports.modifier_evo_durandal_spellweave = modifier_evo_durandal_spellweave
local EvoMidasPassiveBase = __TS__Class()
EvoMidasPassiveBase.name = "EvoMidasPassiveBase"
__TS__ClassExtends(EvoMidasPassiveBase, EvoOffPassiveBase)
function EvoMidasPassiveBase.prototype.isMidas2(self)
    return false
end
function EvoMidasPassiveBase.prototype.OnCreated(self)
    self:initSpecs()
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local item = self:GetAbility()
    if not isValidUnit(nil, parent) or not item or item:IsNull() or parent:IsIllusion() then
        return
    end
    local pid = parent:GetPlayerOwnerID()
    local now = GameRules:GetDOTATime(false, false)
    if not item.__evoMidasInit then
        item.__evoMidasInit = true
        local ____PlayerResource_IsValidPlayerID_result_33
        if PlayerResource:IsValidPlayerID(pid) then
            ____PlayerResource_IsValidPlayerID_result_33 = EvoItemStateStore:consumeSavedMidasCharges(pid)
        else
            ____PlayerResource_IsValidPlayerID_result_33 = nil
        end
        local preserved = ____PlayerResource_IsValidPlayerID_result_33
        local initial = self:isMidas2() and math.min(self.v.max_charges, 1 + (preserved or 0)) or math.min(self.v.max_charges, preserved ~= nil and preserved or 1)
        item:SetCurrentCharges(initial)
        item.__evoMidasNextChargeAt = initial < self.v.max_charges and now + self.v.charge_restore_time * getCdrScale(nil, parent) or 0
    elseif PlayerResource:IsValidPlayerID(pid) then
        EvoItemStateStore:consumeSavedMidasCharges(pid)
    end
    if isPrimaryCopy(nil, parent, item) then
        self:syncChargeState(parent, item, now)
        self:StartIntervalThink(0.25)
    end
end
function EvoMidasPassiveBase.prototype.OnRefresh(self)
    self:initSpecs()
end
function EvoMidasPassiveBase.prototype.initSpecs(self)
    self.v = loadSpecs(
        nil,
        self:GetAbility(),
        {bonus_attack_speed = 40, bonus_damage = 0, max_charges = 3, charge_restore_time = 105}
    )
end
function EvoMidasPassiveBase.prototype.syncChargeState(self, parent, item, now)
    local ____opt_34 = self.v
    local maxC = ____opt_34 and ____opt_34.max_charges or 3
    local ____opt_36 = self.v
    local restore = ____opt_36 and ____opt_36.charge_restore_time or 105
    local charges = item:GetCurrentCharges()
    if charges < maxC then
        if (item.__evoMidasNextChargeAt or 0) <= 0 then
            item.__evoMidasNextChargeAt = now + restore * getCdrScale(nil, parent)
        end
        while charges < maxC and now >= (item.__evoMidasNextChargeAt or 0) do
            charges = charges + 1
            item:SetCurrentCharges(charges)
            if not item:IsCooldownReady() then
                item:EndCooldown()
            end
            item.__evoMidasNextChargeAt = charges < maxC and (item.__evoMidasNextChargeAt or now) + restore * getCdrScale(nil, parent) or 0
        end
        if charges == 0 and item:IsCooldownReady() then
            item:StartCooldown(math.max(0.1, (item.__evoMidasNextChargeAt or now + restore) - now))
        end
    else
        item.__evoMidasNextChargeAt = 0
        if not item:IsCooldownReady() then
            item:EndCooldown()
        end
    end
    if self:isMidas2() then
        saveMidas2Charges(nil, parent, item, charges)
    end
    syncMidasRechargeBuff(
        nil,
        parent,
        item,
        maxC,
        now
    )
end
function EvoMidasPassiveBase.prototype.OnIntervalThink(self)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local item = self:GetAbility()
    if not isValidUnit(nil, parent) or not item or item:IsNull() or parent:IsIllusion() or not isPrimaryCopy(nil, parent, item) then
        return
    end
    self:syncChargeState(
        parent,
        item,
        GameRules:GetDOTATime(false, false)
    )
end
function EvoMidasPassiveBase.prototype.OnDestroy(self)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local item = self:GetAbility()
    if not isValidUnit(nil, parent) or parent:IsIllusion() then
        return
    end
    if self:isMidas2() and item and not item:IsNull() then
        saveMidas2Charges(
            nil,
            parent,
            item,
            item:GetCurrentCharges()
        )
    end
    local existing = parent:FindModifierByName("modifier_evo_midas_recharge")
    if existing and not existing:IsNull() and (not item or item:IsNull() or existing:GetAbility() == item) then
        existing:Destroy()
    end
end
function EvoMidasPassiveBase.prototype.DeclareFunctions(self)
    return df(nil, {"MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT", "MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE"})
end
function EvoMidasPassiveBase.prototype.GetModifierAttackSpeedBonus_Constant(self)
    local ____opt_38 = self.v
    return ____opt_38 and ____opt_38.bonus_attack_speed or 40
end
function EvoMidasPassiveBase.prototype.GetModifierPreAttack_BonusDamage(self)
    local ____opt_40 = self.v
    return ____opt_40 and ____opt_40.bonus_damage or 0
end
____exports.item_evo_hand_of_midas_2 = __TS__Class()
local item_evo_hand_of_midas_2 = ____exports.item_evo_hand_of_midas_2
item_evo_hand_of_midas_2.name = "item_evo_hand_of_midas_2"
__TS__ClassExtends(item_evo_hand_of_midas_2, BaseItem)
function item_evo_hand_of_midas_2.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_hand_of_midas_2_passive"
end
function item_evo_hand_of_midas_2.prototype.CastFilterResultTarget(self, target)
    return midasCastFilter(nil, self, target, false)
end
function item_evo_hand_of_midas_2.prototype.GetCustomCastErrorTarget(self, _target)
    return self:GetCurrentCharges() <= 0 and "#dota_hud_error_no_charges" or "#dota_hud_error_cant_cast"
end
function item_evo_hand_of_midas_2.prototype.OnSpellStart(self)
    if not IsServer() then
        return
    end
    local caster = self:GetCaster()
    local target = self:GetCursorTarget()
    if not isValidUnit(nil, caster) or not isValidUnit(nil, target) or not target:IsAlive() then
        return
    end
    if target:IsHero() or target:IsConsideredHero() or target:IsAncient() or not isEvoCreepUnit(nil, target) then
        return
    end
    if consumeMidasCharge(nil, self, caster, true) then
        transmuteCreep(nil, self, caster, target)
    end
end
item_evo_hand_of_midas_2 = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_hand_of_midas_2")},
    item_evo_hand_of_midas_2
)
____exports.item_evo_hand_of_midas_2 = item_evo_hand_of_midas_2
____exports.modifier_evo_hand_of_midas_2_passive = __TS__Class()
local modifier_evo_hand_of_midas_2_passive = ____exports.modifier_evo_hand_of_midas_2_passive
modifier_evo_hand_of_midas_2_passive.name = "modifier_evo_hand_of_midas_2_passive"
__TS__ClassExtends(modifier_evo_hand_of_midas_2_passive, EvoMidasPassiveBase)
function modifier_evo_hand_of_midas_2_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_hand_of_midas_2_passive.prototype.isMidas2(self)
    return true
end
modifier_evo_hand_of_midas_2_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_hand_of_midas_2_passive")},
    modifier_evo_hand_of_midas_2_passive
)
____exports.modifier_evo_hand_of_midas_2_passive = modifier_evo_hand_of_midas_2_passive
____exports.item_evo_midas_blade = __TS__Class()
local item_evo_midas_blade = ____exports.item_evo_midas_blade
item_evo_midas_blade.name = "item_evo_midas_blade"
__TS__ClassExtends(item_evo_midas_blade, BaseItem)
function item_evo_midas_blade.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_midas_blade_passive"
end
function item_evo_midas_blade.prototype.CastFilterResultTarget(self, target)
    return midasCastFilter(nil, self, target, true)
end
function item_evo_midas_blade.prototype.GetCustomCastErrorTarget(self, _target)
    return self:GetCurrentCharges() <= 0 and "#dota_hud_error_no_charges" or "#dota_hud_error_cant_cast"
end
function item_evo_midas_blade.prototype.OnSpellStart(self)
    if not IsServer() then
        return
    end
    local caster = self:GetCaster()
    local target = self:GetCursorTarget()
    if not isValidUnit(nil, caster) or not isValidUnit(nil, target) or not target:IsAlive() then
        return
    end
    if not target:IsHero() and (target:IsConsideredHero() or target:IsAncient() or not isEvoCreepUnit(nil, target)) then
        return
    end
    if not consumeMidasCharge(nil, self, caster, false) then
        return
    end
    if not target:IsHero() then
        transmuteCreep(nil, self, caster, target)
        return
    end
    if target:TriggerSpellAbsorb(self) then
        return
    end
    spawnMidasFx(nil, caster, target)
    local pid = caster:GetPlayerOwnerID()
    if target:IsRealHero() and PlayerResource:IsValidPlayerID(pid) then
        local hitGold = readSpecial(nil, self, "hero_hit_gold", 100)
        PlayerResource:ModifyGold(pid, hitGold, true, 19)
        SendOverheadEventMessage(
            nil,
            0,
            target,
            hitGold,
            nil
        )
        target:AddNewModifier(
            caster,
            self,
            "modifier_evo_midas_blade_debuff",
            {duration = readSpecial(nil, self, "hero_debuff_duration", 4)}
        )
    end
    local dmg = readSpecial(nil, self, "hero_base_damage", 150) + target:GetHealth() * (readSpecial(nil, self, "hero_current_hp_pct", 10) / 100)
    ApplyDamage({
        victim = target,
        attacker = caster,
        ability = self,
        damage = dmg,
        damage_type = 1
    })
end
item_evo_midas_blade = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_midas_blade")},
    item_evo_midas_blade
)
____exports.item_evo_midas_blade = item_evo_midas_blade
____exports.modifier_evo_midas_blade_passive = __TS__Class()
local modifier_evo_midas_blade_passive = ____exports.modifier_evo_midas_blade_passive
modifier_evo_midas_blade_passive.name = "modifier_evo_midas_blade_passive"
__TS__ClassExtends(modifier_evo_midas_blade_passive, EvoMidasPassiveBase)
function modifier_evo_midas_blade_passive.prototype.IsHidden(self)
    return true
end
modifier_evo_midas_blade_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_midas_blade_passive")},
    modifier_evo_midas_blade_passive
)
____exports.modifier_evo_midas_blade_passive = modifier_evo_midas_blade_passive
____exports.modifier_evo_midas_recharge = __TS__Class()
local modifier_evo_midas_recharge = ____exports.modifier_evo_midas_recharge
modifier_evo_midas_recharge.name = "modifier_evo_midas_recharge"
__TS__ClassExtends(modifier_evo_midas_recharge, BaseModifier)
function modifier_evo_midas_recharge.prototype.IsHidden(self)
    return false
end
function modifier_evo_midas_recharge.prototype.IsDebuff(self)
    return false
end
function modifier_evo_midas_recharge.prototype.IsPurgable(self)
    return false
end
function modifier_evo_midas_recharge.prototype.RemoveOnDeath(self)
    return false
end
function modifier_evo_midas_recharge.prototype.GetTexture(self)
    local ab = self:GetAbility()
    return ab and not ab:IsNull() and ab:GetAbilityName() == "item_evo_midas_blade" and "item_midas_sword" or "item_hand_of_midas_custom_two"
end
function modifier_evo_midas_recharge.prototype.DeclareFunctions(self)
    return df(nil, {"MODIFIER_PROPERTY_TOOLTIP"})
end
function modifier_evo_midas_recharge.prototype.OnTooltip(self)
    return self:GetStackCount()
end
modifier_evo_midas_recharge = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_midas_recharge")},
    modifier_evo_midas_recharge
)
____exports.modifier_evo_midas_recharge = modifier_evo_midas_recharge
____exports.modifier_evo_midas_blade_debuff = __TS__Class()
local modifier_evo_midas_blade_debuff = ____exports.modifier_evo_midas_blade_debuff
modifier_evo_midas_blade_debuff.name = "modifier_evo_midas_blade_debuff"
__TS__ClassExtends(modifier_evo_midas_blade_debuff, BaseModifier)
function modifier_evo_midas_blade_debuff.prototype.IsHidden(self)
    return false
end
function modifier_evo_midas_blade_debuff.prototype.IsDebuff(self)
    return true
end
function modifier_evo_midas_blade_debuff.prototype.IsPurgable(self)
    return true
end
function modifier_evo_midas_blade_debuff.prototype.GetTexture(self)
    return "item_midas_sword"
end
function modifier_evo_midas_blade_debuff.prototype.OnCreated(self)
    self.killGold = readSpecial(
        nil,
        self:GetAbility(),
        "hero_kill_gold",
        200
    )
end
function modifier_evo_midas_blade_debuff.prototype.OnRefresh(self)
    self.killGold = readSpecial(
        nil,
        self:GetAbility(),
        "hero_kill_gold",
        200
    )
end
function modifier_evo_midas_blade_debuff.prototype.DeclareFunctions(self)
    return df(nil, {"MODIFIER_PROPERTY_TOOLTIP", "MODIFIER_EVENT_ON_DEATH"})
end
function modifier_evo_midas_blade_debuff.prototype.OnTooltip(self)
    return self.killGold or 200
end
function modifier_evo_midas_blade_debuff.prototype.OnDeath(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) or event.unit ~= parent or not parent:IsRealHero() or parent:IsReincarnating() then
        return
    end
    local caster = self:GetCaster()
    local pid = isValidUnit(nil, caster) and caster:GetPlayerOwnerID() or -1
    if not PlayerResource:IsValidPlayerID(pid) then
        return
    end
    local bonus = self.killGold or 200
    PlayerResource:ModifyGold(pid, bonus, true, 19)
    SendOverheadEventMessage(
        nil,
        0,
        parent,
        bonus,
        nil
    )
end
modifier_evo_midas_blade_debuff = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_midas_blade_debuff")},
    modifier_evo_midas_blade_debuff
)
____exports.modifier_evo_midas_blade_debuff = modifier_evo_midas_blade_debuff
____exports.item_evo_scarlet_edge = __TS__Class()
local item_evo_scarlet_edge = ____exports.item_evo_scarlet_edge
item_evo_scarlet_edge.name = "item_evo_scarlet_edge"
__TS__ClassExtends(item_evo_scarlet_edge, BaseItem)
function item_evo_scarlet_edge.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_scarlet_edge_passive"
end
item_evo_scarlet_edge = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_scarlet_edge")},
    item_evo_scarlet_edge
)
____exports.item_evo_scarlet_edge = item_evo_scarlet_edge
____exports.modifier_evo_scarlet_edge_passive = __TS__Class()
local modifier_evo_scarlet_edge_passive = ____exports.modifier_evo_scarlet_edge_passive
modifier_evo_scarlet_edge_passive.name = "modifier_evo_scarlet_edge_passive"
__TS__ClassExtends(modifier_evo_scarlet_edge_passive, EvoOffPassiveBase)
function modifier_evo_scarlet_edge_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_scarlet_edge_passive.prototype.OnCreated(self)
    self.v = loadSpecs(
        nil,
        self:GetAbility(),
        {bonus_damage = 70, bonus_health = 300, bonus_agility = 10, debuff_duration = 4}
    )
end
function modifier_evo_scarlet_edge_passive.prototype.OnRefresh(self)
    self:OnCreated()
end
function modifier_evo_scarlet_edge_passive.prototype.DeclareFunctions(self)
    return df(nil, {"MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE", "MODIFIER_PROPERTY_HEALTH_BONUS", "MODIFIER_PROPERTY_STATS_AGILITY_BONUS", "MODIFIER_EVENT_ON_ATTACK_LANDED"})
end
function modifier_evo_scarlet_edge_passive.prototype.GetModifierPreAttack_BonusDamage(self)
    local ____opt_42 = self.v
    return ____opt_42 and ____opt_42.bonus_damage or 70
end
function modifier_evo_scarlet_edge_passive.prototype.GetModifierHealthBonus(self)
    local ____opt_44 = self.v
    return ____opt_44 and ____opt_44.bonus_health or 300
end
function modifier_evo_scarlet_edge_passive.prototype.GetModifierBonusStats_Agility(self)
    local ____opt_46 = self.v
    return ____opt_46 and ____opt_46.bonus_agility or 10
end
function modifier_evo_scarlet_edge_passive.prototype.OnAttackLanded(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or parent:IsIllusion() or isWardOrBioTurret(nil, parent) then
        return
    end
    if not ab or ab:IsNull() or not isPrimaryCopy(nil, parent, ab) or event.attacker ~= parent or not isValidCombatTarget(nil, parent, event.target) then
        return
    end
    local ____self_50 = event.target
    local ____self_50_AddNewModifier_51 = ____self_50.AddNewModifier
    local ____opt_48 = self.v
    ____self_50_AddNewModifier_51(
        ____self_50,
        parent,
        ab,
        "modifier_evo_scarlet_edge_debuff",
        {
            duration = ____opt_48 and ____opt_48.debuff_duration or 4,
            is_ranged = parent:IsRangedAttacker() and 1 or 0
        }
    )
end
modifier_evo_scarlet_edge_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_scarlet_edge_passive")},
    modifier_evo_scarlet_edge_passive
)
____exports.modifier_evo_scarlet_edge_passive = modifier_evo_scarlet_edge_passive
____exports.modifier_evo_scarlet_edge_debuff = __TS__Class()
local modifier_evo_scarlet_edge_debuff = ____exports.modifier_evo_scarlet_edge_debuff
modifier_evo_scarlet_edge_debuff.name = "modifier_evo_scarlet_edge_debuff"
__TS__ClassExtends(modifier_evo_scarlet_edge_debuff, BaseModifier)
function modifier_evo_scarlet_edge_debuff.prototype.IsHidden(self)
    return false
end
function modifier_evo_scarlet_edge_debuff.prototype.IsDebuff(self)
    return true
end
function modifier_evo_scarlet_edge_debuff.prototype.IsPurgable(self)
    return true
end
function modifier_evo_scarlet_edge_debuff.prototype.GetTexture(self)
    return "item_scarlet_edge"
end
function modifier_evo_scarlet_edge_debuff.prototype.GetEffectName(self)
    return "particles/items2_fx/sange_maim.vpcf"
end
function modifier_evo_scarlet_edge_debuff.prototype.GetEffectAttachType(self)
    return 1
end
function modifier_evo_scarlet_edge_debuff.prototype.OnCreated(self, params)
    self:initValues(params)
    self:SetHasCustomTransmitterData(true)
    if IsServer() then
        self:SendBuffRefreshToClients()
        self:StartIntervalThink(self.tickInterval)
    end
end
function modifier_evo_scarlet_edge_debuff.prototype.OnRefresh(self, params)
    self:initValues(params)
    if IsServer() then
        self:SendBuffRefreshToClients()
    end
end
function modifier_evo_scarlet_edge_debuff.prototype.initValues(self, params)
    local ab = self:GetAbility()
    self.healReduction = readSpecial(nil, ab, "heal_reduction", 45)
    self.dps = readSpecial(nil, ab, "dps", 40)
    self.tickInterval = readSpecial(nil, ab, "tick_interval", 0.5)
    local caster = self:GetCaster()
    local ____temp_54
    if (params and params.is_ranged) ~= nil then
        ____temp_54 = params.is_ranged ~= 0
    else
        ____temp_54 = isValidUnit(nil, caster) and caster:IsRangedAttacker()
    end
    local isRanged = ____temp_54
    self.slowPct = isRanged and readSpecial(nil, ab, "slow_ranged", 10) or readSpecial(nil, ab, "slow_melee", 16)
end
function modifier_evo_scarlet_edge_debuff.prototype.AddCustomTransmitterData(self)
    return {slowPct = self.slowPct or 16}
end
function modifier_evo_scarlet_edge_debuff.prototype.HandleCustomTransmitterData(self, data)
    self.slowPct = data.slowPct or 16
end
function modifier_evo_scarlet_edge_debuff.prototype.DeclareFunctions(self)
    return df(nil, {
        "MODIFIER_PROPERTY_HEAL_AMPLIFY_PERCENTAGE_TARGET",
        "MODIFIER_PROPERTY_HP_REGEN_AMPLIFY_PERCENTAGE",
        "MODIFIER_PROPERTY_LIFESTEAL_AMPLIFY_PERCENTAGE",
        "MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE",
        "MODIFIER_PROPERTY_TOOLTIP"
    })
end
function modifier_evo_scarlet_edge_debuff.prototype.GetModifierHealAmplify_PercentageTarget(self)
    return -(self.healReduction or 45)
end
function modifier_evo_scarlet_edge_debuff.prototype.GetModifierHPRegenAmplify_Percentage(self)
    return -(self.healReduction or 45)
end
function modifier_evo_scarlet_edge_debuff.prototype.GetModifierLifestealRegenAmplify_Percentage(self)
    return -(self.healReduction or 45)
end
function modifier_evo_scarlet_edge_debuff.prototype.GetModifierMoveSpeedBonus_Percentage(self)
    return -(self.slowPct or 16)
end
function modifier_evo_scarlet_edge_debuff.prototype.OnTooltip(self)
    return self.dps or 40
end
function modifier_evo_scarlet_edge_debuff.prototype.OnIntervalThink(self)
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
        damage = (self.dps or 40) * (self.tickInterval or 0.5),
        damage_type = 2
    })
end
modifier_evo_scarlet_edge_debuff = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_scarlet_edge_debuff")},
    modifier_evo_scarlet_edge_debuff
)
____exports.modifier_evo_scarlet_edge_debuff = modifier_evo_scarlet_edge_debuff
return ____exports
