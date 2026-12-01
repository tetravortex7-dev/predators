local ____lualib = require("lualib_bundle")
local __TS__ArrayMap = ____lualib.__TS__ArrayMap
local __TS__Class = ____lualib.__TS__Class
local __TS__ClassExtends = ____lualib.__TS__ClassExtends
local __TS__ObjectEntries = ____lualib.__TS__ObjectEntries
local __TS__DecorateLegacy = ____lualib.__TS__DecorateLegacy
local Set = ____lualib.Set
local __TS__New = ____lualib.__TS__New
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["12"] = 1,["13"] = 1,["14"] = 1,["15"] = 1,["16"] = 1,["17"] = 1,["18"] = 1,["19"] = 2,["20"] = 2,["21"] = 2,["22"] = 2,["23"] = 2,["24"] = 4,["25"] = 5,["26"] = 5,["27"] = 5,["28"] = 5,["29"] = 5,["30"] = 5,["31"] = 5,["32"] = 5,["33"] = 5,["34"] = 5,["35"] = 5,["36"] = 5,["37"] = 5,["38"] = 5,["39"] = 5,["40"] = 5,["41"] = 5,["42"] = 5,["43"] = 5,["45"] = 7,["46"] = 7,["47"] = 7,["48"] = 7,["49"] = 7,["50"] = 7,["51"] = 8,["52"] = 8,["53"] = 8,["54"] = 10,["55"] = 11,["56"] = 11,["58"] = 12,["60"] = 13,["61"] = 13,["62"] = 14,["63"] = 15,["64"] = 15,["66"] = 13,["69"] = 17,["70"] = 10,["71"] = 20,["72"] = 21,["73"] = 21,["75"] = 22,["76"] = 23,["77"] = 20,["78"] = 26,["79"] = 26,["80"] = 26,["81"] = 28,["82"] = 28,["83"] = 28,["84"] = 29,["85"] = 29,["86"] = 29,["87"] = 30,["88"] = 30,["89"] = 30,["90"] = 31,["91"] = 31,["92"] = 31,["93"] = 32,["94"] = 33,["95"] = 34,["96"] = 35,["97"] = 35,["98"] = 35,["99"] = 35,["101"] = 32,["102"] = 37,["103"] = 37,["104"] = 37,["105"] = 38,["106"] = 38,["107"] = 38,["108"] = 39,["109"] = 39,["110"] = 39,["111"] = 40,["112"] = 40,["113"] = 40,["114"] = 40,["115"] = 40,["116"] = 40,["117"] = 41,["118"] = 41,["119"] = 41,["120"] = 41,["121"] = 41,["122"] = 41,["123"] = 42,["124"] = 42,["125"] = 42,["126"] = 42,["127"] = 42,["128"] = 42,["129"] = 43,["130"] = 43,["131"] = 43,["132"] = 43,["133"] = 43,["134"] = 43,["135"] = 44,["136"] = 44,["137"] = 44,["138"] = 44,["139"] = 44,["140"] = 44,["141"] = 45,["142"] = 45,["143"] = 45,["144"] = 45,["145"] = 45,["146"] = 45,["147"] = 46,["148"] = 46,["149"] = 46,["150"] = 46,["151"] = 46,["152"] = 46,["153"] = 47,["154"] = 47,["155"] = 47,["156"] = 47,["157"] = 47,["158"] = 47,["159"] = 48,["160"] = 48,["161"] = 48,["162"] = 48,["163"] = 48,["164"] = 48,["165"] = 49,["166"] = 49,["167"] = 49,["168"] = 51,["169"] = 51,["170"] = 51,["171"] = 53,["172"] = 53,["173"] = 53,["174"] = 54,["175"] = 54,["176"] = 54,["177"] = 54,["178"] = 54,["179"] = 54,["180"] = 55,["181"] = 55,["182"] = 55,["183"] = 55,["184"] = 55,["185"] = 55,["186"] = 55,["187"] = 55,["188"] = 55,["189"] = 56,["190"] = 56,["191"] = 56,["192"] = 57,["193"] = 57,["194"] = 57,["195"] = 58,["196"] = 58,["197"] = 58,["198"] = 58,["199"] = 60,["200"] = 60,["201"] = 60,["202"] = 61,["203"] = 61,["204"] = 61,["205"] = 61,["206"] = 61,["207"] = 61,["208"] = 62,["209"] = 62,["210"] = 62,["211"] = 62,["212"] = 62,["213"] = 62,["214"] = 64,["215"] = 64,["216"] = 64,["217"] = 66,["218"] = 66,["219"] = 66,["220"] = 66,["221"] = 66,["222"] = 66,["223"] = 66,["224"] = 66,["225"] = 66,["226"] = 67,["227"] = 67,["228"] = 67,["229"] = 68,["230"] = 68,["231"] = 68,["232"] = 68,["234"] = 68,["235"] = 69,["236"] = 69,["237"] = 69,["238"] = 70,["239"] = 70,["240"] = 71,["241"] = 71,["242"] = 71,["243"] = 72,["244"] = 73,["247"] = 74,["248"] = 75,["249"] = 76,["250"] = 77,["253"] = 78,["254"] = 79,["255"] = 79,["256"] = 79,["257"] = 79,["258"] = 79,["259"] = 79,["260"] = 79,["261"] = 79,["263"] = 72,["264"] = 83,["265"] = 84,["266"] = 83,["267"] = 84,["268"] = 84,["269"] = 84,["270"] = 84,["271"] = 84,["272"] = 83,["273"] = 84,["275"] = 84,["276"] = 86,["277"] = 87,["278"] = 86,["279"] = 87,["280"] = 88,["281"] = 88,["282"] = 88,["283"] = 89,["284"] = 89,["285"] = 89,["286"] = 90,["287"] = 90,["288"] = 90,["289"] = 91,["290"] = 92,["293"] = 93,["294"] = 94,["295"] = 95,["298"] = 96,["301"] = 97,["302"] = 98,["303"] = 98,["304"] = 98,["305"] = 98,["306"] = 98,["307"] = 98,["308"] = 99,["309"] = 91,["310"] = 87,["311"] = 86,["312"] = 87,["314"] = 87,["315"] = 103,["316"] = 104,["317"] = 103,["318"] = 104,["319"] = 108,["320"] = 108,["321"] = 108,["322"] = 109,["323"] = 109,["324"] = 109,["325"] = 110,["326"] = 111,["327"] = 112,["328"] = 113,["329"] = 114,["330"] = 110,["331"] = 116,["332"] = 116,["333"] = 116,["334"] = 117,["335"] = 117,["336"] = 117,["337"] = 118,["338"] = 118,["339"] = 118,["340"] = 119,["341"] = 120,["342"] = 120,["344"] = 121,["345"] = 122,["346"] = 122,["348"] = 123,["349"] = 119,["350"] = 125,["351"] = 125,["352"] = 125,["353"] = 125,["354"] = 125,["355"] = 125,["357"] = 125,["358"] = 104,["359"] = 103,["360"] = 104,["362"] = 104,["363"] = 128,["364"] = 129,["365"] = 128,["366"] = 129,["367"] = 130,["368"] = 130,["369"] = 130,["370"] = 131,["371"] = 131,["372"] = 131,["373"] = 129,["374"] = 128,["375"] = 129,["377"] = 129,["378"] = 134,["379"] = 135,["380"] = 134,["381"] = 135,["382"] = 136,["383"] = 136,["384"] = 136,["385"] = 137,["386"] = 138,["389"] = 139,["390"] = 140,["393"] = 141,["394"] = 141,["395"] = 141,["396"] = 141,["397"] = 141,["398"] = 141,["399"] = 142,["400"] = 137,["401"] = 135,["402"] = 134,["403"] = 135,["405"] = 135,["406"] = 146,["407"] = 147,["408"] = 146,["409"] = 147,["410"] = 149,["411"] = 149,["412"] = 149,["413"] = 150,["414"] = 151,["415"] = 152,["416"] = 152,["417"] = 152,["418"] = 152,["419"] = 152,["420"] = 152,["421"] = 152,["422"] = 150,["423"] = 154,["424"] = 154,["426"] = 154,["427"] = 154,["429"] = 154,["430"] = 154,["431"] = 155,["432"] = 156,["433"] = 156,["434"] = 156,["435"] = 156,["436"] = 156,["437"] = 156,["438"] = 156,["439"] = 156,["440"] = 156,["441"] = 155,["442"] = 158,["443"] = 158,["444"] = 158,["445"] = 158,["446"] = 159,["447"] = 159,["448"] = 159,["449"] = 159,["450"] = 159,["451"] = 159,["452"] = 159,["453"] = 159,["455"] = 159,["456"] = 160,["457"] = 161,["458"] = 161,["459"] = 161,["460"] = 161,["461"] = 161,["462"] = 161,["464"] = 161,["465"] = 161,["467"] = 161,["468"] = 160,["469"] = 163,["470"] = 164,["471"] = 164,["472"] = 164,["473"] = 164,["474"] = 164,["475"] = 164,["477"] = 164,["478"] = 164,["480"] = 164,["481"] = 165,["483"] = 163,["484"] = 168,["485"] = 168,["486"] = 168,["488"] = 168,["491"] = 168,["492"] = 147,["493"] = 146,["494"] = 147,["496"] = 147,["497"] = 171,["498"] = 172,["499"] = 171,["500"] = 172,["501"] = 175,["502"] = 175,["503"] = 175,["504"] = 176,["505"] = 176,["506"] = 176,["507"] = 177,["508"] = 177,["509"] = 177,["510"] = 178,["511"] = 178,["512"] = 178,["513"] = 179,["514"] = 179,["515"] = 179,["516"] = 180,["517"] = 181,["518"] = 182,["519"] = 183,["520"] = 183,["521"] = 183,["522"] = 183,["523"] = 183,["524"] = 183,["525"] = 184,["526"] = 184,["528"] = 180,["529"] = 186,["530"] = 186,["531"] = 186,["532"] = 187,["533"] = 187,["534"] = 187,["535"] = 187,["536"] = 188,["537"] = 188,["538"] = 188,["539"] = 189,["540"] = 190,["541"] = 190,["542"] = 190,["543"] = 190,["544"] = 190,["545"] = 190,["546"] = 189,["547"] = 192,["548"] = 193,["549"] = 193,["550"] = 193,["551"] = 193,["552"] = 193,["553"] = 193,["556"] = 194,["557"] = 195,["560"] = 196,["561"] = 197,["562"] = 197,["563"] = 197,["564"] = 197,["565"] = 198,["566"] = 198,["567"] = 198,["568"] = 198,["569"] = 198,["570"] = 198,["571"] = 199,["572"] = 200,["573"] = 200,["575"] = 200,["577"] = 192,["578"] = 172,["579"] = 171,["580"] = 172,["582"] = 172,["583"] = 204,["584"] = 205,["585"] = 204,["586"] = 205,["587"] = 205,["588"] = 205,["589"] = 205,["590"] = 205,["591"] = 204,["592"] = 205,["594"] = 205,["595"] = 207,["596"] = 208,["597"] = 207,["598"] = 208,["599"] = 209,["600"] = 209,["601"] = 209,["602"] = 210,["603"] = 210,["604"] = 210,["605"] = 210,["606"] = 210,["607"] = 210,["608"] = 210,["609"] = 210,["610"] = 210,["611"] = 210,["612"] = 210,["613"] = 210,["614"] = 211,["615"] = 212,["616"] = 212,["618"] = 213,["619"] = 214,["620"] = 215,["621"] = 211,["622"] = 217,["623"] = 218,["624"] = 218,["625"] = 218,["626"] = 218,["627"] = 218,["628"] = 218,["629"] = 218,["630"] = 218,["631"] = 218,["632"] = 218,["633"] = 217,["634"] = 220,["635"] = 221,["638"] = 222,["639"] = 223,["640"] = 224,["643"] = 225,["644"] = 226,["645"] = 227,["646"] = 227,["647"] = 227,["648"] = 227,["649"] = 227,["650"] = 227,["651"] = 220,["652"] = 208,["653"] = 207,["654"] = 208,["656"] = 208,["657"] = 231,["658"] = 232,["659"] = 231,["660"] = 232,["661"] = 235,["662"] = 235,["663"] = 235,["664"] = 236,["665"] = 236,["666"] = 236,["667"] = 237,["668"] = 238,["669"] = 239,["670"] = 240,["671"] = 241,["672"] = 242,["673"] = 243,["674"] = 244,["676"] = 237,["677"] = 247,["678"] = 247,["679"] = 247,["680"] = 248,["681"] = 248,["682"] = 248,["683"] = 249,["684"] = 249,["685"] = 249,["686"] = 250,["687"] = 250,["688"] = 250,["689"] = 232,["690"] = 231,["691"] = 232,["693"] = 232,["694"] = 253,["695"] = 254,["696"] = 253,["697"] = 254,["698"] = 255,["699"] = 255,["700"] = 255,["701"] = 256,["702"] = 257,["705"] = 258,["706"] = 259,["707"] = 260,["710"] = 261,["711"] = 262,["712"] = 262,["713"] = 262,["714"] = 262,["715"] = 262,["716"] = 262,["717"] = 256,["718"] = 254,["719"] = 253,["720"] = 254,["722"] = 254,["723"] = 266,["724"] = 267,["725"] = 266,["726"] = 267,["727"] = 268,["728"] = 268,["729"] = 268,["730"] = 269,["731"] = 269,["732"] = 269,["733"] = 269,["734"] = 269,["735"] = 269,["736"] = 269,["737"] = 269,["738"] = 269,["739"] = 270,["740"] = 270,["741"] = 270,["742"] = 271,["743"] = 272,["746"] = 273,["747"] = 274,["748"] = 275,["751"] = 276,["752"] = 277,["755"] = 278,["756"] = 279,["759"] = 280,["760"] = 281,["761"] = 282,["762"] = 282,["763"] = 282,["764"] = 282,["765"] = 283,["766"] = 284,["767"] = 284,["768"] = 284,["769"] = 284,["770"] = 284,["771"] = 284,["772"] = 271,["773"] = 267,["774"] = 266,["775"] = 267,["777"] = 267,["778"] = 288,["779"] = 289,["780"] = 288,["781"] = 289,["782"] = 291,["783"] = 291,["784"] = 291,["785"] = 292,["786"] = 292,["787"] = 292,["788"] = 293,["789"] = 293,["790"] = 293,["791"] = 294,["792"] = 294,["793"] = 294,["794"] = 295,["795"] = 295,["796"] = 295,["797"] = 295,["798"] = 295,["799"] = 295,["800"] = 295,["801"] = 295,["802"] = 295,["803"] = 295,["804"] = 295,["805"] = 295,["806"] = 295,["807"] = 295,["809"] = 295,["810"] = 296,["811"] = 296,["812"] = 296,["813"] = 297,["814"] = 298,["817"] = 299,["818"] = 300,["819"] = 301,["820"] = 302,["821"] = 302,["822"] = 302,["823"] = 302,["824"] = 302,["825"] = 302,["826"] = 302,["828"] = 303,["829"] = 297,["830"] = 289,["831"] = 288,["832"] = 289,["834"] = 289,["835"] = 307,["836"] = 308,["837"] = 307,["838"] = 308,["839"] = 311,["840"] = 311,["841"] = 311,["842"] = 311,["843"] = 311,["844"] = 311,["845"] = 311,["846"] = 311,["847"] = 311,["848"] = 312,["849"] = 312,["850"] = 312,["851"] = 313,["852"] = 313,["853"] = 313,["854"] = 314,["855"] = 314,["856"] = 314,["857"] = 315,["858"] = 316,["859"] = 316,["860"] = 316,["861"] = 316,["862"] = 317,["863"] = 318,["864"] = 319,["865"] = 315,["866"] = 321,["867"] = 322,["868"] = 323,["869"] = 324,["870"] = 325,["871"] = 326,["872"] = 327,["873"] = 327,["874"] = 327,["875"] = 328,["876"] = 328,["877"] = 328,["878"] = 328,["881"] = 329,["882"] = 330,["883"] = 330,["884"] = 330,["885"] = 330,["886"] = 330,["887"] = 330,["888"] = 330,["889"] = 330,["890"] = 334,["891"] = 334,["892"] = 334,["893"] = 330,["894"] = 330,["895"] = 330,["896"] = 336,["897"] = 321,["898"] = 338,["899"] = 338,["900"] = 338,["901"] = 339,["902"] = 339,["903"] = 339,["904"] = 339,["905"] = 339,["906"] = 339,["907"] = 339,["909"] = 339,["910"] = 340,["911"] = 340,["912"] = 340,["914"] = 340,["915"] = 341,["916"] = 341,["917"] = 341,["918"] = 342,["919"] = 342,["920"] = 342,["921"] = 342,["922"] = 342,["923"] = 342,["924"] = 342,["925"] = 342,["926"] = 342,["927"] = 343,["928"] = 343,["929"] = 343,["930"] = 344,["931"] = 344,["932"] = 344,["933"] = 345,["934"] = 346,["935"] = 346,["937"] = 347,["938"] = 347,["940"] = 348,["941"] = 345,["942"] = 350,["943"] = 350,["944"] = 350,["945"] = 350,["946"] = 351,["947"] = 351,["948"] = 351,["950"] = 351,["951"] = 352,["952"] = 353,["953"] = 353,["955"] = 352,["956"] = 308,["957"] = 307,["958"] = 308,["960"] = 308,["961"] = 357,["962"] = 358,["963"] = 357,["964"] = 358,["965"] = 359,["966"] = 359,["967"] = 359,["968"] = 360,["969"] = 360,["970"] = 360,["971"] = 361,["972"] = 361,["973"] = 361,["974"] = 358,["975"] = 357,["976"] = 358,["978"] = 358,["979"] = 364,["980"] = 365,["981"] = 364,["982"] = 365,["983"] = 366,["984"] = 366,["985"] = 366,["986"] = 367,["987"] = 368,["990"] = 369,["991"] = 370,["992"] = 371,["995"] = 372,["996"] = 373,["997"] = 373,["998"] = 373,["999"] = 373,["1000"] = 373,["1001"] = 373,["1002"] = 373,["1003"] = 373,["1004"] = 373,["1005"] = 367,["1006"] = 379,["1007"] = 380,["1008"] = 380,["1010"] = 381,["1011"] = 382,["1012"] = 382,["1014"] = 383,["1015"] = 384,["1016"] = 384,["1017"] = 384,["1018"] = 384,["1019"] = 384,["1020"] = 384,["1021"] = 385,["1022"] = 385,["1023"] = 385,["1024"] = 385,["1025"] = 385,["1026"] = 385,["1027"] = 386,["1028"] = 379,["1029"] = 365,["1030"] = 364,["1031"] = 365,["1033"] = 365,["1034"] = 390,["1035"] = 391,["1036"] = 390,["1037"] = 391,["1038"] = 392,["1039"] = 392,["1040"] = 392,["1041"] = 393,["1042"] = 393,["1043"] = 393,["1044"] = 393,["1045"] = 393,["1046"] = 393,["1047"] = 393,["1048"] = 393,["1049"] = 393,["1050"] = 394,["1051"] = 394,["1052"] = 394,["1053"] = 394,["1054"] = 394,["1055"] = 394,["1056"] = 394,["1057"] = 394,["1058"] = 394,["1059"] = 391,["1060"] = 390,["1061"] = 391,["1063"] = 391,["1064"] = 397,["1065"] = 398,["1066"] = 397,["1067"] = 398,["1068"] = 399,["1069"] = 399,["1070"] = 399,["1071"] = 400,["1072"] = 400,["1073"] = 400,["1074"] = 401,["1075"] = 401,["1076"] = 401,["1077"] = 398,["1078"] = 397,["1079"] = 398,["1081"] = 398,["1082"] = 403,["1083"] = 404,["1084"] = 403,["1085"] = 404,["1086"] = 405,["1087"] = 405,["1088"] = 405,["1089"] = 405,["1090"] = 405,["1091"] = 405,["1092"] = 406,["1093"] = 406,["1094"] = 406,["1095"] = 407,["1096"] = 407,["1097"] = 407,["1098"] = 404,["1099"] = 403,["1100"] = 404,["1102"] = 404,["1103"] = 409,["1104"] = 410,["1105"] = 409,["1106"] = 410,["1107"] = 410,["1108"] = 410,["1109"] = 410,["1110"] = 410,["1111"] = 409,["1112"] = 410,["1114"] = 410,["1115"] = 411,["1116"] = 412,["1117"] = 411,["1118"] = 412,["1119"] = 413,["1120"] = 413,["1121"] = 413,["1122"] = 414,["1123"] = 414,["1124"] = 414,["1125"] = 414,["1126"] = 414,["1127"] = 414,["1128"] = 414,["1129"] = 414,["1130"] = 414,["1131"] = 414,["1132"] = 414,["1133"] = 415,["1134"] = 415,["1135"] = 415,["1136"] = 415,["1137"] = 415,["1138"] = 415,["1139"] = 415,["1140"] = 415,["1141"] = 415,["1142"] = 415,["1143"] = 415,["1144"] = 415,["1145"] = 416,["1146"] = 417,["1149"] = 418,["1150"] = 419,["1151"] = 419,["1152"] = 419,["1153"] = 419,["1154"] = 419,["1155"] = 419,["1156"] = 419,["1157"] = 419,["1158"] = 419,["1159"] = 419,["1160"] = 419,["1161"] = 419,["1162"] = 419,["1163"] = 419,["1164"] = 419,["1165"] = 419,["1167"] = 416,["1168"] = 412,["1169"] = 411,["1170"] = 412,["1172"] = 412,["1173"] = 422,["1174"] = 423,["1175"] = 422,["1176"] = 423,["1177"] = 425,["1178"] = 425,["1179"] = 425,["1180"] = 426,["1181"] = 426,["1182"] = 426,["1183"] = 427,["1184"] = 428,["1185"] = 429,["1186"] = 429,["1187"] = 430,["1188"] = 430,["1189"] = 431,["1190"] = 431,["1191"] = 431,["1192"] = 431,["1193"] = 431,["1195"] = 427,["1196"] = 433,["1197"] = 433,["1198"] = 433,["1199"] = 433,["1200"] = 433,["1201"] = 433,["1202"] = 434,["1203"] = 434,["1204"] = 434,["1205"] = 434,["1206"] = 434,["1207"] = 434,["1208"] = 435,["1209"] = 435,["1210"] = 435,["1211"] = 436,["1212"] = 436,["1213"] = 436,["1214"] = 436,["1215"] = 423,["1216"] = 422,["1217"] = 423,["1219"] = 423});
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
local registerBarrier = ____item_helpers.registerBarrier
local unregisterBarrier = ____item_helpers.unregisterBarrier
local SCRIPT_PATH = "items/t4/evo_t4_weapons"
for ____, m in ipairs({
    "modifier_evo_echo_axe_passive",
    "modifier_evo_echo_axe_double",
    "modifier_evo_echo_axe_slow",
    "modifier_evo_sovereign_lance_passive",
    "modifier_evo_sovereign_lance_active",
    "modifier_evo_bazerald_passive",
    "modifier_evo_bazerald_poison",
    "modifier_evo_stalkers_coat_passive",
    "modifier_evo_stalkers_coat_fade",
    "modifier_evo_stalkers_coat_veil",
    "modifier_evo_stalkers_coat_instinct",
    "modifier_evo_renegra_passive",
    "modifier_evo_renegra_root",
    "modifier_evo_renegra_leash",
    "modifier_evo_bladedancer_passive",
    "modifier_evo_bladedancer_bleed"
}) do
    LinkLuaModifier(m, SCRIPT_PATH, 0)
