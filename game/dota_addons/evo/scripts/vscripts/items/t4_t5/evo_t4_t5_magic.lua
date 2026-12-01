local ____lualib = require("lualib_bundle")
local __TS__ObjectEntries = ____lualib.__TS__ObjectEntries
local __TS__Class = ____lualib.__TS__Class
local __TS__ClassExtends = ____lualib.__TS__ClassExtends
local __TS__DecorateLegacy = ____lualib.__TS__DecorateLegacy
local __TS__SparseArrayNew = ____lualib.__TS__SparseArrayNew
local __TS__SparseArrayPush = ____lualib.__TS__SparseArrayPush
local __TS__SparseArraySpread = ____lualib.__TS__SparseArraySpread
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["12"] = 1,["13"] = 1,["14"] = 1,["15"] = 1,["16"] = 1,["17"] = 1,["18"] = 2,["19"] = 3,["20"] = 3,["21"] = 3,["22"] = 4,["23"] = 4,["24"] = 4,["25"] = 4,["26"] = 7,["27"] = 9,["28"] = 9,["29"] = 9,["30"] = 9,["31"] = 9,["32"] = 9,["33"] = 9,["34"] = 9,["35"] = 9,["36"] = 9,["37"] = 9,["38"] = 9,["39"] = 9,["40"] = 14,["42"] = 16,["43"] = 17,["44"] = 17,["46"] = 18,["47"] = 19,["48"] = 16,["49"] = 22,["50"] = 23,["51"] = 24,["52"] = 24,["53"] = 24,["54"] = 24,["56"] = 25,["57"] = 22,["58"] = 28,["59"] = 29,["60"] = 29,["62"] = 30,["64"] = 31,["65"] = 31,["66"] = 32,["67"] = 33,["68"] = 34,["70"] = 31,["73"] = 37,["74"] = 28,["75"] = 40,["76"] = 40,["77"] = 40,["78"] = 42,["79"] = 42,["80"] = 42,["81"] = 43,["82"] = 43,["83"] = 43,["84"] = 44,["85"] = 44,["86"] = 44,["87"] = 45,["88"] = 45,["89"] = 45,["90"] = 46,["91"] = 46,["92"] = 46,["93"] = 46,["94"] = 46,["95"] = 46,["96"] = 46,["97"] = 47,["98"] = 47,["99"] = 47,["100"] = 47,["101"] = 47,["102"] = 47,["103"] = 47,["104"] = 48,["105"] = 49,["106"] = 49,["107"] = 49,["108"] = 49,["109"] = 49,["110"] = 49,["111"] = 49,["112"] = 49,["113"] = 49,["114"] = 49,["115"] = 49,["116"] = 49,["117"] = 49,["118"] = 49,["119"] = 49,["120"] = 48,["121"] = 57,["122"] = 57,["123"] = 57,["124"] = 57,["125"] = 58,["126"] = 58,["127"] = 58,["128"] = 58,["129"] = 58,["130"] = 58,["131"] = 59,["132"] = 59,["133"] = 59,["134"] = 59,["135"] = 59,["136"] = 59,["137"] = 60,["138"] = 60,["139"] = 60,["140"] = 60,["141"] = 61,["142"] = 61,["143"] = 61,["144"] = 61,["145"] = 62,["146"] = 62,["147"] = 62,["148"] = 62,["149"] = 63,["150"] = 63,["151"] = 63,["152"] = 63,["153"] = 64,["154"] = 64,["155"] = 64,["156"] = 64,["157"] = 65,["158"] = 65,["159"] = 65,["160"] = 65,["161"] = 66,["162"] = 66,["163"] = 66,["164"] = 66,["165"] = 67,["166"] = 67,["167"] = 67,["168"] = 67,["169"] = 68,["170"] = 68,["171"] = 68,["172"] = 68,["173"] = 69,["174"] = 69,["175"] = 69,["176"] = 69,["177"] = 72,["178"] = 72,["179"] = 72,["180"] = 75,["181"] = 75,["182"] = 75,["183"] = 76,["184"] = 76,["185"] = 76,["186"] = 77,["187"] = 77,["188"] = 77,["189"] = 78,["190"] = 78,["191"] = 78,["192"] = 79,["193"] = 79,["194"] = 79,["195"] = 80,["196"] = 81,["197"] = 82,["198"] = 83,["199"] = 84,["200"] = 84,["202"] = 80,["203"] = 86,["204"] = 86,["205"] = 86,["207"] = 86,["208"] = 87,["209"] = 88,["210"] = 89,["213"] = 90,["214"] = 90,["215"] = 90,["216"] = 90,["217"] = 91,["218"] = 92,["219"] = 93,["220"] = 94,["221"] = 95,["222"] = 95,["223"] = 95,["224"] = 95,["225"] = 95,["226"] = 95,["227"] = 95,["228"] = 98,["229"] = 99,["230"] = 99,["231"] = 99,["232"] = 99,["233"] = 100,["234"] = 101,["235"] = 102,["236"] = 95,["237"] = 104,["238"] = 104,["239"] = 104,["241"] = 95,["242"] = 95,["243"] = 95,["244"] = 87,["245"] = 107,["246"] = 107,["247"] = 107,["248"] = 108,["249"] = 108,["250"] = 108,["251"] = 109,["252"] = 109,["253"] = 109,["254"] = 109,["255"] = 109,["256"] = 109,["257"] = 109,["259"] = 109,["260"] = 110,["261"] = 110,["262"] = 110,["263"] = 111,["264"] = 112,["265"] = 112,["267"] = 113,["268"] = 113,["270"] = 114,["271"] = 114,["272"] = 114,["273"] = 114,["274"] = 115,["275"] = 116,["276"] = 117,["277"] = 117,["279"] = 118,["280"] = 111,["281"] = 122,["282"] = 123,["283"] = 122,["284"] = 123,["285"] = 123,["286"] = 123,["287"] = 123,["288"] = 123,["289"] = 122,["290"] = 123,["292"] = 123,["293"] = 125,["294"] = 126,["295"] = 125,["296"] = 126,["297"] = 127,["298"] = 127,["299"] = 127,["300"] = 128,["301"] = 129,["302"] = 129,["303"] = 129,["304"] = 129,["305"] = 129,["306"] = 129,["307"] = 129,["308"] = 129,["309"] = 129,["310"] = 128,["311"] = 131,["312"] = 126,["315"] = 131,["317"] = 131,["318"] = 131,["319"] = 132,["320"] = 133,["323"] = 134,["324"] = 135,["325"] = 136,["328"] = 137,["331"] = 138,["334"] = 139,["337"] = 140,["340"] = 141,["341"] = 141,["342"] = 141,["343"] = 141,["344"] = 141,["345"] = 141,["348"] = 142,["349"] = 142,["350"] = 142,["351"] = 143,["352"] = 143,["353"] = 143,["354"] = 143,["355"] = 143,["356"] = 143,["357"] = 143,["358"] = 144,["359"] = 144,["360"] = 144,["361"] = 144,["362"] = 144,["363"] = 145,["364"] = 145,["365"] = 145,["366"] = 145,["367"] = 145,["368"] = 145,["369"] = 145,["370"] = 145,["371"] = 145,["372"] = 146,["373"] = 132,["374"] = 126,["375"] = 125,["376"] = 126,["378"] = 126,["379"] = 150,["380"] = 151,["381"] = 150,["382"] = 151,["383"] = 152,["384"] = 152,["385"] = 152,["386"] = 153,["387"] = 153,["388"] = 153,["389"] = 154,["390"] = 154,["391"] = 154,["392"] = 151,["393"] = 150,["394"] = 151,["396"] = 151,["397"] = 157,["398"] = 158,["399"] = 157,["400"] = 158,["401"] = 158,["402"] = 158,["403"] = 158,["404"] = 158,["405"] = 157,["406"] = 158,["408"] = 158,["409"] = 160,["410"] = 161,["411"] = 160,["412"] = 161,["413"] = 163,["414"] = 164,["415"] = 164,["416"] = 164,["417"] = 164,["418"] = 164,["419"] = 164,["420"] = 164,["421"] = 164,["422"] = 163,["423"] = 166,["424"] = 166,["425"] = 166,["426"] = 167,["427"] = 167,["428"] = 167,["429"] = 168,["430"] = 168,["431"] = 168,["432"] = 169,["433"] = 161,["434"] = 171,["435"] = 172,["438"] = 173,["439"] = 174,["440"] = 169,["441"] = 176,["442"] = 161,["443"] = 178,["444"] = 178,["445"] = 178,["447"] = 178,["448"] = 179,["449"] = 179,["451"] = 176,["452"] = 181,["453"] = 182,["454"] = 183,["455"] = 183,["456"] = 183,["457"] = 183,["458"] = 183,["459"] = 184,["460"] = 184,["464"] = 187,["465"] = 188,["466"] = 189,["467"] = 189,["469"] = 181,["470"] = 191,["471"] = 192,["474"] = 193,["475"] = 194,["476"] = 194,["477"] = 194,["479"] = 191,["480"] = 196,["481"] = 197,["484"] = 198,["485"] = 199,["486"] = 200,["489"] = 201,["490"] = 202,["491"] = 196,["492"] = 204,["493"] = 161,["496"] = 205,["497"] = 205,["499"] = 205,["500"] = 204,["501"] = 207,["502"] = 207,["503"] = 207,["504"] = 207,["505"] = 208,["506"] = 208,["507"] = 208,["508"] = 161,["509"] = 160,["510"] = 161,["512"] = 161,["513"] = 211,["514"] = 212,["515"] = 211,["516"] = 212,["517"] = 212,["518"] = 212,["519"] = 212,["520"] = 212,["521"] = 211,["522"] = 212,["524"] = 212,["525"] = 214,["526"] = 215,["527"] = 214,["528"] = 215,["529"] = 216,["530"] = 216,["531"] = 216,["532"] = 217,["533"] = 218,["534"] = 218,["535"] = 218,["536"] = 218,["537"] = 218,["538"] = 218,["539"] = 218,["540"] = 218,["541"] = 218,["542"] = 217,["543"] = 220,["544"] = 215,["547"] = 221,["548"] = 221,["550"] = 221,["551"] = 220,["552"] = 223,["553"] = 224,["554"] = 225,["555"] = 225,["557"] = 226,["558"] = 226,["559"] = 226,["560"] = 226,["561"] = 226,["562"] = 226,["563"] = 226,["564"] = 226,["566"] = 226,["568"] = 226,["569"] = 223,["570"] = 228,["571"] = 229,["574"] = 230,["575"] = 231,["576"] = 232,["579"] = 233,["582"] = 234,["585"] = 235,["588"] = 236,["589"] = 237,["592"] = 238,["593"] = 238,["594"] = 238,["595"] = 238,["596"] = 238,["597"] = 238,["598"] = 238,["599"] = 238,["600"] = 238,["601"] = 228,["602"] = 215,["603"] = 214,["604"] = 215,["606"] = 215,["607"] = 242,["608"] = 243,["609"] = 242,["610"] = 243,["611"] = 246,["612"] = 246,["613"] = 246,["614"] = 247,["615"] = 247,["616"] = 247,["617"] = 248,["618"] = 248,["619"] = 248,["620"] = 249,["621"] = 249,["622"] = 249,["623"] = 250,["624"] = 251,["625"] = 252,["626"] = 253,["629"] = 254,["630"] = 255,["631"] = 256,["632"] = 256,["633"] = 256,["634"] = 250,["635"] = 258,["636"] = 258,["637"] = 258,["638"] = 258,["639"] = 258,["641"] = 258,["642"] = 259,["643"] = 260,["644"] = 260,["645"] = 260,["646"] = 260,["647"] = 260,["648"] = 260,["649"] = 260,["650"] = 260,["651"] = 260,["652"] = 260,["653"] = 260,["654"] = 260,["655"] = 261,["656"] = 261,["657"] = 261,["658"] = 261,["660"] = 261,["661"] = 259,["662"] = 263,["663"] = 264,["664"] = 265,["665"] = 266,["666"] = 266,["667"] = 266,["668"] = 266,["669"] = 263,["670"] = 268,["671"] = 268,["672"] = 268,["673"] = 269,["674"] = 269,["675"] = 269,["676"] = 270,["677"] = 271,["678"] = 271,["679"] = 271,["680"] = 271,["681"] = 271,["682"] = 271,["683"] = 271,["684"] = 270,["685"] = 273,["686"] = 273,["687"] = 273,["688"] = 273,["689"] = 274,["690"] = 274,["691"] = 274,["692"] = 274,["693"] = 275,["694"] = 275,["695"] = 275,["696"] = 275,["697"] = 276,["698"] = 276,["699"] = 276,["700"] = 276,["701"] = 277,["702"] = 277,["703"] = 277,["704"] = 278,["705"] = 279,["708"] = 280,["709"] = 281,["710"] = 282,["711"] = 283,["714"] = 284,["715"] = 284,["716"] = 284,["717"] = 285,["718"] = 285,["719"] = 285,["721"] = 286,["722"] = 286,["723"] = 286,["724"] = 286,["725"] = 286,["726"] = 286,["727"] = 286,["728"] = 278,["729"] = 243,["730"] = 242,["731"] = 243,["733"] = 243,["734"] = 290,["735"] = 291,["736"] = 290,["737"] = 291,["738"] = 292,["739"] = 292,["740"] = 292,["741"] = 293,["742"] = 294,["745"] = 295,["746"] = 296,["747"] = 297,["750"] = 298,["751"] = 299,["752"] = 299,["753"] = 299,["754"] = 299,["755"] = 299,["756"] = 299,["757"] = 299,["758"] = 299,["759"] = 299,["760"] = 300,["761"] = 293,["762"] = 291,["763"] = 290,["764"] = 291,["766"] = 291,["767"] = 304,["768"] = 305,["769"] = 304,["770"] = 305,["771"] = 306,["772"] = 306,["773"] = 306,["774"] = 307,["775"] = 307,["776"] = 307,["777"] = 307,["778"] = 307,["779"] = 307,["780"] = 307,["781"] = 307,["782"] = 307,["783"] = 305,["784"] = 304,["785"] = 305,["787"] = 305,["788"] = 310,["789"] = 311,["790"] = 310,["791"] = 311,["792"] = 313,["793"] = 313,["794"] = 313,["795"] = 314,["796"] = 314,["797"] = 314,["798"] = 315,["799"] = 315,["800"] = 315,["801"] = 316,["802"] = 316,["803"] = 316,["804"] = 316,["805"] = 316,["806"] = 316,["807"] = 316,["808"] = 311,["809"] = 316,["810"] = 317,["811"] = 317,["812"] = 317,["813"] = 317,["814"] = 317,["815"] = 317,["816"] = 317,["817"] = 311,["818"] = 317,["819"] = 318,["820"] = 311,["823"] = 318,["825"] = 318,["826"] = 318,["827"] = 319,["828"] = 319,["829"] = 319,["830"] = 311,["831"] = 310,["832"] = 311,["834"] = 311,["835"] = 322,["836"] = 323,["837"] = 322,["838"] = 323,["839"] = 324,["840"] = 324,["841"] = 324,["842"] = 325,["843"] = 325,["844"] = 325,["845"] = 326,["846"] = 327,["849"] = 328,["850"] = 329,["853"] = 330,["854"] = 331,["855"] = 332,["856"] = 333,["857"] = 334,["858"] = 335,["859"] = 336,["860"] = 337,["861"] = 338,["862"] = 338,["863"] = 338,["864"] = 338,["865"] = 338,["866"] = 339,["867"] = 340,["868"] = 340,["869"] = 340,["870"] = 340,["871"] = 340,["872"] = 340,["873"] = 340,["874"] = 340,["875"] = 340,["876"] = 340,["877"] = 340,["878"] = 341,["880"] = 342,["881"] = 342,["883"] = 343,["884"] = 344,["885"] = 344,["886"] = 344,["887"] = 344,["888"] = 344,["889"] = 344,["890"] = 344,["891"] = 345,["892"] = 345,["897"] = 326,["898"] = 323,["899"] = 322,["900"] = 323,["902"] = 323,["903"] = 350,["904"] = 351,["905"] = 350,["906"] = 351,["907"] = 352,["908"] = 352,["909"] = 352,["910"] = 353,["911"] = 353,["912"] = 353,["913"] = 354,["914"] = 351,["917"] = 354,["919"] = 354,["920"] = 354,["921"] = 355,["922"] = 356,["925"] = 357,["926"] = 358,["927"] = 359,["930"] = 360,["931"] = 360,["932"] = 360,["933"] = 360,["936"] = 361,["939"] = 362,["940"] = 363,["943"] = 364,["944"] = 364,["945"] = 364,["946"] = 365,["947"] = 366,["948"] = 367,["949"] = 368,["951"] = 355,["952"] = 351,["953"] = 350,["954"] = 351,["956"] = 351,["957"] = 373,["958"] = 374,["959"] = 373,["960"] = 374,["961"] = 376,["962"] = 376,["963"] = 376,["964"] = 377,["965"] = 377,["966"] = 377,["967"] = 378,["968"] = 378,["969"] = 378,["970"] = 379,["971"] = 379,["972"] = 379,["973"] = 380,["974"] = 380,["975"] = 380,["976"] = 380,["977"] = 380,["978"] = 380,["979"] = 380,["980"] = 381,["981"] = 381,["982"] = 381,["983"] = 381,["984"] = 381,["985"] = 381,["986"] = 381,["987"] = 382,["988"] = 382,["989"] = 382,["990"] = 382,["991"] = 382,["992"] = 382,["993"] = 382,["994"] = 383,["995"] = 383,["996"] = 383,["997"] = 383,["998"] = 384,["999"] = 385,["1000"] = 385,["1002"] = 386,["1003"] = 387,["1004"] = 387,["1006"] = 388,["1007"] = 388,["1009"] = 389,["1010"] = 389,["1011"] = 384,["1012"] = 391,["1013"] = 391,["1014"] = 391,["1015"] = 391,["1016"] = 374,["1017"] = 373,["1018"] = 374,["1020"] = 374,["1021"] = 394,["1022"] = 395,["1023"] = 394,["1024"] = 395,["1025"] = 395,["1026"] = 395,["1027"] = 395,["1028"] = 395,["1029"] = 394,["1030"] = 395,["1032"] = 395,["1033"] = 397,["1034"] = 398,["1035"] = 397,["1036"] = 398,["1037"] = 399,["1038"] = 399,["1039"] = 399,["1040"] = 400,["1041"] = 401,["1042"] = 401,["1043"] = 401,["1044"] = 401,["1045"] = 401,["1046"] = 401,["1047"] = 401,["1048"] = 401,["1049"] = 401,["1050"] = 400,["1051"] = 403,["1052"] = 398,["1055"] = 403,["1057"] = 403,["1058"] = 403,["1059"] = 404,["1060"] = 405,["1063"] = 406,["1064"] = 407,["1065"] = 408,["1068"] = 409,["1069"] = 410,["1072"] = 411,["1073"] = 411,["1074"] = 411,["1075"] = 411,["1076"] = 411,["1077"] = 411,["1078"] = 411,["1079"] = 411,["1080"] = 411,["1081"] = 404,["1082"] = 398,["1083"] = 397,["1084"] = 398,["1086"] = 398,["1087"] = 415,["1088"] = 416,["1089"] = 415,["1090"] = 416,["1091"] = 418,["1092"] = 418,["1093"] = 418,["1094"] = 419,["1095"] = 419,["1096"] = 419,["1097"] = 420,["1098"] = 420,["1099"] = 420,["1100"] = 421,["1101"] = 421,["1102"] = 421,["1103"] = 422,["1104"] = 423,["1105"] = 423,["1106"] = 423,["1107"] = 423,["1108"] = 423,["1109"] = 423,["1110"] = 423,["1111"] = 423,["1112"] = 423,["1113"] = 423,["1114"] = 423,["1115"] = 424,["1116"] = 424,["1117"] = 424,["1118"] = 424,["1120"] = 422,["1121"] = 426,["1122"] = 427,["1123"] = 427,["1124"] = 427,["1125"] = 427,["1126"] = 427,["1127"] = 427,["1128"] = 427,["1129"] = 427,["1130"] = 427,["1131"] = 427,["1132"] = 427,["1133"] = 426,["1134"] = 429,["1135"] = 429,["1136"] = 429,["1137"] = 429,["1138"] = 429,["1139"] = 429,["1140"] = 429,["1141"] = 429,["1142"] = 430,["1143"] = 431,["1144"] = 431,["1145"] = 431,["1146"] = 431,["1148"] = 431,["1150"] = 431,["1151"] = 430,["1152"] = 433,["1153"] = 433,["1154"] = 433,["1155"] = 433,["1156"] = 434,["1157"] = 434,["1158"] = 434,["1159"] = 434,["1160"] = 435,["1161"] = 435,["1162"] = 435,["1163"] = 435,["1164"] = 436,["1165"] = 437,["1168"] = 438,["1169"] = 439,["1170"] = 440,["1171"] = 441,["1174"] = 442,["1175"] = 442,["1176"] = 442,["1177"] = 442,["1178"] = 442,["1179"] = 442,["1180"] = 442,["1181"] = 442,["1182"] = 442,["1183"] = 442,["1184"] = 442,["1185"] = 442,["1186"] = 436,["1187"] = 416,["1188"] = 415,["1189"] = 416,["1191"] = 416});
local ____exports = {}
local ____dota_ts_adapter = require("lib.dota_ts_adapter")
local BaseItem = ____dota_ts_adapter.BaseItem
local BaseModifier = ____dota_ts_adapter.BaseModifier
local dotaModifierFunction = ____dota_ts_adapter.dotaModifierFunction
local registerItem = ____dota_ts_adapter.registerItem
local registerModifier = ____dota_ts_adapter.registerModifier
local ____item_helpers = require("items.item_helpers")
local EvoItemStateStore = ____item_helpers.EvoItemStateStore
local getItemPotencyMultiplier = ____item_helpers.getItemPotencyMultiplier
local isHeroOrBoss = ____item_helpers.isHeroOrBoss
local isValidUnit = ____item_helpers.isValidUnit
local isWardOrBioTurret = ____item_helpers.isWardOrBioTurret
local registerBarrier = ____item_helpers.registerBarrier
local unregisterBarrier = ____item_helpers.unregisterBarrier
local SCRIPT_PATH = "items/t4_t5/evo_t4_t5_magic"
for ____, modName in ipairs({
    "modifier_evo_ahura_mazdah_passive",
    "modifier_evo_ahura_mazdah_barrier",
    "modifier_evo_bounty_katana_passive",
    "modifier_evo_solomons_grimoire_passive",
    "modifier_evo_solomons_grimoire_plague",
    "modifier_evo_aegis_cloak_passive",
    "modifier_evo_aegis_cloak_barrier",
    "modifier_evo_archmages_staff_passive",
    "modifier_evo_archmages_staff_debuff",
    "modifier_evo_soul_shard_passive",
    "modifier_evo_soul_shard_debuff"
}) do
    LinkLuaModifier(modName, SCRIPT_PATH, 0)