end
local function df(____, names)
    return __TS__ArrayMap(
        names,
        function(____, n) return dotaModifierFunction(nil, n) end
    )
end
local function readVal(____, ab, key, fallback)
    return (not ab or ab:IsNull()) and fallback or (ab:GetSpecialValueFor(key) ~= 0 and ab:GetSpecialValueFor(key) or fallback)
end
local function isPrimaryCopy(self, unit, item)
    if not item or item:IsNull() or not IsValidEntity(item) then
        return false
    end
    local name = item:GetAbilityName()
    do
        local slot = 0
        while slot <= 5 do
            local s = unit:GetItemInSlot(slot)
            if s and not s:IsNull() and IsValidEntity(s) and s:GetAbilityName() == name then
                return s == item
            end
            slot = slot + 1
        end
    end
    return false
end
local function isValidAttackHit(self, parent, params, meleeOnly)
    if not isValidUnit(nil, parent) or params.attacker ~= parent or parent:IsIllusion() or meleeOnly and parent:IsRangedAttacker() then
        return false
    end
    local t = params.target
    return isValidUnit(nil, t) and not t:IsBuilding() and not t:IsOther() and t:GetTeamNumber() ~= parent:GetTeamNumber()
end
local T4PassiveBase = __TS__Class()
T4PassiveBase.name = "T4PassiveBase"
__TS__ClassExtends(T4PassiveBase, BaseModifier)
function T4PassiveBase.prototype.IsDebuff(self)
    return false