end
local function readSpecial(self, ab, key, fallback)
    if not ab or ab:IsNull() then
        return fallback
    end
    local val = ab:GetSpecialValueFor(key)
    return val ~= 0 and val or fallback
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
local EvoStatItemModifier = __TS__Class()
EvoStatItemModifier.name = "EvoStatItemModifier"
__TS__ClassExtends(EvoStatItemModifier, BaseModifier)
function EvoStatItemModifier.prototype.getDefaults(self)
    return {}
end
function EvoStatItemModifier.prototype.IsPurgable(self)
    return false
end
function EvoStatItemModifier.prototype.RemoveOnDeath(self)
    return false
end
function EvoStatItemModifier.prototype.GetAttributes(self)
    return 2
end
function EvoStatItemModifier.prototype.OnCreated(self, _params)
    self.v = loadSpecs(
        nil,
        self:GetAbility(),
        self:getDefaults()
    )
end
function EvoStatItemModifier.prototype.OnRefresh(self, _params)
    self.v = loadSpecs(
        nil,
        self:GetAbility(),
        self:getDefaults()
    )
end
function EvoStatItemModifier.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_HEALTH_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MANA_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MAGICAL_RESISTANCE_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MANA_REGEN_CONSTANT"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_SPELL_AMPLIFY_PERCENTAGE"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE")
    }
end
function EvoStatItemModifier.prototype.GetModifierBonusStats_Strength(self)
    local ____opt_0 = self.v
    return ____opt_0 and ____opt_0.bonus_all_stats or 0
end
function EvoStatItemModifier.prototype.GetModifierBonusStats_Agility(self)
    local ____opt_2 = self.v
    local ____temp_6 = ____opt_2 and ____opt_2.bonus_all_stats or 0
    local ____opt_4 = self.v
    return ____temp_6 + (____opt_4 and ____opt_4.bonus_agility or 0)
end
function EvoStatItemModifier.prototype.GetModifierBonusStats_Intellect(self)
    local ____opt_7 = self.v
    local ____temp_11 = ____opt_7 and ____opt_7.bonus_all_stats or 0
    local ____opt_9 = self.v
    return ____temp_11 + (____opt_9 and ____opt_9.bonus_intellect or 0)
end
function EvoStatItemModifier.prototype.GetModifierHealthBonus(self)
    local ____opt_12 = self.v
    return ____opt_12 and ____opt_12.bonus_health or 0
end
function EvoStatItemModifier.prototype.GetModifierManaBonus(self)
    local ____opt_14 = self.v
    return ____opt_14 and ____opt_14.bonus_mana or 0
end
function EvoStatItemModifier.prototype.GetModifierPhysicalArmorBonus(self)
    local ____opt_16 = self.v
    return ____opt_16 and ____opt_16.bonus_armor or 0