end
function T4PassiveBase.prototype.IsPurgable(self)
    return false
end
function T4PassiveBase.prototype.RemoveOnDeath(self)
    return false
end
function T4PassiveBase.prototype.GetAttributes(self)
    return 2
end
function T4PassiveBase.prototype.OnCreated(self)
    self.vals = {}
    local ab = self:GetAbility()
    for ____, ____value in ipairs(__TS__ObjectEntries(self:defs())) do
        local k = ____value[1]
        local d = ____value[2]
        self.vals[k] = readVal(nil, ab, k, d)
    end
end
function T4PassiveBase.prototype.OnRefresh(self)
    self:OnCreated()
end
function T4PassiveBase.prototype.defs(self)
    return {}
end
function T4PassiveBase.prototype.val(self, key, fallback)
    return self.vals and self.vals[key] ~= nil and self.vals[key] or fallback
end
function T4PassiveBase.prototype.GetModifierBonusStats_Strength(self)
    return self:val("bonus_strength", 0)
end
function T4PassiveBase.prototype.GetModifierBonusStats_Agility(self)
    return self:val("bonus_agility", 0)
end
function T4PassiveBase.prototype.GetModifierBonusStats_Intellect(self)
    return self:val("bonus_intellect", 0)
end
function T4PassiveBase.prototype.GetModifierPreAttack_BonusDamage(self)
    return self:val("bonus_damage", 0)
end
function T4PassiveBase.prototype.GetModifierAttackSpeedBonus_Constant(self)
    return self:val("bonus_attack_speed", 0)
end
function T4PassiveBase.prototype.GetModifierPhysicalArmorBonus(self)
    return self:val("bonus_armor", 0)
end
function T4PassiveBase.prototype.GetModifierHealthBonus(self)
    return self:val("bonus_health", 0)