end
function EvoStatItemModifier.prototype.GetModifierMagicalResistanceBonus(self)
    local ____opt_18 = self.v
    return ____opt_18 and ____opt_18.bonus_magic_resist or 0
end
function EvoStatItemModifier.prototype.GetModifierConstantHealthRegen(self)
    local ____opt_20 = self.v
    return ____opt_20 and ____opt_20.bonus_hp_regen or 0
end
function EvoStatItemModifier.prototype.GetModifierConstantManaRegen(self)
    local ____opt_22 = self.v
    return ____opt_22 and ____opt_22.bonus_mana_regen or 0
end
function EvoStatItemModifier.prototype.GetModifierSpellAmplify_Percentage(self)
    local ____opt_24 = self.v
    return ____opt_24 and ____opt_24.spell_amp or 0
end
function EvoStatItemModifier.prototype.GetModifierAttackSpeedBonus_Constant(self)
    local ____opt_26 = self.v
    return ____opt_26 and ____opt_26.bonus_attack_speed or 0
end
function EvoStatItemModifier.prototype.GetModifierPreAttack_BonusDamage(self)
    local ____opt_28 = self.v
    return ____opt_28 and ____opt_28.bonus_damage or 0
end
function EvoStatItemModifier.prototype.GetModifierMoveSpeedBonus_Percentage(self)
    local ____opt_30 = self.v
    return ____opt_30 and ____opt_30.bonus_movement_speed_pct or 0
end
local EvoUniversalBarrierBase = __TS__Class()
EvoUniversalBarrierBase.name = "EvoUniversalBarrierBase"
__TS__ClassExtends(EvoUniversalBarrierBase, BaseModifier)
function EvoUniversalBarrierBase.prototype.getBarrierKey(self)
    return "evo_universal"
end
function EvoUniversalBarrierBase.prototype.getDefaultBarrierAmount(self)
    return 250
end
function EvoUniversalBarrierBase.prototype.IsHidden(self)
    return false
end
function EvoUniversalBarrierBase.prototype.IsDebuff(self)
    return false
end
function EvoUniversalBarrierBase.prototype.IsPurgable(self)
    return true
end
function EvoUniversalBarrierBase.prototype.OnCreated(self, params)
    self.maxBarrier = self:getDefaultBarrierAmount()
    self.remaining = self.maxBarrier
    self:SetHasCustomTransmitterData(true)
    if IsServer() then
        self:applyShieldAmount(params.amount)
    end
end
function EvoUniversalBarrierBase.prototype.OnRefresh(self, params)
    if IsServer() then
        self:applyShieldAmount(params.amount)
    end
end
function EvoUniversalBarrierBase.prototype.applyShieldAmount(self, rawAmount)
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) then
        return
    end
    local amount = math.max(
        1,
        math.ceil(rawAmount or self:getDefaultBarrierAmount())
    )
    self.maxBarrier = amount
    self.remaining = amount
    self:SetStackCount(amount)
    self:SendBuffRefreshToClients()
    registerBarrier(
        nil,
        parent,
        self:getBarrierKey(),
        {
            kind = "universal",
            getRemaining = function() return self.remaining end,
            consume = function(____, dmg)
                local drained = math.min(
                    self.remaining,
                    math.max(0, dmg)
                )
                self.remaining = math.max(0, self.remaining - drained)
                self:SetStackCount(math.ceil(self.remaining))
                return drained
            end,
            destroy = function()
                if not self:IsNull() then
                    self:Destroy()
                end
            end
        }
    )
end
function EvoUniversalBarrierBase.prototype.AddCustomTransmitterData(self)
    return {maxBarrier = self.maxBarrier or self:getDefaultBarrierAmount()}
end
function EvoUniversalBarrierBase.prototype.HandleCustomTransmitterData(self, data)
    self.maxBarrier = data.maxBarrier or self:getDefaultBarrierAmount()
end
function EvoUniversalBarrierBase.prototype.OnDestroy(self)
    if IsServer() then
        unregisterBarrier(
            nil,
            self:GetParent(),
            self:getBarrierKey()
        )
    end
end
function EvoUniversalBarrierBase.prototype.DeclareFunctions(self)
    return {dotaModifierFunction(nil, "MODIFIER_PROPERTY_INCOMING_DAMAGE_CONSTANT")}
end
function EvoUniversalBarrierBase.prototype.GetModifierIncomingDamageConstant(self, event)
    if IsClient() then
        return event.report_max and (self.maxBarrier or self:GetStackCount()) or self:GetStackCount()
    end
    if not IsServer() or self.remaining <= 0 or event.damage <= 0 or bit.band(event.damage_flags, 32) ~= 0 then
        return 0
    end
    local blocked = math.min(
        self.remaining,
        math.ceil(event.damage)
    )
    self.remaining = math.max(0, self.remaining - blocked)
    self:SetStackCount(math.ceil(self.remaining))
    if self.remaining <= 0 then
        self:Destroy()
    end
    return -blocked
end
____exports.item_evo_ahura_mazdah = __TS__Class()
local item_evo_ahura_mazdah = ____exports.item_evo_ahura_mazdah
item_evo_ahura_mazdah.name = "item_evo_ahura_mazdah"
__TS__ClassExtends(item_evo_ahura_mazdah, BaseItem)
function item_evo_ahura_mazdah.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_ahura_mazdah_passive"
end
item_evo_ahura_mazdah = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_ahura_mazdah")},
    item_evo_ahura_mazdah
)
____exports.item_evo_ahura_mazdah = item_evo_ahura_mazdah
____exports.modifier_evo_ahura_mazdah_passive = __TS__Class()
local modifier_evo_ahura_mazdah_passive = ____exports.modifier_evo_ahura_mazdah_passive
modifier_evo_ahura_mazdah_passive.name = "modifier_evo_ahura_mazdah_passive"
__TS__ClassExtends(modifier_evo_ahura_mazdah_passive, EvoStatItemModifier)
function modifier_evo_ahura_mazdah_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_ahura_mazdah_passive.prototype.getDefaults(self)
    return {
        bonus_all_stats = 16,
        bonus_health = 300,
        hp_threshold_pct = 30,
        barrier_flat = 250,
        barrier_max_hp_pct = 15,
        barrier_duration = 4.5,
        aegis_cooldown = 55
    }
end
function modifier_evo_ahura_mazdah_passive.prototype.DeclareFunctions(self)
    local ____array_32 = __TS__SparseArrayNew(unpack(EvoStatItemModifier.prototype.DeclareFunctions(self)))
    __TS__SparseArrayPush(
        ____array_32,
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_TAKEDAMAGE")
    )
    return {__TS__SparseArraySpread(____array_32)}
end
function modifier_evo_ahura_mazdah_passive.prototype.OnTakeDamage(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or not ab or ab:IsNull() or parent:IsIllusion() or not parent:IsRealHero() then
        return
    end
    if event.unit ~= parent or event.damage <= 0 or not parent:IsAlive() then
        return
    end
    if not isValidUnit(nil, event.attacker) or event.attacker:GetTeamNumber() == parent:GetTeamNumber() then
        return
    end
    if not isHeroOrBoss(nil, event.attacker) and not event.attacker:IsRealHero() then
        return
    end
    if not isPrimaryItemCopy(nil, parent, ab) or not ab:IsCooldownReady() then
        return
    end
    local ____temp_35 = parent:GetHealth() / math.max(
        1,
        parent:GetMaxHealth()
    ) * 100
    local ____opt_33 = self.v
    if ____temp_35 >= (____opt_33 and ____opt_33.hp_threshold_pct or 30) then
        return
    end
    local ____ab_StartCooldown_38 = ab.StartCooldown
    local ____opt_36 = self.v
    ____ab_StartCooldown_38(ab, ____opt_36 and ____opt_36.aegis_cooldown or 55)
    parent:Purge(
        false,
        true,
        false,
        false,
        false
    )
    local ____opt_39 = self.v
    local ____temp_44 = ____opt_39 and ____opt_39.barrier_flat or 250
    local ____temp_43 = parent:GetMaxHealth()
    local ____opt_41 = self.v
    local shield = ____temp_44 + ____temp_43 * ((____opt_41 and ____opt_41.barrier_max_hp_pct or 15) / 100)
    local ____parent_AddNewModifier_47 = parent.AddNewModifier
    local ____opt_45 = self.v
    ____parent_AddNewModifier_47(
        parent,
        parent,
        ab,
        "modifier_evo_ahura_mazdah_barrier",
        {duration = ____opt_45 and ____opt_45.barrier_duration or 4.5, amount = shield}
    )
    parent:EmitSound("Item.LotusOrb.Activate")
end
modifier_evo_ahura_mazdah_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_ahura_mazdah_passive")},
    modifier_evo_ahura_mazdah_passive
)
____exports.modifier_evo_ahura_mazdah_passive = modifier_evo_ahura_mazdah_passive
____exports.modifier_evo_ahura_mazdah_barrier = __TS__Class()
local modifier_evo_ahura_mazdah_barrier = ____exports.modifier_evo_ahura_mazdah_barrier
modifier_evo_ahura_mazdah_barrier.name = "modifier_evo_ahura_mazdah_barrier"
__TS__ClassExtends(modifier_evo_ahura_mazdah_barrier, EvoUniversalBarrierBase)
function modifier_evo_ahura_mazdah_barrier.prototype.getBarrierKey(self)
    return "evo_ahura_mazdah"
end
function modifier_evo_ahura_mazdah_barrier.prototype.getDefaultBarrierAmount(self)
    return 250
end
function modifier_evo_ahura_mazdah_barrier.prototype.GetTexture(self)
    return "item_ahura_mazdah"
end
modifier_evo_ahura_mazdah_barrier = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_ahura_mazdah_barrier")},
    modifier_evo_ahura_mazdah_barrier
)
____exports.modifier_evo_ahura_mazdah_barrier = modifier_evo_ahura_mazdah_barrier
____exports.item_evo_bounty_katana = __TS__Class()
local item_evo_bounty_katana = ____exports.item_evo_bounty_katana
item_evo_bounty_katana.name = "item_evo_bounty_katana"
__TS__ClassExtends(item_evo_bounty_katana, BaseItem)
function item_evo_bounty_katana.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_bounty_katana_passive"
end
item_evo_bounty_katana = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_bounty_katana")},
    item_evo_bounty_katana
)
____exports.item_evo_bounty_katana = item_evo_bounty_katana
____exports.modifier_evo_bounty_katana_passive = __TS__Class()
local modifier_evo_bounty_katana_passive = ____exports.modifier_evo_bounty_katana_passive
modifier_evo_bounty_katana_passive.name = "modifier_evo_bounty_katana_passive"
__TS__ClassExtends(modifier_evo_bounty_katana_passive, EvoStatItemModifier)
function modifier_evo_bounty_katana_passive.prototype.getDefaults(self)
    return {
        bonus_agility = 16,
        bonus_damage = 32,
        bonus_health = 250,
        bonus_mana_regen = 2,
        bonus_attack_speed = 15,
        bonus_movement_speed_pct = 8
    }
end
function modifier_evo_bounty_katana_passive.prototype.IsHidden(self)
    return self:GetStackCount() <= 0
end
function modifier_evo_bounty_katana_passive.prototype.IsDebuff(self)
    return false
end
function modifier_evo_bounty_katana_passive.prototype.GetTexture(self)
    return "item_katana"
end
function modifier_evo_bounty_katana_passive.prototype.OnCreated(self, params)
    EvoStatItemModifier.prototype.OnCreated(self, params)
    self.fastSync = false
    if not IsServer() then
        return
    end
    self:syncBonusDamage()
    self:StartIntervalThink(0.5)
end
function modifier_evo_bounty_katana_passive.prototype.OnRefresh(self, params)
    EvoStatItemModifier.prototype.OnRefresh(self, params)
    local ____self_fastSync_48 = self.fastSync
    if ____self_fastSync_48 == nil then
        ____self_fastSync_48 = false
    end
    self.fastSync = ____self_fastSync_48
    if IsServer() then
        self:syncBonusDamage()
    end
end
function modifier_evo_bounty_katana_passive.prototype.syncBonusDamage(self)
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) or parent:IsIllusion() or not isPrimaryItemCopy(
        nil,
        parent,
        self:GetAbility()
    ) then
        if self:GetStackCount() ~= 0 then
            self:SetStackCount(0)
        end
        return
    end
    local pid = parent:GetPlayerOwnerID()
    local bonus = PlayerResource:IsValidPlayerID(pid) and EvoItemStateStore:getBountyKatanaBonusDamage(pid) or 0
    if self:GetStackCount() ~= bonus then
        self:SetStackCount(bonus)
    end
end
function modifier_evo_bounty_katana_passive.prototype.OnIntervalThink(self)
    if not IsServer() then
        return
    end
    self:syncBonusDamage()
    if self.fastSync then
        self.fastSync = false
        self:StartIntervalThink(0.5)
    end
end
function modifier_evo_bounty_katana_passive.prototype.OnDeath(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local victim = event.unit
    if not isValidUnit(nil, parent) or not isValidUnit(nil, victim) or not victim:IsRealHero() or victim:GetTeamNumber() == parent:GetTeamNumber() then
        return
    end
    self.fastSync = true
    self:StartIntervalThink(0.05)
end
function modifier_evo_bounty_katana_passive.prototype.DeclareFunctions(self)
    local ____array_49 = __TS__SparseArrayNew(unpack(EvoStatItemModifier.prototype.DeclareFunctions(self)))
    __TS__SparseArrayPush(
        ____array_49,
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_TOOLTIP"),
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_DEATH")
    )
    return {__TS__SparseArraySpread(____array_49)}
end
function modifier_evo_bounty_katana_passive.prototype.GetModifierPreAttack_BonusDamage(self)
    local ____opt_50 = self.v
    return (____opt_50 and ____opt_50.bonus_damage or 32) + self:GetStackCount()
end
function modifier_evo_bounty_katana_passive.prototype.OnTooltip(self)
    return self:GetStackCount()
end
modifier_evo_bounty_katana_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_bounty_katana_passive")},
    modifier_evo_bounty_katana_passive
)
____exports.modifier_evo_bounty_katana_passive = modifier_evo_bounty_katana_passive
____exports.item_evo_solomons_grimoire = __TS__Class()
local item_evo_solomons_grimoire = ____exports.item_evo_solomons_grimoire
item_evo_solomons_grimoire.name = "item_evo_solomons_grimoire"
__TS__ClassExtends(item_evo_solomons_grimoire, BaseItem)
function item_evo_solomons_grimoire.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_solomons_grimoire_passive"
end
item_evo_solomons_grimoire = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_solomons_grimoire")},
    item_evo_solomons_grimoire
)
____exports.item_evo_solomons_grimoire = item_evo_solomons_grimoire
____exports.modifier_evo_solomons_grimoire_passive = __TS__Class()
local modifier_evo_solomons_grimoire_passive = ____exports.modifier_evo_solomons_grimoire_passive
modifier_evo_solomons_grimoire_passive.name = "modifier_evo_solomons_grimoire_passive"
__TS__ClassExtends(modifier_evo_solomons_grimoire_passive, EvoStatItemModifier)
function modifier_evo_solomons_grimoire_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_solomons_grimoire_passive.prototype.getDefaults(self)
    return {
        bonus_health = 325,
        bonus_intellect = 22,
        bonus_mana = 200,
        bonus_mana_regen = 1.5,
        spell_amp = 6,
        aoe_bonus = 60,
        duration = 4
    }
end
function modifier_evo_solomons_grimoire_passive.prototype.DeclareFunctions(self)
    local ____array_52 = __TS__SparseArrayNew(unpack(EvoStatItemModifier.prototype.DeclareFunctions(self)))
    __TS__SparseArrayPush(
        ____array_52,
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_AOE_BONUS_CONSTANT"),
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_TAKEDAMAGE")
    )
    return {__TS__SparseArraySpread(____array_52)}