end
function T4PassiveBase.prototype.GetModifierManaBonus(self)
    return self:val("bonus_mana", 0)
end
function T4PassiveBase.prototype.GetModifierConstantManaRegen(self)
    return self:val("bonus_mana_regen", 0)
end
function T4PassiveBase.prototype.GetModifierMagicalResistanceBonus(self)
    return self:val("bonus_magic_resist", 0)
end
function T4PassiveBase.prototype.GetModifierEvasion_Constant(self)
    return self:val("bonus_evasion", 0)
end
function T4PassiveBase.prototype.GetModifierMoveSpeedBonus_Constant(self)
    return self:val("bonus_movement_speed", 0)
end
function T4PassiveBase.prototype.GetModifierMPRegenAmplify_Percentage(self)
    return self:val("mana_regen_amp", 0)
end
function T4PassiveBase.prototype.GetModifierSpellAmplifyPercentage(self)
    return self:val("spell_amp", 0)
end
function T4PassiveBase.prototype.GetModifierProjectileSpeedBonus(self)
    return self:val("bonus_projectile_speed", 0)
end
function T4PassiveBase.prototype.GetModifierStatusResistanceStacking(self)
    return self:val("status_resistance", 0)
end
function T4PassiveBase.prototype.GetModifierSlowResistance_Stacking(self)
    return self:val("slow_resistance", 0)
end
function T4PassiveBase.prototype.GetModifierHPRegenAmplify_Percentage(self)
    return self:val("hp_regen_amp", 0)
end
function T4PassiveBase.prototype.GetModifierLifestealRegenAmplify_Percentage(self)
    return self:val("hp_regen_amp", 0)
end
local T4MoveSpeedBuffBase = __TS__Class()
T4MoveSpeedBuffBase.name = "T4MoveSpeedBuffBase"
__TS__ClassExtends(T4MoveSpeedBuffBase, BaseModifier)
function T4MoveSpeedBuffBase.prototype.msCfg(self)
    return {"slow_pct", 100, -1}
end
function T4MoveSpeedBuffBase.prototype.IsHidden(self)
    return false
end
function T4MoveSpeedBuffBase.prototype.IsPurgable(self)
    return true
end
function T4MoveSpeedBuffBase.prototype.OnCreated(self)
    local k, d = unpack(self:msCfg())
    self.msVal = readVal(
        nil,
        self:GetAbility(),
        k,
        d
    )
end
function T4MoveSpeedBuffBase.prototype.OnRefresh(self)
    self:OnCreated()
end
function T4MoveSpeedBuffBase.prototype.DeclareFunctions(self)
    return df(nil, {"MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE"})
end
function T4MoveSpeedBuffBase.prototype.GetModifierMoveSpeedBonus_Percentage(self)
    local ____, d, s = unpack(self:msCfg())
    return s * (self.msVal or d)
end
local T4StateDebuffBase = __TS__Class()
T4StateDebuffBase.name = "T4StateDebuffBase"
__TS__ClassExtends(T4StateDebuffBase, BaseModifier)
function T4StateDebuffBase.prototype.IsHidden(self)
    return false
end
function T4StateDebuffBase.prototype.IsDebuff(self)
    return true
end
function T4StateDebuffBase.prototype.GetTexture(self)
    return "item_renegra"
end
function T4StateDebuffBase.prototype.GetEffectAttachType(self)
    return 1
end
local T4DotDebuffBase = __TS__Class()
T4DotDebuffBase.name = "T4DotDebuffBase"
__TS__ClassExtends(T4DotDebuffBase, BaseModifier)
function T4DotDebuffBase.prototype.IsHidden(self)
    return false
end
function T4DotDebuffBase.prototype.IsDebuff(self)
    return true
end
function T4DotDebuffBase.prototype.IsPurgable(self)
    return true
end
function T4DotDebuffBase.prototype.GetEffectAttachType(self)
    return 1
end
function T4DotDebuffBase.prototype.OnCreated(self)
    self:loadDot(false)
    if IsServer() then
        self:StartIntervalThink(self.tickInterval)
    end
end
function T4DotDebuffBase.prototype.OnRefresh(self)
    self:loadDot(true)
end
function T4DotDebuffBase.prototype.loadDot(self, _refresh)
end
function T4DotDebuffBase.prototype.tickSpec(self, _parent)
    return {0, 2}
end
function T4DotDebuffBase.prototype.OnIntervalThink(self)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local caster = self:GetCaster()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or not parent:IsAlive() or not isValidUnit(nil, caster) then
        return
    end
    local dmg, damage_type = unpack(self:tickSpec(parent))
    if dmg > 0 then
        ApplyDamage({
            victim = parent,
            attacker = caster,
            ability = ab and not ab:IsNull() and ab or nil,
            damage = dmg,
            damage_type = damage_type
        })
    end
end
____exports.item_evo_echo_axe = __TS__Class()
local item_evo_echo_axe = ____exports.item_evo_echo_axe
item_evo_echo_axe.name = "item_evo_echo_axe"
__TS__ClassExtends(item_evo_echo_axe, BaseItem)
function item_evo_echo_axe.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_echo_axe_passive"
end
item_evo_echo_axe = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_echo_axe")},
    item_evo_echo_axe
)
____exports.item_evo_echo_axe = item_evo_echo_axe
____exports.modifier_evo_echo_axe_passive = __TS__Class()
local modifier_evo_echo_axe_passive = ____exports.modifier_evo_echo_axe_passive
modifier_evo_echo_axe_passive.name = "modifier_evo_echo_axe_passive"
__TS__ClassExtends(modifier_evo_echo_axe_passive, T4PassiveBase)
function modifier_evo_echo_axe_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_echo_axe_passive.prototype.defs(self)
    return {bonus_strength = 26, bonus_damage = 32, bonus_mana_regen = 2.25, slow_duration = 0.8}
end
function modifier_evo_echo_axe_passive.prototype.DeclareFunctions(self)
    return df(nil, {"MODIFIER_PROPERTY_STATS_STRENGTH_BONUS", "MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE", "MODIFIER_PROPERTY_MANA_REGEN_CONSTANT", "MODIFIER_EVENT_ON_ATTACK_LANDED"})
end
function modifier_evo_echo_axe_passive.prototype.OnAttackLanded(self, params)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not ab or ab:IsNull() or not isValidAttackHit(nil, parent, params, true) then
        return
    end
    if parent:HasModifier("modifier_evo_echo_axe_double") or not ab:IsCooldownReady() then
        return
    end
    ab:UseResources(false, false, false, true)
    params.target:AddNewModifier(
        parent,
        ab,
        "modifier_evo_echo_axe_slow",
        {duration = self:val("slow_duration", 0.8)}
    )
    parent:AddNewModifier(parent, ab, "modifier_evo_echo_axe_double", {duration = 1.5})
end
modifier_evo_echo_axe_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_echo_axe_passive")},
    modifier_evo_echo_axe_passive
)
____exports.modifier_evo_echo_axe_passive = modifier_evo_echo_axe_passive
____exports.modifier_evo_echo_axe_double = __TS__Class()
local modifier_evo_echo_axe_double = ____exports.modifier_evo_echo_axe_double
modifier_evo_echo_axe_double.name = "modifier_evo_echo_axe_double"
__TS__ClassExtends(modifier_evo_echo_axe_double, BaseModifier)
function modifier_evo_echo_axe_double.prototype.IsHidden(self)
    return true
end
function modifier_evo_echo_axe_double.prototype.IsPurgable(self)
    return false
end
function modifier_evo_echo_axe_double.prototype.OnCreated(self)
    local ab = self:GetAbility()
    self.attackSpeed = readVal(nil, ab, "double_attack_speed", 500)
    self.baseDmg = readVal(nil, ab, "second_hit_base_dmg", 45)
    self.strPct = readVal(nil, ab, "second_hit_str_pct", 65)
end
function modifier_evo_echo_axe_double.prototype.OnRefresh(self)
    self:OnCreated()
end
function modifier_evo_echo_axe_double.prototype.DeclareFunctions(self)
    return df(nil, {"MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT", "MODIFIER_PROPERTY_PROCATTACK_BONUS_DAMAGE_PHYSICAL", "MODIFIER_EVENT_ON_ATTACK_LANDED"})
end
function modifier_evo_echo_axe_double.prototype.GetModifierAttackSpeedBonus_Constant(self)
    return self.attackSpeed or 500
end
function modifier_evo_echo_axe_double.prototype.GetModifierProcAttack_BonusDamage_Physical(self, params)
    if not IsServer() then
        return 0
    end
    local parent = self:GetParent()
    if not isValidAttackHit(nil, parent, params, false) then
        return 0
    end
    return (self.baseDmg or 45) + (parent:IsHero() and parent:GetStrength() or 0) * ((self.strPct or 65) / 100)
end
function modifier_evo_echo_axe_double.prototype.OnAttackLanded(self, params)
    if IsServer() and isValidUnit(
        nil,
        self:GetParent()
    ) and params.attacker == self:GetParent() then
        self:Destroy()
    end