end
function modifier_evo_solomons_grimoire_passive.prototype.GetModifierAoEBonusConstant(self)
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) or parent:HasItemInInventory("item_chasm_stone") then
        return 0
    end
    local ____isPrimaryItemCopy_result_55
    if isPrimaryItemCopy(
        nil,
        parent,
        self:GetAbility()
    ) then
        local ____opt_53 = self.v
        ____isPrimaryItemCopy_result_55 = ____opt_53 and ____opt_53.aoe_bonus or 60
    else
        ____isPrimaryItemCopy_result_55 = 0
    end
    return ____isPrimaryItemCopy_result_55
end
function modifier_evo_solomons_grimoire_passive.prototype.OnTakeDamage(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or not ab or ab:IsNull() or parent:IsIllusion() or not isPrimaryItemCopy(nil, parent, ab) then
        return
    end
    if event.attacker ~= parent or bit.band(event.damage_flags, 16) ~= 0 then
        return
    end
    if event.inflictor == nil or event.inflictor:IsNull() then
        return
    end
    if event.inflictor:GetAbilityName() == "item_evo_solomons_grimoire" or isWardOrBioTurret(nil, event.attacker) then
        return
    end
    local victim = event.unit
    if not isValidUnit(nil, victim) or not victim:IsAlive() or victim:IsBuilding() or victim:GetTeamNumber() == parent:GetTeamNumber() or event.damage <= 0 then
        return
    end
    local ____victim_AddNewModifier_58 = victim.AddNewModifier
    local ____opt_56 = self.v
    ____victim_AddNewModifier_58(
        victim,
        parent,
        ab,
        "modifier_evo_solomons_grimoire_plague",
        {duration = ____opt_56 and ____opt_56.duration or 4}
    )
end
modifier_evo_solomons_grimoire_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_solomons_grimoire_passive")},
    modifier_evo_solomons_grimoire_passive
)
____exports.modifier_evo_solomons_grimoire_passive = modifier_evo_solomons_grimoire_passive
____exports.modifier_evo_solomons_grimoire_plague = __TS__Class()
local modifier_evo_solomons_grimoire_plague = ____exports.modifier_evo_solomons_grimoire_plague
modifier_evo_solomons_grimoire_plague.name = "modifier_evo_solomons_grimoire_plague"
__TS__ClassExtends(modifier_evo_solomons_grimoire_plague, BaseModifier)
function modifier_evo_solomons_grimoire_plague.prototype.IsHidden(self)
    return false
end
function modifier_evo_solomons_grimoire_plague.prototype.IsDebuff(self)
    return true
end
function modifier_evo_solomons_grimoire_plague.prototype.IsPurgable(self)
    return true
end
function modifier_evo_solomons_grimoire_plague.prototype.GetTexture(self)
    return "item_solomon_book"
end
function modifier_evo_solomons_grimoire_plague.prototype.OnCreated(self)
    self:initValues()
    self:SetHasCustomTransmitterData(true)
    if not IsServer() then
        return
    end
    self:computeDps()
    self:SendBuffRefreshToClients()
    local ____self_StartIntervalThink_61 = self.StartIntervalThink
    local ____opt_59 = self.v
    ____self_StartIntervalThink_61(self, ____opt_59 and ____opt_59.tick_interval or 0.5)
end
function modifier_evo_solomons_grimoire_plague.prototype.OnRefresh(self)
    self:initValues()
    if IsServer() then
        self:computeDps()
        self:SendBuffRefreshToClients()
    end
end
function modifier_evo_solomons_grimoire_plague.prototype.initValues(self)
    self.v = loadSpecs(
        nil,
        self:GetAbility(),
        {
            slow_pct = 20,
            heal_reduction_pct = 40,
            base_dps = 35,
            int_dps_pct = 15,
            tick_interval = 0.5,
            creep_damage_pct = 50
        }
    )
    local ____self_dps_64 = self.dps
    if ____self_dps_64 == nil then
        local ____opt_62 = self.v
        ____self_dps_64 = ____opt_62 and ____opt_62.base_dps or 35
    end
    self.dps = ____self_dps_64
end
function modifier_evo_solomons_grimoire_plague.prototype.computeDps(self)
    local caster = self:GetCaster()
    local casterInt = caster and not caster:IsNull() and caster:IsHero() and caster:GetIntellect(false) or 0
    local ____opt_65 = self.v
    local ____temp_69 = ____opt_65 and ____opt_65.base_dps or 35
    local ____opt_67 = self.v
    self.dps = ____temp_69 + casterInt * ((____opt_67 and ____opt_67.int_dps_pct or 15) / 100)
end
function modifier_evo_solomons_grimoire_plague.prototype.AddCustomTransmitterData(self)
    return {dps = self.dps or 35}
end
function modifier_evo_solomons_grimoire_plague.prototype.HandleCustomTransmitterData(self, data)
    self.dps = data.dps or 35
end
function modifier_evo_solomons_grimoire_plague.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_HEAL_AMPLIFY_PERCENTAGE_TARGET"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_HP_REGEN_AMPLIFY_PERCENTAGE"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_LIFESTEAL_AMPLIFY_PERCENTAGE"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_TOOLTIP")
    }
end
function modifier_evo_solomons_grimoire_plague.prototype.GetModifierMoveSpeedBonus_Percentage(self)
    local ____opt_70 = self.v
    return -(____opt_70 and ____opt_70.slow_pct or 20)
end
function modifier_evo_solomons_grimoire_plague.prototype.GetModifierHealAmplify_PercentageTarget(self)
    local ____opt_72 = self.v
    return -(____opt_72 and ____opt_72.heal_reduction_pct or 40)
end
function modifier_evo_solomons_grimoire_plague.prototype.GetModifierHPRegenAmplify_Percentage(self)
    local ____opt_74 = self.v
    return -(____opt_74 and ____opt_74.heal_reduction_pct or 40)
end
function modifier_evo_solomons_grimoire_plague.prototype.GetModifierLifestealRegenAmplify_Percentage(self)
    local ____opt_76 = self.v
    return -(____opt_76 and ____opt_76.heal_reduction_pct or 40)
end
function modifier_evo_solomons_grimoire_plague.prototype.OnTooltip(self)
    return math.floor((self.dps or 35) + 0.5)
end
function modifier_evo_solomons_grimoire_plague.prototype.OnIntervalThink(self)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local caster = self:GetCaster()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or not parent:IsAlive() or not isValidUnit(nil, caster) then
        return
    end
    local ____temp_80 = self.dps or 35
    local ____opt_78 = self.v
    local dmg = ____temp_80 * (____opt_78 and ____opt_78.tick_interval or 0.5)
    if not isHeroOrBoss(nil, parent) then
        local ____opt_81 = self.v
        dmg = dmg * ((____opt_81 and ____opt_81.creep_damage_pct or 50) / 100)
    end
    ApplyDamage({
        victim = parent,
        attacker = caster,
        ability = ab and not ab:IsNull() and ab or nil,
        damage = dmg,
        damage_type = 2
    })
end
modifier_evo_solomons_grimoire_plague = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_solomons_grimoire_plague")},
    modifier_evo_solomons_grimoire_plague
)
____exports.modifier_evo_solomons_grimoire_plague = modifier_evo_solomons_grimoire_plague
____exports.item_evo_aegis_cloak = __TS__Class()
local item_evo_aegis_cloak = ____exports.item_evo_aegis_cloak
item_evo_aegis_cloak.name = "item_evo_aegis_cloak"
__TS__ClassExtends(item_evo_aegis_cloak, BaseItem)
function item_evo_aegis_cloak.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_aegis_cloak_passive"
end
function item_evo_aegis_cloak.prototype.OnSpellStart(self)
    if not IsServer() then
        return
    end
    local caster = self:GetCaster()
    local target = self:GetCursorTarget()
    if not isValidUnit(nil, caster) or not isValidUnit(nil, target) then
        return
    end
    local shield = (self:GetSpecialValueFor("barrier_flat") + caster:GetMaxHealth() * (self:GetSpecialValueFor("barrier_max_hp_pct") / 100)) * getItemPotencyMultiplier(nil, caster)
    target:AddNewModifier(
        caster,
        self,
        "modifier_evo_aegis_cloak_barrier",
        {
            duration = self:GetSpecialValueFor("barrier_duration"),
            amount = shield
        }
    )
    target:EmitSound("Item.Pavise.Target")