end
modifier_evo_echo_axe_double = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_echo_axe_double")},
    modifier_evo_echo_axe_double
)
____exports.modifier_evo_echo_axe_double = modifier_evo_echo_axe_double
____exports.modifier_evo_echo_axe_slow = __TS__Class()
local modifier_evo_echo_axe_slow = ____exports.modifier_evo_echo_axe_slow
modifier_evo_echo_axe_slow.name = "modifier_evo_echo_axe_slow"
__TS__ClassExtends(modifier_evo_echo_axe_slow, T4MoveSpeedBuffBase)
function modifier_evo_echo_axe_slow.prototype.IsDebuff(self)
    return true
end
function modifier_evo_echo_axe_slow.prototype.GetTexture(self)
    return "item_demonic_axe"
end
modifier_evo_echo_axe_slow = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_echo_axe_slow")},
    modifier_evo_echo_axe_slow
)
____exports.modifier_evo_echo_axe_slow = modifier_evo_echo_axe_slow
____exports.item_evo_sovereign_lance = __TS__Class()
local item_evo_sovereign_lance = ____exports.item_evo_sovereign_lance
item_evo_sovereign_lance.name = "item_evo_sovereign_lance"
__TS__ClassExtends(item_evo_sovereign_lance, BaseItem)
function item_evo_sovereign_lance.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_sovereign_lance_passive"
end
function item_evo_sovereign_lance.prototype.OnSpellStart(self)
    if not IsServer() then
        return
    end
    local caster = self:GetCaster()
    if not isValidUnit(nil, caster) or caster:IsIllusion() then
        return
    end
    caster:AddNewModifier(
        caster,
        self,
        "modifier_evo_sovereign_lance_active",
        {duration = self:GetSpecialValueFor("active_duration")}
    )
    caster:EmitSound("DOTA_Item.Bloodthorn.Activate")
end
item_evo_sovereign_lance = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_sovereign_lance")},
    item_evo_sovereign_lance
)
____exports.item_evo_sovereign_lance = item_evo_sovereign_lance
____exports.modifier_evo_sovereign_lance_passive = __TS__Class()
local modifier_evo_sovereign_lance_passive = ____exports.modifier_evo_sovereign_lance_passive
modifier_evo_sovereign_lance_passive.name = "modifier_evo_sovereign_lance_passive"
__TS__ClassExtends(modifier_evo_sovereign_lance_passive, T4PassiveBase)
function modifier_evo_sovereign_lance_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_sovereign_lance_passive.prototype.defs(self)
    self.pierceRecords = self.pierceRecords or __TS__New(Set)
    return {
        bonus_agility = 26,
        bonus_damage = 15,
        melee_attack_range = 45,
        pierce_chance = 25,
        pierce_damage = 60
    }
end
function modifier_evo_sovereign_lance_passive.prototype.CheckState(self)
    local ____IsServer_result_2 = IsServer()
    if ____IsServer_result_2 then
        local ____opt_0 = self.pierceRecords
        ____IsServer_result_2 = (____opt_0 and ____opt_0.size or 0) > 0
    end
    return ____IsServer_result_2 and ({[dotaModifierState(nil, "MODIFIER_STATE_CANNOT_MISS")] = true}) or ({})
end
function modifier_evo_sovereign_lance_passive.prototype.DeclareFunctions(self)
    return df(nil, {
        "MODIFIER_PROPERTY_STATS_AGILITY_BONUS",
        "MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE",
        "MODIFIER_PROPERTY_ATTACK_RANGE_BONUS",
        "MODIFIER_PROPERTY_PROCATTACK_BONUS_DAMAGE_MAGICAL",
        "MODIFIER_EVENT_ON_ATTACK_RECORD",
        "MODIFIER_EVENT_ON_ATTACK_LANDED",
        "MODIFIER_EVENT_ON_ATTACK_RECORD_DESTROY"
    })
end
function modifier_evo_sovereign_lance_passive.prototype.GetModifierAttackRangeBonus(self)
    local p = self:GetParent()
    return p and not p:IsNull() and not p:IsRangedAttacker() and self:val("melee_attack_range", 45) or 0
end
function modifier_evo_sovereign_lance_passive.prototype.OnAttackRecord(self, params)
    if IsServer() and isValidAttackHit(
        nil,
        self:GetParent(),
        params,
        false
    ) and RollPercentage(self:val("pierce_chance", 25)) then
        self.pierceRecords:add(params.record)
    end
end
function modifier_evo_sovereign_lance_passive.prototype.GetModifierProcAttack_BonusDamage_Magical(self, params)
    local ____temp_5 = IsServer() and isValidAttackHit(
        nil,
        self:GetParent(),
        params,
        false
    )
    if ____temp_5 then
        local ____opt_3 = self.pierceRecords
        ____temp_5 = ____opt_3 and ____opt_3:has(params.record)
    end
    return ____temp_5 and self:val("pierce_damage", 60) or 0
end
function modifier_evo_sovereign_lance_passive.prototype.OnAttackLanded(self, params)
    local ____temp_8 = IsServer() and isValidAttackHit(
        nil,
        self:GetParent(),
        params,
        false
    )
    if ____temp_8 then
        local ____opt_6 = self.pierceRecords
        ____temp_8 = ____opt_6 and ____opt_6:has(params.record)
    end
    if ____temp_8 then
        ParticleManager:ReleaseParticleIndex(ParticleManager:CreateParticle("particles/items5_fx/javelin_tgt.vpcf", 1, params.target))
    end
end
function modifier_evo_sovereign_lance_passive.prototype.OnAttackRecordDestroy(self, params)
    if IsServer() then
        local ____opt_9 = self.pierceRecords
        if ____opt_9 ~= nil then
            ____opt_9:delete(params.record)
        end
    end
end
modifier_evo_sovereign_lance_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_sovereign_lance_passive")},
    modifier_evo_sovereign_lance_passive
)
____exports.modifier_evo_sovereign_lance_passive = modifier_evo_sovereign_lance_passive
____exports.modifier_evo_sovereign_lance_active = __TS__Class()
local modifier_evo_sovereign_lance_active = ____exports.modifier_evo_sovereign_lance_active
modifier_evo_sovereign_lance_active.name = "modifier_evo_sovereign_lance_active"
__TS__ClassExtends(modifier_evo_sovereign_lance_active, BaseModifier)
function modifier_evo_sovereign_lance_active.prototype.IsHidden(self)
    return false
end
function modifier_evo_sovereign_lance_active.prototype.IsDebuff(self)
    return false
end
function modifier_evo_sovereign_lance_active.prototype.IsPurgable(self)
    return true
end
function modifier_evo_sovereign_lance_active.prototype.AllowIllusionDuplicate(self)
    return false
end
function modifier_evo_sovereign_lance_active.prototype.GetTexture(self)
    return "item_greater_javelin"
end
function modifier_evo_sovereign_lance_active.prototype.OnCreated(self)
    local ab = self:GetAbility()
    self.bonusDmg = readVal(nil, ab, "active_bonus_damage", 65)
    self.stuns = {
        readVal(nil, ab, "stun_4", 0.1),
        readVal(nil, ab, "stun_3", 0.3),
        readVal(nil, ab, "stun_2", 0.5),
        readVal(nil, ab, "stun_1", 0.7)
    }
    if IsServer() then
        self:SetStackCount(readVal(nil, ab, "active_attacks", 4))
    end
end
function modifier_evo_sovereign_lance_active.prototype.OnRefresh(self)
    self:OnCreated()
end
function modifier_evo_sovereign_lance_active.prototype.CheckState(self)
    local p = self:GetParent()
    return p and not p:IsNull() and not p:IsIllusion() and ({[dotaModifierState(nil, "MODIFIER_STATE_CANNOT_MISS")] = true}) or ({})
end
function modifier_evo_sovereign_lance_active.prototype.DeclareFunctions(self)
    return df(nil, {"MODIFIER_PROPERTY_PROCATTACK_BONUS_DAMAGE_MAGICAL", "MODIFIER_EVENT_ON_ATTACK_LANDED"})
end
function modifier_evo_sovereign_lance_active.prototype.GetModifierProcAttack_BonusDamage_Magical(self, params)
    return IsServer() and isValidAttackHit(
        nil,
        self:GetParent(),
        params,
        false
    ) and self:GetStackCount() > 0 and (self.bonusDmg or 65) or 0
end
function modifier_evo_sovereign_lance_active.prototype.OnAttackLanded(self, params)
    if not IsServer() or not isValidAttackHit(
        nil,
        self:GetParent(),
        params,
        false
    ) then
        return
    end
    local stacks = self:GetStackCount()
    if stacks <= 0 then
        return
    end
    local ab = self:GetAbility()
    local stunDur = (self.stuns or ({0.1, 0.3, 0.5, 0.7}))[math.min(
        3,
        math.max(0, stacks - 1)
    ) + 1] or 0.1
    params.target:AddNewModifier(
        self:GetParent(),
        ab and not ab:IsNull() and ab or nil,
        "modifier_stunned",
        {duration = stunDur}
    )
    params.target:EmitSound("DOTA_Item.MKB.Minibash")
    if stacks - 1 <= 0 then
        self:Destroy()
    else
        self:SetStackCount(stacks - 1)
    end