end
item_evo_aegis_cloak = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_aegis_cloak")},
    item_evo_aegis_cloak
)
____exports.item_evo_aegis_cloak = item_evo_aegis_cloak
____exports.modifier_evo_aegis_cloak_passive = __TS__Class()
local modifier_evo_aegis_cloak_passive = ____exports.modifier_evo_aegis_cloak_passive
modifier_evo_aegis_cloak_passive.name = "modifier_evo_aegis_cloak_passive"
__TS__ClassExtends(modifier_evo_aegis_cloak_passive, EvoStatItemModifier)
function modifier_evo_aegis_cloak_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_aegis_cloak_passive.prototype.getDefaults(self)
    return {
        bonus_health = 500,
        bonus_mana = 200,
        bonus_armor = 9,
        bonus_magic_resist = 22,
        bonus_hp_regen = 7
    }
end
modifier_evo_aegis_cloak_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_aegis_cloak_passive")},
    modifier_evo_aegis_cloak_passive
)
____exports.modifier_evo_aegis_cloak_passive = modifier_evo_aegis_cloak_passive
____exports.modifier_evo_aegis_cloak_barrier = __TS__Class()
local modifier_evo_aegis_cloak_barrier = ____exports.modifier_evo_aegis_cloak_barrier
modifier_evo_aegis_cloak_barrier.name = "modifier_evo_aegis_cloak_barrier"
__TS__ClassExtends(modifier_evo_aegis_cloak_barrier, EvoUniversalBarrierBase)
function modifier_evo_aegis_cloak_barrier.prototype.getBarrierKey(self)
    return "evo_aegis_cloak"
end
function modifier_evo_aegis_cloak_barrier.prototype.getDefaultBarrierAmount(self)
    return 400
end
function modifier_evo_aegis_cloak_barrier.prototype.GetTexture(self)
    return "item_pavise_cape"
end
function modifier_evo_aegis_cloak_barrier.prototype.OnCreated(self, params)
    self.statusRes = readSpecial(
        nil,
        self:GetAbility(),
        "status_resistance",
        15
    )
    EvoUniversalBarrierBase.prototype.OnCreated(self, params)
end
function modifier_evo_aegis_cloak_barrier.prototype.OnRefresh(self, params)
    self.statusRes = readSpecial(
        nil,
        self:GetAbility(),
        "status_resistance",
        15
    )
    EvoUniversalBarrierBase.prototype.OnRefresh(self, params)
end
function modifier_evo_aegis_cloak_barrier.prototype.DeclareFunctions(self)
    local ____array_83 = __TS__SparseArrayNew(unpack(EvoUniversalBarrierBase.prototype.DeclareFunctions(self)))
    __TS__SparseArrayPush(
        ____array_83,
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATUS_RESISTANCE_STACKING")
    )
    return {__TS__SparseArraySpread(____array_83)}
end
function modifier_evo_aegis_cloak_barrier.prototype.GetModifierStatusResistanceStacking(self)
    return self.statusRes or 15
end
modifier_evo_aegis_cloak_barrier = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_aegis_cloak_barrier")},
    modifier_evo_aegis_cloak_barrier
)
____exports.modifier_evo_aegis_cloak_barrier = modifier_evo_aegis_cloak_barrier
____exports.item_evo_archmages_staff = __TS__Class()
local item_evo_archmages_staff = ____exports.item_evo_archmages_staff
item_evo_archmages_staff.name = "item_evo_archmages_staff"
__TS__ClassExtends(item_evo_archmages_staff, BaseItem)
function item_evo_archmages_staff.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_archmages_staff_passive"
end
function item_evo_archmages_staff.prototype.GetAOERadius(self)
    return self:GetSpecialValueFor("nova_radius")
end
function item_evo_archmages_staff.prototype.OnSpellStart(self)
    if not IsServer() then
        return
    end
    local caster = self:GetCaster()
    if not isValidUnit(nil, caster) then
        return
    end
    local radius = self:GetSpecialValueFor("nova_radius")
    local casterInt = caster:IsHero() and caster:GetIntellect(false) or 0
    local dmg = (self:GetSpecialValueFor("nova_base_damage") + casterInt * (self:GetSpecialValueFor("nova_int_pct") / 100)) * getItemPotencyMultiplier(nil, caster)
    local dur = self:GetSpecialValueFor("nova_duration")
    local origin = caster:GetAbsOrigin()
    caster:EmitSound("DOTA_Item.VeilofDiscord.Activate")
    local pfx = ParticleManager:CreateParticle("particles/items2_fx/veil_of_discord.vpcf", 8, nil)
    ParticleManager:SetParticleControl(pfx, 0, origin)
    ParticleManager:SetParticleControl(
        pfx,
        1,
        Vector(radius, radius, radius)
    )
    ParticleManager:ReleaseParticleIndex(pfx)
    local enemies = FindUnitsInRadius(
        caster:GetTeamNumber(),
        origin,
        nil,
        radius,
        2,
        bit.bor(1, 18),
        0,
        0,
        false
    )
    for ____, enemy in ipairs(enemies) do
        do
            if not isValidUnit(nil, enemy) or not enemy:IsAlive() then
                goto __continue147
            end
            enemy:RemoveModifierByName("modifier_evo_cute_broonch_debuff")
            ApplyDamage({
                victim = enemy,
                attacker = caster,
                ability = self,
                damage = dmg,
                damage_type = 2
            })
            if enemy:IsAlive() then
                enemy:AddNewModifier(caster, self, "modifier_evo_archmages_staff_debuff", {duration = dur})
            end
        end
        ::__continue147::
    end
end
item_evo_archmages_staff = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_archmages_staff")},
    item_evo_archmages_staff
)
____exports.item_evo_archmages_staff = item_evo_archmages_staff
____exports.modifier_evo_archmages_staff_passive = __TS__Class()
local modifier_evo_archmages_staff_passive = ____exports.modifier_evo_archmages_staff_passive
modifier_evo_archmages_staff_passive.name = "modifier_evo_archmages_staff_passive"
__TS__ClassExtends(modifier_evo_archmages_staff_passive, EvoStatItemModifier)
function modifier_evo_archmages_staff_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_archmages_staff_passive.prototype.getDefaults(self)
    return {bonus_intellect = 48, bonus_health = 250, spell_lifesteal = 22, spell_amp = 12}
end
function modifier_evo_archmages_staff_passive.prototype.DeclareFunctions(self)
    local ____array_84 = __TS__SparseArrayNew(unpack(EvoStatItemModifier.prototype.DeclareFunctions(self)))
    __TS__SparseArrayPush(
        ____array_84,
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_TAKEDAMAGE")
    )
    return {__TS__SparseArraySpread(____array_84)}
end
function modifier_evo_archmages_staff_passive.prototype.OnTakeDamage(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or not ab or ab:IsNull() or parent:IsIllusion() or not isPrimaryItemCopy(nil, parent, ab) then
        return
    end
    if event.attacker ~= parent or event.damage <= 0 or bit.band(
        event.damage_flags,
        bit.bor(16, 4096)
    ) ~= 0 then
        return
    end
    if event.damage_category ~= 0 or not event.inflictor or event.inflictor:IsNull() then
        return
    end
    local victim = event.unit
    if not isValidUnit(nil, victim) or not victim:IsAlive() or victim:IsBuilding() or victim:IsOther() or victim:GetTeamNumber() == parent:GetTeamNumber() then
        return
    end
    local ____event_damage_87 = event.damage
    local ____opt_85 = self.v
    local heal = ____event_damage_87 * ((____opt_85 and ____opt_85.spell_lifesteal or 22) / 100)
    if heal > 0 then
        parent:Heal(heal, ab)
        local pfx = ParticleManager:CreateParticle("particles/generic_gameplay/generic_lifesteal.vpcf", 1, parent)
        ParticleManager:ReleaseParticleIndex(pfx)
    end
end
modifier_evo_archmages_staff_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_archmages_staff_passive")},
    modifier_evo_archmages_staff_passive
)
____exports.modifier_evo_archmages_staff_passive = modifier_evo_archmages_staff_passive
____exports.modifier_evo_archmages_staff_debuff = __TS__Class()
local modifier_evo_archmages_staff_debuff = ____exports.modifier_evo_archmages_staff_debuff
modifier_evo_archmages_staff_debuff.name = "modifier_evo_archmages_staff_debuff"
__TS__ClassExtends(modifier_evo_archmages_staff_debuff, BaseModifier)
function modifier_evo_archmages_staff_debuff.prototype.IsHidden(self)
    return false
end
function modifier_evo_archmages_staff_debuff.prototype.IsDebuff(self)
    return true
end
function modifier_evo_archmages_staff_debuff.prototype.IsPurgable(self)
    return true