end
modifier_evo_sovereign_lance_active = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_sovereign_lance_active")},
    modifier_evo_sovereign_lance_active
)
____exports.modifier_evo_sovereign_lance_active = modifier_evo_sovereign_lance_active
____exports.item_evo_bazerald = __TS__Class()
local item_evo_bazerald = ____exports.item_evo_bazerald
item_evo_bazerald.name = "item_evo_bazerald"
__TS__ClassExtends(item_evo_bazerald, BaseItem)
function item_evo_bazerald.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_bazerald_passive"
end
item_evo_bazerald = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_bazerald")},
    item_evo_bazerald
)
____exports.item_evo_bazerald = item_evo_bazerald
____exports.modifier_evo_bazerald_passive = __TS__Class()
local modifier_evo_bazerald_passive = ____exports.modifier_evo_bazerald_passive
modifier_evo_bazerald_passive.name = "modifier_evo_bazerald_passive"
__TS__ClassExtends(modifier_evo_bazerald_passive, T4PassiveBase)
function modifier_evo_bazerald_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_bazerald_passive.prototype.defs(self)
    return {
        bonus_intellect = 28,
        bonus_attack_speed = 35,
        bonus_armor = 6,
        bonus_mana_regen = 1.5,
        mana_regen_amp = 50,
        spell_amp = 10,
        bonus_projectile_speed = 300,
        poison_duration = 4
    }
end
function modifier_evo_bazerald_passive.prototype.CheckState(self)
    if not IsServer() then
        return {}
    end
    local p = self:GetParent()
    local ab = self:GetAbility()
    return isValidUnit(nil, p) and not p:IsIllusion() and ab and not ab:IsNull() and ab:IsCooldownReady() and ({[dotaModifierState(nil, "MODIFIER_STATE_CANNOT_MISS")] = true}) or ({})
end
function modifier_evo_bazerald_passive.prototype.DeclareFunctions(self)
    return df(nil, {
        "MODIFIER_PROPERTY_STATS_INTELLECT_BONUS",
        "MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT",
        "MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS",
        "MODIFIER_PROPERTY_MANA_REGEN_CONSTANT",
        "MODIFIER_PROPERTY_MP_REGEN_AMPLIFY_PERCENTAGE",
        "MODIFIER_PROPERTY_SPELL_AMPLIFY_PERCENTAGE",
        "MODIFIER_PROPERTY_PROJECTILE_SPEED_BONUS",
        "MODIFIER_EVENT_ON_ATTACK_LANDED"
    })
end
function modifier_evo_bazerald_passive.prototype.OnAttackLanded(self, params)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not ab or ab:IsNull() or not isValidAttackHit(nil, parent, params, false) or not ab:IsCooldownReady() then
        return
    end
    ab:UseResources(false, false, false, true)
    params.target:EmitSound(parent:IsRangedAttacker() and "Item.WitchBlade.Target.Ranged" or "Item.WitchBlade.Target")
    params.target:AddNewModifier(
        parent,
        ab,
        "modifier_evo_bazerald_poison",
        {duration = self:val("poison_duration", 4)}
    )
end
modifier_evo_bazerald_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_bazerald_passive")},
    modifier_evo_bazerald_passive
)
____exports.modifier_evo_bazerald_passive = modifier_evo_bazerald_passive
____exports.modifier_evo_bazerald_poison = __TS__Class()
local modifier_evo_bazerald_poison = ____exports.modifier_evo_bazerald_poison
modifier_evo_bazerald_poison.name = "modifier_evo_bazerald_poison"
__TS__ClassExtends(modifier_evo_bazerald_poison, T4DotDebuffBase)
function modifier_evo_bazerald_poison.prototype.GetTexture(self)
    return "item_bazerald"
end
function modifier_evo_bazerald_poison.prototype.GetEffectName(self)
    return "particles/items3_fx/witch_blade_debuff.vpcf"
end
function modifier_evo_bazerald_poison.prototype.loadDot(self)
    local ab = self:GetAbility()
    self.slowPct = readVal(nil, ab, "slow_pct", 25)
    self.tickInterval = readVal(nil, ab, "tick_interval", 0.5)
    if IsServer() then
        local caster = self:GetCaster()
        self.dps = (isValidUnit(nil, caster) and caster:IsHero() and caster:GetIntellect(false) or 0) * readVal(nil, ab, "int_damage_mult", 1)
        self:SetStackCount(math.floor(self.dps + 0.5))
    end
end
function modifier_evo_bazerald_poison.prototype.tickSpec(self)
    return {(self.dps or 0) * (self.tickInterval or 0.5), 2}
end
function modifier_evo_bazerald_poison.prototype.DeclareFunctions(self)
    return df(nil, {"MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE", "MODIFIER_PROPERTY_TOOLTIP"})
end
function modifier_evo_bazerald_poison.prototype.GetModifierMoveSpeedBonus_Percentage(self)
    return -(self.slowPct or 25)
end
function modifier_evo_bazerald_poison.prototype.OnTooltip(self)
    return self:GetStackCount()
end
modifier_evo_bazerald_poison = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_bazerald_poison")},
    modifier_evo_bazerald_poison
)
____exports.modifier_evo_bazerald_poison = modifier_evo_bazerald_poison
____exports.item_evo_stalkers_coat = __TS__Class()
local item_evo_stalkers_coat = ____exports.item_evo_stalkers_coat
item_evo_stalkers_coat.name = "item_evo_stalkers_coat"
__TS__ClassExtends(item_evo_stalkers_coat, BaseItem)
function item_evo_stalkers_coat.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_stalkers_coat_passive"
end
function item_evo_stalkers_coat.prototype.OnSpellStart(self)
    if not IsServer() then
        return
    end
    local caster = self:GetCaster()
    local target = self:GetCursorTarget()
    if not isValidUnit(nil, caster) or not isValidUnit(nil, target) or not target:IsAlive() then
        return
    end
    target:EmitSound("Item.GlimmerCape.Activate")
    target:AddNewModifier(
        caster,
        self,
        "modifier_evo_stalkers_coat_fade",
        {duration = self:GetSpecialValueFor("fade_delay") + 0.05}
    )
end
item_evo_stalkers_coat = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_stalkers_coat")},
    item_evo_stalkers_coat
)
____exports.item_evo_stalkers_coat = item_evo_stalkers_coat
____exports.modifier_evo_stalkers_coat_passive = __TS__Class()
local modifier_evo_stalkers_coat_passive = ____exports.modifier_evo_stalkers_coat_passive
modifier_evo_stalkers_coat_passive.name = "modifier_evo_stalkers_coat_passive"
__TS__ClassExtends(modifier_evo_stalkers_coat_passive, T4PassiveBase)
function modifier_evo_stalkers_coat_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_stalkers_coat_passive.prototype.defs(self)
    return {
        bonus_magic_resist = 22,
        bonus_evasion = 20,
        bonus_movement_speed = 15,
        kill_restore_pct = 12,
        kill_ms_duration = 3
    }
end
function modifier_evo_stalkers_coat_passive.prototype.DeclareFunctions(self)
    return df(nil, {"MODIFIER_PROPERTY_MAGICAL_RESISTANCE_BONUS", "MODIFIER_PROPERTY_EVASION_CONSTANT", "MODIFIER_PROPERTY_MOVESPEED_BONUS_CONSTANT", "MODIFIER_EVENT_ON_DEATH"})
end
function modifier_evo_stalkers_coat_passive.prototype.OnDeath(self, params)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or not ab or ab:IsNull() or parent:IsIllusion() or not parent:IsRealHero() or not parent:IsAlive() or not isPrimaryCopy(nil, parent, ab) then
        return
    end
    local victim = params.unit
    if not isValidUnit(nil, victim) or not victim:IsRealHero() or victim:IsReincarnating() or victim:GetTeamNumber() == parent:GetTeamNumber() then
        return
    end
    local attacker = params.attacker
    if not isValidUnit(nil, attacker) or attacker ~= parent and attacker:GetPlayerOwnerID() ~= parent:GetPlayerOwnerID() then
        return
    end
    ab:EndCooldown()
    local pct = self:val("kill_restore_pct", 12) / 100
    parent:Heal(
        parent:GetMaxHealth() * pct,
        ab
    )
    parent:GiveMana(parent:GetMaxMana() * pct)
    parent:AddNewModifier(
        parent,
        ab,
        "modifier_evo_stalkers_coat_instinct",
        {duration = self:val("kill_ms_duration", 3)}
    )
end
modifier_evo_stalkers_coat_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_stalkers_coat_passive")},
    modifier_evo_stalkers_coat_passive
)
____exports.modifier_evo_stalkers_coat_passive = modifier_evo_stalkers_coat_passive
____exports.modifier_evo_stalkers_coat_fade = __TS__Class()
local modifier_evo_stalkers_coat_fade = ____exports.modifier_evo_stalkers_coat_fade
modifier_evo_stalkers_coat_fade.name = "modifier_evo_stalkers_coat_fade"
__TS__ClassExtends(modifier_evo_stalkers_coat_fade, BaseModifier)
function modifier_evo_stalkers_coat_fade.prototype.IsHidden(self)
    return true