end
function modifier_evo_archmages_staff_debuff.prototype.GetTexture(self)
    return "item_magical_staff"
end
function modifier_evo_archmages_staff_debuff.prototype.OnCreated(self)
    self.v = loadSpecs(
        nil,
        self:GetAbility(),
        {magic_resist_reduction = 15, spell_amp_taken = 14}
    )
end
function modifier_evo_archmages_staff_debuff.prototype.OnRefresh(self)
    self.v = loadSpecs(
        nil,
        self:GetAbility(),
        {magic_resist_reduction = 15, spell_amp_taken = 14}
    )
end
function modifier_evo_archmages_staff_debuff.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MAGICAL_RESISTANCE_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_INCOMING_DAMAGE_PERCENTAGE"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_TOOLTIP")
    }
end
function modifier_evo_archmages_staff_debuff.prototype.GetModifierMagicalResistanceBonus(self)
    local ____opt_88 = self.v
    return -(____opt_88 and ____opt_88.magic_resist_reduction or 15)
end
function modifier_evo_archmages_staff_debuff.prototype.GetModifierIncomingDamage_Percentage(self, event)
    if not IsServer() or event.damage_category ~= 0 then
        return 0
    end
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) then
        return 0
    end
    if parent:HasModifier("modifier_item_veil_of_discord_debuff") or parent:HasModifier("modifier_item_bloodstone_drained") or parent:HasModifier("modifier_evo_cute_broonch_debuff") then
        return 0
    end
    local ____opt_90 = self.v
    return ____opt_90 and ____opt_90.spell_amp_taken or 14
end
function modifier_evo_archmages_staff_debuff.prototype.OnTooltip(self)
    local ____opt_92 = self.v
    return ____opt_92 and ____opt_92.spell_amp_taken or 14
end
modifier_evo_archmages_staff_debuff = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_archmages_staff_debuff")},
    modifier_evo_archmages_staff_debuff
)
____exports.modifier_evo_archmages_staff_debuff = modifier_evo_archmages_staff_debuff
____exports.item_evo_soul_shard = __TS__Class()
local item_evo_soul_shard = ____exports.item_evo_soul_shard
item_evo_soul_shard.name = "item_evo_soul_shard"
__TS__ClassExtends(item_evo_soul_shard, BaseItem)
function item_evo_soul_shard.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_soul_shard_passive"
end
item_evo_soul_shard = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_soul_shard")},
    item_evo_soul_shard
)
____exports.item_evo_soul_shard = item_evo_soul_shard
____exports.modifier_evo_soul_shard_passive = __TS__Class()
local modifier_evo_soul_shard_passive = ____exports.modifier_evo_soul_shard_passive
modifier_evo_soul_shard_passive.name = "modifier_evo_soul_shard_passive"
__TS__ClassExtends(modifier_evo_soul_shard_passive, EvoStatItemModifier)
function modifier_evo_soul_shard_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_soul_shard_passive.prototype.getDefaults(self)
    return {
        bonus_attack_speed = 55,
        bonus_damage = 32,
        bonus_intellect = 14,
        bonus_magic_resist = 20,
        bonus_hp_regen = 6,
        bonus_mana_regen = 4.5,
        debuff_duration = 4
    }
end
function modifier_evo_soul_shard_passive.prototype.DeclareFunctions(self)
    local ____array_94 = __TS__SparseArrayNew(unpack(EvoStatItemModifier.prototype.DeclareFunctions(self)))
    __TS__SparseArrayPush(
        ____array_94,
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_ATTACK_LANDED")
    )
    return {__TS__SparseArraySpread(____array_94)}
end
function modifier_evo_soul_shard_passive.prototype.OnAttackLanded(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or not ab or ab:IsNull() or event.attacker ~= parent or parent:IsIllusion() or isWardOrBioTurret(nil, parent) then
        return
    end
    local target = event.target
    if not isValidUnit(nil, target) or not target:IsAlive() or target:IsBuilding() or target:IsOther() or target:GetTeamNumber() == parent:GetTeamNumber() then
        return
    end
    local ____target_AddNewModifier_97 = target.AddNewModifier
    local ____opt_95 = self.v
    ____target_AddNewModifier_97(
        target,
        parent,
        ab,
        "modifier_evo_soul_shard_debuff",
        {duration = ____opt_95 and ____opt_95.debuff_duration or 4}
    )
end
modifier_evo_soul_shard_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_soul_shard_passive")},
    modifier_evo_soul_shard_passive
)
____exports.modifier_evo_soul_shard_passive = modifier_evo_soul_shard_passive
____exports.modifier_evo_soul_shard_debuff = __TS__Class()
local modifier_evo_soul_shard_debuff = ____exports.modifier_evo_soul_shard_debuff
modifier_evo_soul_shard_debuff.name = "modifier_evo_soul_shard_debuff"
__TS__ClassExtends(modifier_evo_soul_shard_debuff, BaseModifier)
function modifier_evo_soul_shard_debuff.prototype.IsHidden(self)
    return false
end
function modifier_evo_soul_shard_debuff.prototype.IsDebuff(self)
    return true
end
function modifier_evo_soul_shard_debuff.prototype.IsPurgable(self)
    return true
end
function modifier_evo_soul_shard_debuff.prototype.GetTexture(self)
    return "item_soul_shard"
end
function modifier_evo_soul_shard_debuff.prototype.OnCreated(self)
    self.v = loadSpecs(
        nil,
        self:GetAbility(),
        {
            spell_dmg_reduction_pct = 40,
            manacost_increase_pct = 30,
            cast_speed_reduction_pct = 30,
            dps = 45,
            tick_interval = 0.5
        }
    )
    if IsServer() then
        local ____self_StartIntervalThink_100 = self.StartIntervalThink
        local ____opt_98 = self.v
        ____self_StartIntervalThink_100(self, ____opt_98 and ____opt_98.tick_interval or 0.5)
    end
end
function modifier_evo_soul_shard_debuff.prototype.OnRefresh(self)
    self.v = loadSpecs(
        nil,
        self:GetAbility(),
        {
            spell_dmg_reduction_pct = 40,
            manacost_increase_pct = 30,
            cast_speed_reduction_pct = 30,
            dps = 45,
            tick_interval = 0.5
        }
    )
end
function modifier_evo_soul_shard_debuff.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_TOTALDAMAGEOUTGOING_PERCENTAGE"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MANACOST_PERCENTAGE_STACKING"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_CASTTIME_PERCENTAGE"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_TOOLTIP")
    }
end
function modifier_evo_soul_shard_debuff.prototype.GetModifierTotalDamageOutgoing_Percentage(self, event)
    local ____temp_103
    if event.damage_category == 0 or event.inflictor ~= nil and not event.inflictor:IsNull() then
        local ____opt_101 = self.v
        ____temp_103 = -(____opt_101 and ____opt_101.spell_dmg_reduction_pct or 40)
    else
        ____temp_103 = 0
    end
    return ____temp_103
end
function modifier_evo_soul_shard_debuff.prototype.GetModifierPercentageManacostStacking(self)
    local ____opt_104 = self.v
    return -(____opt_104 and ____opt_104.manacost_increase_pct or 30)
end
function modifier_evo_soul_shard_debuff.prototype.GetModifierPercentageCasttime(self)
    local ____opt_106 = self.v
    return -(____opt_106 and ____opt_106.cast_speed_reduction_pct or 30)
end
function modifier_evo_soul_shard_debuff.prototype.OnTooltip(self)
    local ____opt_108 = self.v
    return ____opt_108 and ____opt_108.dps or 45
end
function modifier_evo_soul_shard_debuff.prototype.OnIntervalThink(self)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local caster = self:GetCaster()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or not parent:IsAlive() or not isValidUnit(nil, caster) then
        return
    end
    local ____ApplyDamage_116 = ApplyDamage
    local ____temp_115 = ab and not ab:IsNull() and ab or nil
    local ____opt_110 = self.v
    local ____temp_114 = ____opt_110 and ____opt_110.dps or 45
    local ____opt_112 = self.v
    ____ApplyDamage_116({
        victim = parent,
        attacker = caster,
        ability = ____temp_115,
        damage = ____temp_114 * (____opt_112 and ____opt_112.tick_interval or 0.5),
        damage_type = 1
    })
end
modifier_evo_soul_shard_debuff = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_soul_shard_debuff")},
    modifier_evo_soul_shard_debuff
)
____exports.modifier_evo_soul_shard_debuff = modifier_evo_soul_shard_debuff
return ____exports