end
function modifier_evo_stalkers_coat_fade.prototype.IsPurgable(self)
    return true
end
function modifier_evo_stalkers_coat_fade.prototype.GetEffectName(self)
    return "particles/items3_fx/glimmer_cape_initial.vpcf"
end
function modifier_evo_stalkers_coat_fade.prototype.GetEffectAttachType(self)
    return 1
end
function modifier_evo_stalkers_coat_fade.prototype.OnCreated(self)
    self.activeDur = readVal(
        nil,
        self:GetAbility(),
        "active_duration",
        5
    )
    if IsServer() then
        self:StartIntervalThink(readVal(
            nil,
            self:GetAbility(),
            "fade_delay",
            0.4
        ))
    end
end
function modifier_evo_stalkers_coat_fade.prototype.OnRefresh(self)
    self:OnCreated()
end
function modifier_evo_stalkers_coat_fade.prototype.OnIntervalThink(self)
    if not IsServer() then
        return
    end
    local p = self:GetParent()
    local c = self:GetCaster()
    local ab = self:GetAbility()
    if isValidUnit(nil, p) and p:IsAlive() and isValidUnit(nil, c) then
        p:AddNewModifier(
            c,
            ab and not ab:IsNull() and ab or nil,
            "modifier_evo_stalkers_coat_veil",
            {duration = self.activeDur or 5}
        )
    end
    self:Destroy()
end
modifier_evo_stalkers_coat_fade = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_stalkers_coat_fade")},
    modifier_evo_stalkers_coat_fade
)
____exports.modifier_evo_stalkers_coat_fade = modifier_evo_stalkers_coat_fade
____exports.modifier_evo_stalkers_coat_veil = __TS__Class()
local modifier_evo_stalkers_coat_veil = ____exports.modifier_evo_stalkers_coat_veil
modifier_evo_stalkers_coat_veil.name = "modifier_evo_stalkers_coat_veil"
__TS__ClassExtends(modifier_evo_stalkers_coat_veil, BaseModifier)
function modifier_evo_stalkers_coat_veil.prototype.IsHidden(self)
    return false
end
function modifier_evo_stalkers_coat_veil.prototype.IsDebuff(self)
    return false
end
function modifier_evo_stalkers_coat_veil.prototype.IsPurgable(self)
    return true
end
function modifier_evo_stalkers_coat_veil.prototype.GetTexture(self)
    return "item_stalker_coat"
end
function modifier_evo_stalkers_coat_veil.prototype.GetEffectName(self)
    return "particles/items3_fx/glimmer_cape_mainglow.vpcf"
end
function modifier_evo_stalkers_coat_veil.prototype.GetEffectAttachType(self)
    return 1
end
function modifier_evo_stalkers_coat_veil.prototype.drainBarrier(self, amount)
    local drained = math.min(
        self.remaining,
        math.max(0, amount)
    )
    self.remaining = math.max(0, self.remaining - drained)
    self:SetStackCount(math.ceil(self.remaining))
    return drained
end
function modifier_evo_stalkers_coat_veil.prototype.OnCreated(self)
    local ab = self:GetAbility()
    self.activeMs = readVal(nil, ab, "active_movement_speed", 30)
    self.fadeDelay = readVal(nil, ab, "fade_delay", 0.4)
    local caster = self:GetCaster()
    self.maxBarrier = readVal(nil, ab, "barrier_block", 400) * (isValidUnit(nil, caster) and getItemPotencyMultiplier(nil, caster) or 1)
    self.remaining = self.maxBarrier
    self.revealUntil = 0
    self.invisible = true
    if not IsServer() or not isValidUnit(
        nil,
        self:GetParent()
    ) then
        return
    end
    self:SetStackCount(math.ceil(self.remaining))
    registerBarrier(
        nil,
        self:GetParent(),
        "evo_stalkers_coat",
        {
            kind = "universal",
            getRemaining = function() return self.remaining end,
            consume = function(____, amount) return self:drainBarrier(amount) end,
            destroy = function()
                self.remaining = 0
                self:SetStackCount(0)
            end
        }
    )
    self:StartIntervalThink(0.1)
end
function modifier_evo_stalkers_coat_veil.prototype.OnRefresh(self)
    self:OnCreated()
end
function modifier_evo_stalkers_coat_veil.prototype.OnDestroy(self)
    if IsServer() then
        unregisterBarrier(
            nil,
            self:GetParent(),
            "evo_stalkers_coat"
        )
    end
end
function modifier_evo_stalkers_coat_veil.prototype.OnIntervalThink(self)
    if IsServer() then
        self.invisible = GameRules:GetDOTATime(false, false) >= (self.revealUntil or 0)
    end
end
function modifier_evo_stalkers_coat_veil.prototype.CheckState(self)
    return self.invisible and ({[dotaModifierState(nil, "MODIFIER_STATE_INVISIBLE")] = true}) or ({})
end
function modifier_evo_stalkers_coat_veil.prototype.DeclareFunctions(self)
    return df(nil, {
        "MODIFIER_PROPERTY_MOVESPEED_BONUS_CONSTANT",
        "MODIFIER_PROPERTY_INVISIBILITY_LEVEL",
        "MODIFIER_PROPERTY_INCOMING_DAMAGE_CONSTANT",
        "MODIFIER_EVENT_ON_ATTACK",
        "MODIFIER_EVENT_ON_ABILITY_EXECUTED"
    })
end
function modifier_evo_stalkers_coat_veil.prototype.GetModifierMoveSpeedBonus_Constant(self)
    return self.activeMs or 30
end
function modifier_evo_stalkers_coat_veil.prototype.GetModifierInvisibilityLevel(self)
    return self.invisible and 1 or 0
end
function modifier_evo_stalkers_coat_veil.prototype.GetModifierIncomingDamageConstant(self, event)
    if IsClient() then
        return event.report_max and (self.maxBarrier or 400) or self:GetStackCount()
    end
    if not IsServer() or (self.remaining or 0) <= 0 or event.damage <= 0 then
        return 0
    end
    return -self:drainBarrier(math.ceil(event.damage))
end
function modifier_evo_stalkers_coat_veil.prototype.revealBriefly(self)
    self.revealUntil = GameRules:GetDOTATime(false, false) + (self.fadeDelay or 0.4)
    self.invisible = false
end
function modifier_evo_stalkers_coat_veil.prototype.OnAttack(self, params)
    if IsServer() and params.attacker == self:GetParent() then
        self:revealBriefly()
    end
end
function modifier_evo_stalkers_coat_veil.prototype.OnAbilityExecuted(self, params)
    if IsServer() and params.unit == self:GetParent() and (not params.ability or params.ability:GetAbilityName() ~= "item_evo_stalkers_coat") then
        self:revealBriefly()
    end
end
modifier_evo_stalkers_coat_veil = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_stalkers_coat_veil")},
    modifier_evo_stalkers_coat_veil
)
____exports.modifier_evo_stalkers_coat_veil = modifier_evo_stalkers_coat_veil
____exports.modifier_evo_stalkers_coat_instinct = __TS__Class()
local modifier_evo_stalkers_coat_instinct = ____exports.modifier_evo_stalkers_coat_instinct
modifier_evo_stalkers_coat_instinct.name = "modifier_evo_stalkers_coat_instinct"
__TS__ClassExtends(modifier_evo_stalkers_coat_instinct, T4MoveSpeedBuffBase)
function modifier_evo_stalkers_coat_instinct.prototype.msCfg(self)
    return {"kill_ms_pct", 20, 1}
end
function modifier_evo_stalkers_coat_instinct.prototype.IsDebuff(self)
    return false
end
function modifier_evo_stalkers_coat_instinct.prototype.GetTexture(self)
    return "item_stalker_coat"
end
modifier_evo_stalkers_coat_instinct = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_stalkers_coat_instinct")},
    modifier_evo_stalkers_coat_instinct
)
____exports.modifier_evo_stalkers_coat_instinct = modifier_evo_stalkers_coat_instinct
____exports.item_evo_renegra = __TS__Class()
local item_evo_renegra = ____exports.item_evo_renegra
item_evo_renegra.name = "item_evo_renegra"
__TS__ClassExtends(item_evo_renegra, BaseItem)
function item_evo_renegra.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_renegra_passive"
end
function item_evo_renegra.prototype.OnSpellStart(self)
    if not IsServer() then
        return
    end
    local caster = self:GetCaster()
    local target = self:GetCursorTarget()
    if not isValidUnit(nil, caster) or not isValidUnit(nil, target) then
        return
    end
    caster:EmitSound("DOTA_Item.RodOfAtos.Cast")
    ProjectileManager:CreateTrackingProjectile({
        Target = target,
        Source = caster,
        Ability = self,
        EffectName = "particles/items2_fx/rod_of_atos_attack.vpcf",
        iMoveSpeed = self:GetSpecialValueFor("projectile_speed"),
        bDodgeable = true,
        bProvidesVision = false
    })
end
function item_evo_renegra.prototype.OnProjectileHit(self, target, _location)
    if not IsServer() then
        return true
    end
    local caster = self:GetCaster()
    if not isValidUnit(nil, caster) or not isValidUnit(nil, target) or not target:IsAlive() or target:TriggerSpellAbsorb(self) then
        return true
    end
    target:EmitSound("DOTA_Item.RodOfAtos.Target")
    target:AddNewModifier(
        caster,
        self,
        "modifier_evo_renegra_root",
        {duration = self:GetSpecialValueFor("root_duration")}
    )
    target:AddNewModifier(
        caster,
        self,
        "modifier_evo_renegra_leash",
        {duration = self:GetSpecialValueFor("leash_duration")}
    )
    return true
end
item_evo_renegra = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_renegra")},
    item_evo_renegra
)
____exports.item_evo_renegra = item_evo_renegra
____exports.modifier_evo_renegra_passive = __TS__Class()
local modifier_evo_renegra_passive = ____exports.modifier_evo_renegra_passive
modifier_evo_renegra_passive.name = "modifier_evo_renegra_passive"
__TS__ClassExtends(modifier_evo_renegra_passive, T4PassiveBase)
function modifier_evo_renegra_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_renegra_passive.prototype.defs(self)
    return {
        bonus_health = 475,
        bonus_mana = 225,
        bonus_intellect = 18,
        bonus_strength = 6,
        bonus_agility = 6
    }
end
function modifier_evo_renegra_passive.prototype.DeclareFunctions(self)
    return df(nil, {
        "MODIFIER_PROPERTY_HEALTH_BONUS",
        "MODIFIER_PROPERTY_MANA_BONUS",
        "MODIFIER_PROPERTY_STATS_INTELLECT_BONUS",
        "MODIFIER_PROPERTY_STATS_STRENGTH_BONUS",
        "MODIFIER_PROPERTY_STATS_AGILITY_BONUS"
    })
end
modifier_evo_renegra_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_renegra_passive")},
    modifier_evo_renegra_passive
)
____exports.modifier_evo_renegra_passive = modifier_evo_renegra_passive
____exports.modifier_evo_renegra_root = __TS__Class()
local modifier_evo_renegra_root = ____exports.modifier_evo_renegra_root
modifier_evo_renegra_root.name = "modifier_evo_renegra_root"
__TS__ClassExtends(modifier_evo_renegra_root, T4StateDebuffBase)
function modifier_evo_renegra_root.prototype.IsPurgable(self)
    return true
end
function modifier_evo_renegra_root.prototype.GetEffectName(self)
    return "particles/items2_fx/rod_of_atos_debuff.vpcf"
end
function modifier_evo_renegra_root.prototype.CheckState(self)
    return {[dotaModifierState(nil, "MODIFIER_STATE_ROOTED")] = true}
end
modifier_evo_renegra_root = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_renegra_root")},
    modifier_evo_renegra_root
)
____exports.modifier_evo_renegra_root = modifier_evo_renegra_root
____exports.modifier_evo_renegra_leash = __TS__Class()
local modifier_evo_renegra_leash = ____exports.modifier_evo_renegra_leash
modifier_evo_renegra_leash.name = "modifier_evo_renegra_leash"
__TS__ClassExtends(modifier_evo_renegra_leash, T4StateDebuffBase)
function modifier_evo_renegra_leash.prototype.IsPurgable(self)
    return false
end
function modifier_evo_renegra_leash.prototype.IsPurgeException(self)
    return true
end
function modifier_evo_renegra_leash.prototype.GetEffectName(self)
    return "particles/items2_fx/rod_of_atos_debuff_sticky.vpcf"
end
function modifier_evo_renegra_leash.prototype.CheckState(self)
    return {[dotaModifierState(nil, "MODIFIER_STATE_TETHERED")] = true}
end
modifier_evo_renegra_leash = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_renegra_leash")},
    modifier_evo_renegra_leash
)
____exports.modifier_evo_renegra_leash = modifier_evo_renegra_leash
____exports.item_evo_bladedancer = __TS__Class()
local item_evo_bladedancer = ____exports.item_evo_bladedancer
item_evo_bladedancer.name = "item_evo_bladedancer"
__TS__ClassExtends(item_evo_bladedancer, BaseItem)
function item_evo_bladedancer.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_bladedancer_passive"
end
item_evo_bladedancer = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_bladedancer")},
    item_evo_bladedancer
)
____exports.item_evo_bladedancer = item_evo_bladedancer
____exports.modifier_evo_bladedancer_passive = __TS__Class()
local modifier_evo_bladedancer_passive = ____exports.modifier_evo_bladedancer_passive
modifier_evo_bladedancer_passive.name = "modifier_evo_bladedancer_passive"
__TS__ClassExtends(modifier_evo_bladedancer_passive, T4PassiveBase)
function modifier_evo_bladedancer_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_bladedancer_passive.prototype.defs(self)
    return {
        bonus_strength = 16,
        bonus_attack_speed = 65,
        bonus_damage = 24,
        status_resistance = 15,
        slow_resistance = 15,
        hp_regen_amp = 20,
        bleed_duration = 4
    }
end
function modifier_evo_bladedancer_passive.prototype.DeclareFunctions(self)
    return df(nil, {
        "MODIFIER_PROPERTY_STATS_STRENGTH_BONUS",
        "MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT",
        "MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE",
        "MODIFIER_PROPERTY_STATUS_RESISTANCE_STACKING",
        "MODIFIER_PROPERTY_SLOW_RESISTANCE_STACKING",
        "MODIFIER_PROPERTY_HP_REGEN_AMPLIFY_PERCENTAGE",
        "MODIFIER_PROPERTY_LIFESTEAL_AMPLIFY_PERCENTAGE",
        "MODIFIER_EVENT_ON_ATTACK_LANDED"
    })
end
function modifier_evo_bladedancer_passive.prototype.OnAttackLanded(self, params)
    if not IsServer() then
        return
    end
    local ab = self:GetAbility()
    if isPrimaryCopy(
        nil,
        self:GetParent(),
        ab
    ) and ab and not ab:IsNull() and isValidAttackHit(
        nil,
        self:GetParent(),
        params,
        true
    ) then
        params.target:AddNewModifier(
            self:GetParent(),
            ab,
            "modifier_evo_bladedancer_bleed",
            {duration = self:val("bleed_duration", 4)}
        )
    end
end
modifier_evo_bladedancer_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_bladedancer_passive")},
    modifier_evo_bladedancer_passive
)
____exports.modifier_evo_bladedancer_passive = modifier_evo_bladedancer_passive
____exports.modifier_evo_bladedancer_bleed = __TS__Class()
local modifier_evo_bladedancer_bleed = ____exports.modifier_evo_bladedancer_bleed
modifier_evo_bladedancer_bleed.name = "modifier_evo_bladedancer_bleed"
__TS__ClassExtends(modifier_evo_bladedancer_bleed, T4DotDebuffBase)
function modifier_evo_bladedancer_bleed.prototype.GetTexture(self)
    return "item_blaze_lance"
end
function modifier_evo_bladedancer_bleed.prototype.GetEffectName(self)
    return "particles/items2_fx/blood_grenade_debuff.vpcf"
end
function modifier_evo_bladedancer_bleed.prototype.loadDot(self, refresh)
    local ab = self:GetAbility()
    self.maxStacks = readVal(nil, ab, "bleed_max_stacks", 4)
    self.baseDps = readVal(nil, ab, "bleed_base_dps", 20)
    self.maxHpPct = readVal(nil, ab, "bleed_max_hp_pct", 0.5)
    self.tickInterval = readVal(nil, ab, "bleed_tick_interval", 0.5)
    if IsServer() then
        self:SetStackCount(refresh and math.min(
            self.maxStacks,
            self:GetStackCount() + 1
        ) or 1)
    end
end
function modifier_evo_bladedancer_bleed.prototype.dpsFor(self, p)
    return ((self.baseDps or 20) + p:GetMaxHealth() * ((self.maxHpPct or 0.5) / 100)) * math.max(
        1,
        self:GetStackCount()
    )
end
function modifier_evo_bladedancer_bleed.prototype.tickSpec(self, parent)
    return {
        self:dpsFor(parent) * (self.tickInterval or 0.5),
        1
    }
end
function modifier_evo_bladedancer_bleed.prototype.DeclareFunctions(self)
    return df(nil, {"MODIFIER_PROPERTY_TOOLTIP"})
end
function modifier_evo_bladedancer_bleed.prototype.OnTooltip(self)
    local p = self:GetParent()
    return p and not p:IsNull() and math.floor(self:dpsFor(p) + 0.5) or 0
end
modifier_evo_bladedancer_bleed = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_bladedancer_bleed")},
    modifier_evo_bladedancer_bleed
)
____exports.modifier_evo_bladedancer_bleed = modifier_evo_bladedancer_bleed
return ____exports
