local ____lualib = require("lualib_bundle")
local __TS__ArrayMap = ____lualib.__TS__ArrayMap
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local __TS__Class = ____lualib.__TS__Class
local __TS__ClassExtends = ____lualib.__TS__ClassExtends
local __TS__ObjectEntries = ____lualib.__TS__ObjectEntries
local __TS__DecorateLegacy = ____lualib.__TS__DecorateLegacy
local __TS__SparseArrayNew = ____lualib.__TS__SparseArrayNew
local __TS__SparseArrayPush = ____lualib.__TS__SparseArrayPush
local __TS__SparseArraySpread = ____lualib.__TS__SparseArraySpread
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["16"] = 1,["17"] = 1,["18"] = 1,["19"] = 1,["20"] = 1,["21"] = 1,["22"] = 1,["23"] = 2,["24"] = 2,["25"] = 3,["26"] = 3,["27"] = 3,["28"] = 5,["29"] = 6,["30"] = 6,["31"] = 6,["32"] = 6,["33"] = 6,["34"] = 6,["35"] = 7,["36"] = 9,["37"] = 9,["38"] = 9,["39"] = 9,["40"] = 9,["41"] = 9,["42"] = 9,["43"] = 9,["44"] = 9,["45"] = 12,["47"] = 13,["48"] = 19,["49"] = 20,["50"] = 20,["52"] = 21,["53"] = 22,["54"] = 19,["55"] = 25,["56"] = 26,["57"] = 26,["59"] = 27,["61"] = 28,["62"] = 28,["63"] = 29,["64"] = 30,["65"] = 30,["67"] = 28,["70"] = 32,["71"] = 25,["72"] = 35,["73"] = 36,["74"] = 35,["75"] = 39,["76"] = 40,["77"] = 41,["78"] = 41,["80"] = 42,["81"] = 42,["82"] = 42,["83"] = 42,["84"] = 42,["85"] = 42,["86"] = 44,["87"] = 44,["88"] = 44,["89"] = 42,["90"] = 42,["91"] = 46,["92"] = 39,["93"] = 49,["94"] = 50,["95"] = 51,["96"] = 52,["97"] = 53,["98"] = 54,["99"] = 55,["100"] = 56,["101"] = 57,["102"] = 58,["103"] = 59,["105"] = 61,["106"] = 62,["107"] = 63,["108"] = 64,["109"] = 65,["110"] = 65,["112"] = 66,["113"] = 67,["114"] = 68,["115"] = 69,["117"] = 71,["118"] = 72,["119"] = 73,["120"] = 74,["121"] = 75,["122"] = 76,["123"] = 76,["124"] = 76,["126"] = 77,["127"] = 78,["128"] = 78,["129"] = 78,["132"] = 80,["133"] = 81,["134"] = 81,["135"] = 81,["139"] = 84,["140"] = 84,["143"] = 86,["146"] = 87,["147"] = 88,["148"] = 89,["149"] = 90,["150"] = 91,["151"] = 92,["152"] = 92,["156"] = 94,["158"] = 49,["159"] = 97,["160"] = 98,["161"] = 99,["162"] = 100,["164"] = 101,["165"] = 101,["167"] = 102,["168"] = 102,["170"] = 103,["174"] = 105,["175"] = 106,["176"] = 107,["177"] = 108,["178"] = 108,["179"] = 108,["181"] = 109,["182"] = 109,["183"] = 110,["185"] = 111,["186"] = 111,["187"] = 112,["188"] = 113,["189"] = 114,["190"] = 114,["191"] = 114,["192"] = 114,["194"] = 111,["197"] = 109,["200"] = 117,["202"] = 119,["203"] = 120,["204"] = 120,["205"] = 121,["206"] = 121,["209"] = 123,["210"] = 123,["211"] = 123,["212"] = 123,["213"] = 123,["214"] = 124,["215"] = 97,["216"] = 127,["217"] = 127,["218"] = 127,["219"] = 129,["220"] = 129,["221"] = 129,["222"] = 130,["223"] = 130,["224"] = 130,["225"] = 131,["226"] = 131,["227"] = 131,["228"] = 132,["229"] = 132,["230"] = 132,["231"] = 133,["232"] = 133,["233"] = 133,["234"] = 133,["235"] = 134,["236"] = 134,["237"] = 134,["238"] = 134,["239"] = 135,["240"] = 135,["241"] = 136,["242"] = 137,["243"] = 138,["244"] = 139,["245"] = 139,["246"] = 139,["247"] = 139,["249"] = 136,["250"] = 141,["251"] = 141,["252"] = 141,["253"] = 142,["254"] = 142,["255"] = 142,["256"] = 143,["257"] = 143,["258"] = 143,["259"] = 144,["260"] = 144,["261"] = 144,["262"] = 145,["263"] = 145,["264"] = 145,["265"] = 146,["266"] = 146,["267"] = 146,["268"] = 147,["269"] = 147,["270"] = 147,["271"] = 148,["272"] = 148,["273"] = 148,["274"] = 149,["275"] = 149,["276"] = 149,["277"] = 152,["278"] = 152,["279"] = 152,["280"] = 153,["281"] = 153,["282"] = 153,["283"] = 153,["284"] = 153,["285"] = 153,["286"] = 153,["287"] = 153,["288"] = 153,["289"] = 154,["290"] = 154,["291"] = 154,["292"] = 155,["293"] = 155,["294"] = 155,["295"] = 156,["296"] = 156,["297"] = 156,["298"] = 157,["299"] = 157,["300"] = 157,["301"] = 158,["302"] = 158,["303"] = 158,["304"] = 159,["305"] = 159,["306"] = 159,["307"] = 162,["308"] = 163,["309"] = 162,["310"] = 163,["311"] = 164,["312"] = 164,["313"] = 164,["314"] = 166,["315"] = 167,["316"] = 167,["318"] = 168,["319"] = 169,["320"] = 170,["321"] = 170,["323"] = 171,["324"] = 172,["325"] = 173,["326"] = 173,["328"] = 174,["329"] = 166,["330"] = 177,["331"] = 177,["332"] = 177,["333"] = 179,["334"] = 180,["337"] = 181,["338"] = 182,["341"] = 183,["342"] = 184,["343"] = 185,["344"] = 186,["347"] = 188,["348"] = 189,["349"] = 190,["350"] = 191,["351"] = 192,["352"] = 194,["353"] = 195,["354"] = 196,["355"] = 197,["356"] = 198,["357"] = 198,["359"] = 200,["360"] = 200,["361"] = 200,["362"] = 200,["363"] = 200,["364"] = 200,["365"] = 200,["366"] = 201,["367"] = 202,["368"] = 203,["370"] = 205,["372"] = 207,["373"] = 208,["374"] = 210,["375"] = 211,["376"] = 211,["377"] = 211,["378"] = 212,["379"] = 213,["380"] = 213,["381"] = 213,["382"] = 213,["383"] = 214,["384"] = 215,["385"] = 216,["388"] = 219,["389"] = 211,["390"] = 211,["391"] = 211,["393"] = 179,["394"] = 163,["395"] = 162,["396"] = 163,["398"] = 163,["399"] = 225,["400"] = 226,["401"] = 225,["402"] = 226,["403"] = 227,["404"] = 227,["405"] = 227,["406"] = 228,["407"] = 229,["408"] = 229,["409"] = 229,["410"] = 229,["411"] = 229,["412"] = 229,["413"] = 229,["414"] = 229,["415"] = 228,["416"] = 231,["417"] = 232,["420"] = 233,["421"] = 234,["422"] = 235,["423"] = 235,["425"] = 236,["426"] = 236,["428"] = 231,["429"] = 238,["430"] = 238,["431"] = 238,["433"] = 238,["434"] = 239,["435"] = 240,["438"] = 241,["439"] = 242,["440"] = 243,["443"] = 244,["444"] = 245,["445"] = 245,["447"] = 239,["448"] = 247,["449"] = 248,["450"] = 248,["451"] = 248,["452"] = 248,["453"] = 248,["454"] = 248,["455"] = 248,["456"] = 248,["457"] = 247,["458"] = 226,["459"] = 225,["460"] = 226,["462"] = 226,["463"] = 252,["464"] = 253,["465"] = 252,["466"] = 253,["467"] = 254,["468"] = 254,["469"] = 254,["470"] = 254,["471"] = 254,["472"] = 254,["473"] = 254,["474"] = 254,["475"] = 254,["476"] = 255,["477"] = 255,["478"] = 255,["479"] = 255,["480"] = 255,["481"] = 255,["482"] = 256,["483"] = 256,["484"] = 256,["485"] = 257,["486"] = 257,["487"] = 257,["488"] = 253,["489"] = 252,["490"] = 253,["492"] = 253,["493"] = 260,["494"] = 261,["495"] = 260,["496"] = 261,["497"] = 263,["498"] = 263,["499"] = 263,["500"] = 263,["501"] = 263,["502"] = 263,["503"] = 263,["504"] = 263,["505"] = 264,["506"] = 264,["507"] = 264,["508"] = 264,["509"] = 264,["510"] = 264,["511"] = 264,["512"] = 264,["513"] = 265,["514"] = 266,["515"] = 265,["516"] = 268,["517"] = 268,["518"] = 268,["519"] = 269,["520"] = 270,["521"] = 271,["522"] = 269,["523"] = 273,["524"] = 273,["525"] = 273,["526"] = 274,["527"] = 274,["528"] = 274,["529"] = 261,["530"] = 260,["531"] = 261,["533"] = 261,["534"] = 277,["535"] = 278,["536"] = 277,["537"] = 278,["538"] = 278,["539"] = 277,["540"] = 278,["542"] = 278,["543"] = 280,["544"] = 281,["545"] = 280,["546"] = 281,["547"] = 282,["548"] = 282,["549"] = 282,["550"] = 281,["551"] = 280,["552"] = 281,["554"] = 281,["555"] = 285,["556"] = 286,["557"] = 285,["558"] = 286,["559"] = 287,["560"] = 287,["561"] = 287,["562"] = 288,["563"] = 288,["564"] = 288,["565"] = 289,["566"] = 290,["569"] = 291,["570"] = 292,["571"] = 293,["572"] = 294,["573"] = 295,["574"] = 296,["575"] = 297,["576"] = 297,["578"] = 298,["579"] = 299,["580"] = 300,["581"] = 300,["582"] = 300,["586"] = 303,["587"] = 303,["589"] = 289,["590"] = 305,["591"] = 306,["592"] = 306,["594"] = 307,["595"] = 308,["596"] = 309,["597"] = 309,["599"] = 310,["600"] = 310,["601"] = 310,["602"] = 310,["604"] = 311,["605"] = 312,["606"] = 313,["607"] = 305,["608"] = 315,["609"] = 315,["610"] = 315,["612"] = 315,["613"] = 316,["614"] = 317,["615"] = 316,["616"] = 319,["617"] = 319,["618"] = 319,["619"] = 320,["620"] = 321,["623"] = 322,["624"] = 323,["627"] = 324,["628"] = 325,["631"] = 326,["632"] = 327,["633"] = 328,["634"] = 328,["635"] = 328,["636"] = 328,["638"] = 329,["639"] = 329,["640"] = 330,["641"] = 331,["642"] = 332,["643"] = 333,["645"] = 329,["648"] = 336,["649"] = 336,["650"] = 336,["651"] = 336,["652"] = 336,["653"] = 336,["654"] = 336,["655"] = 337,["656"] = 338,["657"] = 339,["658"] = 339,["659"] = 339,["660"] = 339,["661"] = 339,["662"] = 340,["663"] = 341,["664"] = 342,["665"] = 342,["666"] = 342,["667"] = 342,["668"] = 342,["669"] = 343,["670"] = 344,["671"] = 345,["672"] = 345,["673"] = 345,["674"] = 345,["675"] = 345,["676"] = 346,["677"] = 347,["678"] = 347,["679"] = 347,["680"] = 347,["681"] = 347,["682"] = 347,["683"] = 320,["684"] = 286,["685"] = 285,["686"] = 286,["688"] = 286,["689"] = 351,["690"] = 352,["691"] = 351,["692"] = 352,["693"] = 353,["694"] = 353,["695"] = 353,["696"] = 354,["697"] = 355,["700"] = 356,["701"] = 357,["702"] = 357,["703"] = 357,["704"] = 357,["705"] = 357,["706"] = 357,["707"] = 357,["709"] = 354,["710"] = 352,["711"] = 351,["712"] = 352,["714"] = 352,["715"] = 361,["716"] = 362,["717"] = 361,["718"] = 362,["719"] = 363,["720"] = 363,["721"] = 363,["722"] = 364,["723"] = 365,["724"] = 365,["725"] = 365,["726"] = 365,["727"] = 365,["728"] = 365,["729"] = 365,["730"] = 365,["731"] = 365,["732"] = 365,["733"] = 365,["734"] = 364,["735"] = 367,["736"] = 368,["739"] = 369,["740"] = 370,["741"] = 371,["742"] = 371,["743"] = 371,["744"] = 371,["745"] = 371,["746"] = 371,["748"] = 373,["749"] = 373,["751"] = 367,["752"] = 375,["753"] = 375,["754"] = 375,["756"] = 375,["757"] = 376,["758"] = 377,["761"] = 378,["762"] = 379,["765"] = 381,["768"] = 382,["772"] = 383,["774"] = 380,["775"] = 380,["776"] = 380,["777"] = 380,["778"] = 385,["779"] = 385,["781"] = 376,["782"] = 387,["783"] = 388,["784"] = 388,["785"] = 388,["786"] = 388,["787"] = 388,["788"] = 388,["789"] = 388,["790"] = 388,["791"] = 387,["792"] = 390,["793"] = 391,["794"] = 391,["796"] = 392,["797"] = 393,["798"] = 393,["799"] = 393,["800"] = 393,["801"] = 393,["802"] = 393,["804"] = 394,["805"] = 394,["807"] = 395,["808"] = 390,["809"] = 397,["810"] = 398,["811"] = 398,["812"] = 398,["813"] = 398,["816"] = 399,["817"] = 400,["818"] = 401,["821"] = 402,["824"] = 403,["825"] = 404,["826"] = 404,["827"] = 404,["828"] = 404,["829"] = 404,["830"] = 404,["831"] = 404,["832"] = 404,["834"] = 397,["835"] = 362,["836"] = 361,["837"] = 362,["839"] = 362,["840"] = 408,["841"] = 409,["842"] = 408,["843"] = 409,["844"] = 412,["845"] = 412,["846"] = 412,["847"] = 412,["848"] = 412,["849"] = 412,["850"] = 412,["851"] = 412,["852"] = 412,["853"] = 413,["854"] = 413,["855"] = 413,["856"] = 414,["857"] = 414,["858"] = 414,["859"] = 415,["860"] = 415,["861"] = 415,["862"] = 416,["863"] = 416,["864"] = 416,["865"] = 417,["866"] = 417,["867"] = 417,["868"] = 418,["869"] = 419,["870"] = 419,["871"] = 419,["872"] = 419,["873"] = 419,["874"] = 419,["875"] = 420,["876"] = 421,["877"] = 421,["878"] = 421,["879"] = 421,["880"] = 421,["882"] = 418,["883"] = 423,["884"] = 423,["885"] = 423,["886"] = 423,["887"] = 423,["888"] = 423,["889"] = 423,["890"] = 423,["891"] = 423,["892"] = 424,["893"] = 424,["894"] = 424,["895"] = 424,["896"] = 424,["897"] = 424,["899"] = 424,["900"] = 425,["901"] = 425,["902"] = 425,["903"] = 426,["904"] = 427,["905"] = 427,["906"] = 427,["907"] = 427,["910"] = 428,["911"] = 429,["914"] = 430,["915"] = 431,["918"] = 432,["919"] = 432,["920"] = 432,["921"] = 432,["922"] = 432,["923"] = 432,["924"] = 432,["925"] = 433,["926"] = 434,["927"] = 435,["928"] = 436,["930"] = 426,["931"] = 409,["932"] = 408,["933"] = 409,["935"] = 409});
local ____exports = {}
local ____dota_ts_adapter = require("lib.dota_ts_adapter")
local BaseItem = ____dota_ts_adapter.BaseItem
local BaseModifier = ____dota_ts_adapter.BaseModifier
local dotaModifierFunction = ____dota_ts_adapter.dotaModifierFunction
local dotaModifierState = ____dota_ts_adapter.dotaModifierState
local registerItem = ____dota_ts_adapter.registerItem
local registerModifier = ____dota_ts_adapter.registerModifier
local ____unit_helpers = require("lib.unit_helpers")
local focusPlayerCamera = ____unit_helpers.focusPlayerCamera
local ____item_helpers = require("items.item_helpers")
local EvoItemStateStore = ____item_helpers.EvoItemStateStore
local isValidUnit = ____item_helpers.isValidUnit
local SCRIPT_PATH = "items/t5/evo_t5_signature_def_a"
local function df(____, names)
    return __TS__ArrayMap(
        names,
        function(____, n) return dotaModifierFunction(nil, n) end
    )
end
local catCooldownEndByPlayer = __TS__New(Map)
for ____, modName in ipairs({
    "modifier_evo_grand_cross_passive",
    "modifier_evo_grand_cross_recharge",
    "modifier_evo_grand_cross_avatar",
    "modifier_evo_grand_cross_residual",
    "modifier_evo_cat_figure_passive",
    "modifier_evo_reflect_shield_passive",
    "modifier_evo_reflect_shield_active"
}) do
    LinkLuaModifier(modName, SCRIPT_PATH, 0)
end
LinkLuaModifier("modifier_evo_no_crit", "items/weapons/evo_simple_weapons", 0)
local function readSpecial(self, ab, key, fallback)
    if not ab or ab:IsNull() then
        return fallback
    end
    local val = ab:GetSpecialValueFor(key)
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
            local s = unit:GetItemInSlot(slot)
            if s and not s:IsNull() and IsValidEntity(s) and s:GetAbilityName() == itemName then
                return s == item
            end
            slot = slot + 1
        end
    end
    return false
end
local function isValidReflectAttacker(self, parent, attacker)
    return isValidUnit(nil, attacker) and attacker ~= parent and attacker:GetTeamNumber() ~= parent:GetTeamNumber() and attacker:IsAlive() and not attacker:IsBuilding() and not attacker:IsOther()
end
local function applyReflectedDamage(self, parent, ab, event, amount)
    local attacker = event.attacker
    if not isValidReflectAttacker(nil, parent, attacker) or amount <= 0 then
        return nil
    end
    ApplyDamage({
        victim = attacker,
        attacker = parent,
        ability = ab and not ab:IsNull() and ab or nil,
        damage = amount,
        damage_type = event.damage_type,
        damage_flags = bit.bor(
            bit.bor(16, 1024),
            4096
        )
    })
    return attacker
end
local function syncGrandCrossCharges(self, caster, item)
    local maxCharges = readSpecial(nil, item, "max_charges", 2)
    local restoreTime = readSpecial(nil, item, "charge_restore_time", 70)
    local internalCd = readSpecial(nil, item, "internal_cooldown", 4.4)
    if not item.__gcInitialized then
        item.__gcInitialized = true
        item.__gcCharges = maxCharges
        item.__gcFullReady = true
        item.__gcRechargeEnd = 0
        item.__gcLastCastAt = -999
        item:SetCurrentCharges(maxCharges)
    end
    local now = GameRules:GetDOTATime(false, true)
    local charges = item.__gcCharges or maxCharges
    local rechargeEnd = item.__gcRechargeEnd or 0
    if charges < maxCharges then
        if rechargeEnd <= 0 then
            rechargeEnd = now + restoreTime
        end
        while charges < maxCharges and now >= rechargeEnd do
            charges = charges + 1
            item.__gcFullReady = true
            rechargeEnd = charges < maxCharges and rechargeEnd + restoreTime or 0
        end
        item.__gcCharges = charges
        item.__gcRechargeEnd = rechargeEnd
        local elapsed = now - (item.__gcLastCastAt or -999)
        if charges == 0 and rechargeEnd > now then
            local remCd = math.max(0.1, rechargeEnd - now)
            if item:GetCooldownTimeRemaining() < remCd - 0.5 then
                item:EndCooldown()
                item:StartCooldown(remCd)
            end
        elseif charges > 0 then
            if elapsed >= internalCd then
                if item:GetCooldownTimeRemaining() > 0 then
                    item:EndCooldown()
                end
            else
                local remIcd = math.max(0.05, internalCd - elapsed)
                if item:GetCooldownTimeRemaining() < remIcd - 0.1 or item:GetCooldownTimeRemaining() > internalCd then
                    item:EndCooldown()
                    item:StartCooldown(remIcd)
                end
            end
        end
        if item:GetCurrentCharges() ~= charges then
            item:SetCurrentCharges(charges)
        end
    end
    if not isPrimaryItemCopy(nil, caster, item) then
        return
    end
    if charges < maxCharges and rechargeEnd > now then
        local rem = math.max(0.1, rechargeEnd - now)
        local cur = caster:FindModifierByName("modifier_evo_grand_cross_recharge")
        if not cur or cur:IsNull() or math.abs(cur:GetRemainingTime() - rem) > 0.6 or cur:GetStackCount() ~= charges then
            local mod = caster:AddNewModifier(caster, item, "modifier_evo_grand_cross_recharge", {duration = rem})
            if mod and not mod:IsNull() then
                mod:SetStackCount(charges)
            end
        end
    else
        caster:RemoveModifierByName("modifier_evo_grand_cross_recharge")
    end
end
local function resolveHomeFountainPos(self, unit)
    local fountains = {}
    local team = unit:GetTeamNumber()
    for ____, ent in ipairs(Entities:FindAllByClassname("ent_dota_fountain")) do
        do
            if not ent or ent:IsNull() or not IsValidEntity(ent) or not ent:IsBaseNPC() then
                goto __continue34
            end
            if ent:GetTeamNumber() == team then
                return ent:GetAbsOrigin()
            end
            fountains[#fountains + 1] = ent
        end
        ::__continue34::
    end
    if #fountains > 0 then
        local chosen = fountains
        if #fountains > 2 then
            local bestA = fountains[1]
            local bestB = fountains[2]
            local maxDistSq = -1
            do
                local i = 0
                while i < #fountains do
                    local a = fountains[i + 1]:GetAbsOrigin()
                    do
                        local j = i + 1
                        while j < #fountains do
                            local b = fountains[j + 1]:GetAbsOrigin()
                            local dSq = (a.x - b.x) * (a.x - b.x) + (a.y - b.y) * (a.y - b.y)
                            if dSq > maxDistSq then
                                maxDistSq = dSq
                                bestA = fountains[i + 1]
                                bestB = fountains[j + 1]
                            end
                            j = j + 1
                        end
                    end
                    i = i + 1
                end
            end
            chosen = {bestA, bestB}
        end
        local net = CustomNetTables:GetTableValue("match_state", "fountains")
        local ____opt_0 = net and net[tostring(unit:GetPlayerOwnerID())]
        local idx = ____opt_0 and ____opt_0.base_index
        if idx ~= nil and chosen[idx + 1] then
            return chosen[idx + 1]:GetAbsOrigin()
        end
    end
    local nearest = Entities:FindByClassnameNearest(
        "ent_dota_fountain",
        unit:GetAbsOrigin(),
        50000
    )
    return nearest and not nearest:IsNull() and IsValidEntity(nearest) and nearest:GetAbsOrigin() or Vector(0, 0, 128)
end
local EvoDefPassiveBase = __TS__Class()
EvoDefPassiveBase.name = "EvoDefPassiveBase"
__TS__ClassExtends(EvoDefPassiveBase, BaseModifier)
function EvoDefPassiveBase.prototype.getDefaults(self)
    return {}
end
function EvoDefPassiveBase.prototype.IsPurgable(self)
    return false
end
function EvoDefPassiveBase.prototype.RemoveOnDeath(self)
    return false
end
function EvoDefPassiveBase.prototype.GetAttributes(self)
    return 2
end
function EvoDefPassiveBase.prototype.OnCreated(self)
    self:loadSpecs()
    self:onServerSync(true)
end
function EvoDefPassiveBase.prototype.OnRefresh(self)
    self:loadSpecs()
    self:onServerSync(false)
end
function EvoDefPassiveBase.prototype.onServerSync(self, _first)
end
function EvoDefPassiveBase.prototype.loadSpecs(self)
    self.v = {}
    local ab = self:GetAbility()
    for ____, ____value in ipairs(__TS__ObjectEntries(self:getDefaults())) do
        local k = ____value[1]
        local d = ____value[2]
        self.v[k] = readSpecial(nil, ab, k, d)
    end
end
function EvoDefPassiveBase.prototype.val(self, key, fallback)
    return self.v and self.v[key] ~= nil and self.v[key] or fallback
end
function EvoDefPassiveBase.prototype.GetModifierBonusStats_Strength(self)
    return self:val("bonus_strength", 0)
end
function EvoDefPassiveBase.prototype.GetModifierBonusStats_Agility(self)
    return self:val("bonus_agility", 0)
end
function EvoDefPassiveBase.prototype.GetModifierBonusStats_Intellect(self)
    return self:val("bonus_intellect", 0)
end
function EvoDefPassiveBase.prototype.GetModifierPreAttack_BonusDamage(self)
    return self:val("bonus_damage", 0)
end
function EvoDefPassiveBase.prototype.GetModifierHealthBonus(self)
    return self:val("bonus_health", 0)
end
function EvoDefPassiveBase.prototype.GetModifierConstantHealthRegen(self)
    return self:val("bonus_health_regen", 0)
end
function EvoDefPassiveBase.prototype.GetModifierPhysicalArmorBonus(self)
    return self:val("bonus_armor", 0)
end
function EvoDefPassiveBase.prototype.GetModifierSlowResistance_Stacking(self)
    return self:val("slow_resistance", 0)
end
local EvoGrandCrossBuffBase = __TS__Class()
EvoGrandCrossBuffBase.name = "EvoGrandCrossBuffBase"
__TS__ClassExtends(EvoGrandCrossBuffBase, BaseModifier)
function EvoGrandCrossBuffBase.prototype.IsHidden(self)
    return false
end
function EvoGrandCrossBuffBase.prototype.IsDebuff(self)
    return false
end
function EvoGrandCrossBuffBase.prototype.IsPurgable(self)
    return false
end
function EvoGrandCrossBuffBase.prototype.GetTexture(self)
    return "item_grand_cross"
end
function EvoGrandCrossBuffBase.prototype.GetEffectName(self)
    return "particles/items_fx/black_king_bar_avatar.vpcf"
end
function EvoGrandCrossBuffBase.prototype.GetEffectAttachType(self)
    return 1
end
function EvoGrandCrossBuffBase.prototype.GetStatusEffectName(self)
    return "particles/status_fx/status_effect_avatar.vpcf"
end
function EvoGrandCrossBuffBase.prototype.StatusEffectPriority(self)
    return 2
end
function EvoGrandCrossBuffBase.prototype.CheckState(self)
    return {[dotaModifierState(nil, "MODIFIER_STATE_DEBUFF_IMMUNE")] = true}
end
____exports.item_evo_grand_cross = __TS__Class()
local item_evo_grand_cross = ____exports.item_evo_grand_cross
item_evo_grand_cross.name = "item_evo_grand_cross"
__TS__ClassExtends(item_evo_grand_cross, BaseItem)
function item_evo_grand_cross.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_grand_cross_passive"
end
function item_evo_grand_cross.prototype.CastFilterResult(self)
    if not IsServer() then
        return self:GetCurrentCharges() <= 0 and 23 or 0
    end
    local caster = self:GetCaster()
    local item = self
    if isValidUnit(nil, caster) then
        syncGrandCrossCharges(nil, caster, item)
    end
    local now = GameRules:GetDOTATime(false, true)
    local icd = readSpecial(nil, self, "internal_cooldown", 4.4)
    if (item.__gcCharges or self:GetCurrentCharges()) <= 0 or now - (item.__gcLastCastAt or -999) < icd then
        return 23
    end
    return 0
end
function item_evo_grand_cross.prototype.GetCustomCastError(self)
    return "#dota_hud_error_no_charges"
end
function item_evo_grand_cross.prototype.OnSpellStart(self)
    if not IsServer() then
        return
    end
    local caster = self:GetCaster()
    if not isValidUnit(nil, caster) then
        return
    end
    local item = self
    syncGrandCrossCharges(nil, caster, item)
    local charges = item.__gcCharges or item:GetCurrentCharges()
    if charges <= 0 then
        return
    end
    local useFull = item.__gcFullReady ~= false
    local now = GameRules:GetDOTATime(false, true)
    local restoreTime = readSpecial(nil, self, "charge_restore_time", 70)
    local internalCd = readSpecial(nil, self, "internal_cooldown", 4.4)
    local duration = readSpecial(nil, self, "active_duration", 4.5)
    item.__gcCharges = charges - 1
    item:SetCurrentCharges(item.__gcCharges)
    item.__gcFullReady = false
    item.__gcLastCastAt = now
    if (item.__gcRechargeEnd or 0) <= now then
        item.__gcRechargeEnd = now + restoreTime
    end
    caster:Purge(
        false,
        true,
        false,
        false,
        false
    )
    if useFull then
        caster:RemoveModifierByName("modifier_evo_grand_cross_residual")
        caster:AddNewModifier(caster, self, "modifier_evo_grand_cross_avatar", {duration = duration})
    else
        caster:AddNewModifier(caster, self, "modifier_evo_grand_cross_residual", {duration = duration})
    end
    caster:EmitSound("DOTA_Item.BlackKingBar.Activate")
    syncGrandCrossCharges(nil, caster, item)
    if item.__gcCharges == 0 then
        GameRules:GetGameModeEntity():SetContextThink(
            DoUniqueString("EvoGrandCrossCd"),
            function()
                if item and not item:IsNull() and IsValidEntity(item) and (item.__gcCharges or 0) == 0 then
                    local rem = math.max(
                        internalCd,
                        (item.__gcRechargeEnd or 0) - GameRules:GetDOTATime(false, true)
                    )
                    if rem > 0 and item:GetCooldownTimeRemaining() < rem - 0.1 then
                        item:EndCooldown()
                        item:StartCooldown(rem)
                    end
                end
                return nil
            end,
            0.03
        )
    end
end
item_evo_grand_cross = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_grand_cross")},
    item_evo_grand_cross
)
____exports.item_evo_grand_cross = item_evo_grand_cross
____exports.modifier_evo_grand_cross_passive = __TS__Class()
local modifier_evo_grand_cross_passive = ____exports.modifier_evo_grand_cross_passive
modifier_evo_grand_cross_passive.name = "modifier_evo_grand_cross_passive"
__TS__ClassExtends(modifier_evo_grand_cross_passive, EvoDefPassiveBase)
function modifier_evo_grand_cross_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_grand_cross_passive.prototype.getDefaults(self)
    return {
        bonus_strength = 16,
        bonus_agility = 6,
        bonus_intellect = 6,
        bonus_damage = 30,
        bonus_health = 250,
        slow_resistance = 20
    }
end
function modifier_evo_grand_cross_passive.prototype.onServerSync(self, first)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if isValidUnit(nil, parent) and ab and not ab:IsNull() then
        syncGrandCrossCharges(nil, parent, ab)
    end
    if first then
        self:StartIntervalThink(0.25)
    end
end
function modifier_evo_grand_cross_passive.prototype.OnIntervalThink(self)
    if IsServer() then
        self:onServerSync(false)
    end
end
function modifier_evo_grand_cross_passive.prototype.OnDestroy(self)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) then
        return
    end
    local cur = parent:FindModifierByName("modifier_evo_grand_cross_recharge")
    if cur and not cur:IsNull() and (not ab or ab:IsNull() or cur:GetAbility() == ab) then
        cur:Destroy()
    end
end
function modifier_evo_grand_cross_passive.prototype.DeclareFunctions(self)
    return df(nil, {
        "MODIFIER_PROPERTY_STATS_STRENGTH_BONUS",
        "MODIFIER_PROPERTY_STATS_AGILITY_BONUS",
        "MODIFIER_PROPERTY_STATS_INTELLECT_BONUS",
        "MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE",
        "MODIFIER_PROPERTY_HEALTH_BONUS",
        "MODIFIER_PROPERTY_SLOW_RESISTANCE_STACKING"
    })
end
modifier_evo_grand_cross_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_grand_cross_passive")},
    modifier_evo_grand_cross_passive
)
____exports.modifier_evo_grand_cross_passive = modifier_evo_grand_cross_passive
____exports.modifier_evo_grand_cross_recharge = __TS__Class()
local modifier_evo_grand_cross_recharge = ____exports.modifier_evo_grand_cross_recharge
modifier_evo_grand_cross_recharge.name = "modifier_evo_grand_cross_recharge"
__TS__ClassExtends(modifier_evo_grand_cross_recharge, BaseModifier)
function modifier_evo_grand_cross_recharge.prototype.IsHidden(self)
    return false
end
function modifier_evo_grand_cross_recharge.prototype.IsDebuff(self)
    return false
end
function modifier_evo_grand_cross_recharge.prototype.IsPurgable(self)
    return false
end
function modifier_evo_grand_cross_recharge.prototype.RemoveOnDeath(self)
    return false
end
function modifier_evo_grand_cross_recharge.prototype.GetTexture(self)
    return "item_grand_cross"
end
function modifier_evo_grand_cross_recharge.prototype.DeclareFunctions(self)
    return df(nil, {"MODIFIER_PROPERTY_TOOLTIP"})
end
function modifier_evo_grand_cross_recharge.prototype.OnTooltip(self)
    return self:GetStackCount()
end
modifier_evo_grand_cross_recharge = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_grand_cross_recharge")},
    modifier_evo_grand_cross_recharge
)
____exports.modifier_evo_grand_cross_recharge = modifier_evo_grand_cross_recharge
____exports.modifier_evo_grand_cross_avatar = __TS__Class()
local modifier_evo_grand_cross_avatar = ____exports.modifier_evo_grand_cross_avatar
modifier_evo_grand_cross_avatar.name = "modifier_evo_grand_cross_avatar"
__TS__ClassExtends(modifier_evo_grand_cross_avatar, EvoGrandCrossBuffBase)
function modifier_evo_grand_cross_avatar.prototype.OnCreated(self)
    self.activeMr = readSpecial(
        nil,
        self:GetAbility(),
        "active_magic_resist",
        60
    )
end
function modifier_evo_grand_cross_avatar.prototype.OnRefresh(self)
    self.activeMr = readSpecial(
        nil,
        self:GetAbility(),
        "active_magic_resist",
        60
    )
end
function modifier_evo_grand_cross_avatar.prototype.DeclareFunctions(self)
    return df(nil, {"MODIFIER_PROPERTY_MAGICAL_RESISTANCE_BONUS", "MODIFIER_PROPERTY_ABSOLUTE_NO_DAMAGE_PURE", "MODIFIER_PROPERTY_ABSOLUTE_NO_DAMAGE_PHYSICAL", "MODIFIER_PROPERTY_ABSOLUTE_NO_DAMAGE_MAGICAL"})
end
function modifier_evo_grand_cross_avatar.prototype.GetModifierMagicalResistanceBonus(self)
    return self.activeMr or 60
end
function modifier_evo_grand_cross_avatar.prototype.GetAbsoluteNoDamagePure(self, event)
    local f = event.damage_flags or 0
    return bit.band(f, 32) ~= 0 and bit.band(f, 16) == 0 and 0 or 1
end
function modifier_evo_grand_cross_avatar.prototype.GetAbsoluteNoDamagePhysical(self, event)
    return bit.band(event.damage_flags or 0, 16) ~= 0 and 1 or 0
end
function modifier_evo_grand_cross_avatar.prototype.GetAbsoluteNoDamageMagical(self, event)
    return bit.band(event.damage_flags or 0, 16) ~= 0 and 1 or 0
end
modifier_evo_grand_cross_avatar = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_grand_cross_avatar")},
    modifier_evo_grand_cross_avatar
)
____exports.modifier_evo_grand_cross_avatar = modifier_evo_grand_cross_avatar
____exports.modifier_evo_grand_cross_residual = __TS__Class()
local modifier_evo_grand_cross_residual = ____exports.modifier_evo_grand_cross_residual
modifier_evo_grand_cross_residual.name = "modifier_evo_grand_cross_residual"
__TS__ClassExtends(modifier_evo_grand_cross_residual, EvoGrandCrossBuffBase)
modifier_evo_grand_cross_residual = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_grand_cross_residual")},
    modifier_evo_grand_cross_residual
)
____exports.modifier_evo_grand_cross_residual = modifier_evo_grand_cross_residual
____exports.item_evo_cat_figure_of_resistance = __TS__Class()
local item_evo_cat_figure_of_resistance = ____exports.item_evo_cat_figure_of_resistance
item_evo_cat_figure_of_resistance.name = "item_evo_cat_figure_of_resistance"
__TS__ClassExtends(item_evo_cat_figure_of_resistance, BaseItem)
function item_evo_cat_figure_of_resistance.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_cat_figure_passive"
end
item_evo_cat_figure_of_resistance = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_cat_figure_of_resistance")},
    item_evo_cat_figure_of_resistance
)
____exports.item_evo_cat_figure_of_resistance = item_evo_cat_figure_of_resistance
____exports.modifier_evo_cat_figure_passive = __TS__Class()
local modifier_evo_cat_figure_passive = ____exports.modifier_evo_cat_figure_passive
modifier_evo_cat_figure_passive.name = "modifier_evo_cat_figure_passive"
__TS__ClassExtends(modifier_evo_cat_figure_passive, EvoDefPassiveBase)
function modifier_evo_cat_figure_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_cat_figure_passive.prototype.getDefaults(self)
    return {bonus_strength = 12, bonus_armor = 5, save_cooldown = 320}
end
function modifier_evo_cat_figure_passive.prototype.onServerSync(self, first)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if isValidUnit(nil, parent) and ab and not ab:IsNull() and not parent:IsIllusion() and parent:IsRealHero() then
        local pid = parent:GetPlayerOwnerID()
        if PlayerResource:IsValidPlayerID(pid) then
            local rem = EvoItemStateStore:getCatFigureRemainingCharges(pid)
            if ab:GetCurrentCharges() ~= rem then
                ab:SetCurrentCharges(rem)
            end
            local cdEnd = catCooldownEndByPlayer:get(pid) or 0
            local now = GameRules:GetDOTATime(false, true)
            if cdEnd > now and ab:GetCooldownTimeRemaining() < cdEnd - now - 0.5 then
                ab:EndCooldown()
                ab:StartCooldown(cdEnd - now)
            end
        end
    end
    if first then
        self:StartIntervalThink(0.5)
    end
end
function modifier_evo_cat_figure_passive.prototype.isSaveReady(self)
    if not IsServer() then
        return false
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or not ab or ab:IsNull() or parent:IsIllusion() or not parent:IsRealHero() or not parent:IsAlive() then
        return false
    end
    local ____opt_6 = GameRules.EvoAddon
    local ____opt_4 = ____opt_6 and ____opt_6.duelManager
    if ____opt_4 and ____opt_4:isActiveDuelist(parent) or not isPrimaryItemCopy(nil, parent, ab) or not ab:IsCooldownReady() then
        return false
    end
    local pid = parent:GetPlayerOwnerID()
    local now = GameRules:GetDOTATime(false, true)
    return PlayerResource:IsValidPlayerID(pid) and (catCooldownEndByPlayer:get(pid) or 0) <= now and EvoItemStateStore:getCatFigureRemainingCharges(pid) > 0
end
function modifier_evo_cat_figure_passive.prototype.OnIntervalThink(self)
    if IsServer() then
        self:onServerSync(false)
    end
end
function modifier_evo_cat_figure_passive.prototype.DeclareFunctions(self)
    return df(nil, {"MODIFIER_PROPERTY_STATS_STRENGTH_BONUS", "MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS", "MODIFIER_PROPERTY_MIN_HEALTH", "MODIFIER_EVENT_ON_TAKEDAMAGE"})
end
function modifier_evo_cat_figure_passive.prototype.GetMinHealth(self)
    return IsServer() and self:isSaveReady() and 1 or 0
end
function modifier_evo_cat_figure_passive.prototype.OnTakeDamage(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not self:isSaveReady() or event.unit ~= parent or event.damage <= 0 or parent:GetHealth() > 1 then
        return
    end
    local pid = parent:GetPlayerOwnerID()
    if not PlayerResource:IsValidPlayerID(pid) or not EvoItemStateStore:consumeCatFigureCharge(pid) then
        return
    end
    local rem = EvoItemStateStore:getCatFigureRemainingCharges(pid)
    local cd = self:val("save_cooldown", 320)
    catCooldownEndByPlayer:set(
        pid,
        GameRules:GetDOTATime(false, true) + cd
    )
    do
        local slot = 0
        while slot <= 14 do
            local item = parent:GetItemInSlot(slot)
            if item and not item:IsNull() and IsValidEntity(item) and item:GetAbilityName() == "item_evo_cat_figure_of_resistance" then
                item:SetCurrentCharges(rem)
                item:StartCooldown(cd)
            end
            slot = slot + 1
        end
    end
    parent:Purge(
        false,
        true,
        false,
        false,
        false
    )
    ProjectileManager:ProjectileDodge(parent)
    local startFx = ParticleManager:CreateParticle("particles/items_fx/blink_dagger_start.vpcf", 8, nil)
    ParticleManager:SetParticleControl(
        startFx,
        0,
        parent:GetAbsOrigin()
    )
    ParticleManager:ReleaseParticleIndex(startFx)
    parent:EmitSound("DOTA_Item.BlinkDagger.Activate")
    FindClearSpaceForUnit(
        parent,
        resolveHomeFountainPos(nil, parent),
        true
    )
    parent:Stop()
    local endFx = ParticleManager:CreateParticle("particles/items_fx/blink_dagger_end.vpcf", 8, nil)
    ParticleManager:SetParticleControl(
        endFx,
        0,
        parent:GetAbsOrigin()
    )
    ParticleManager:ReleaseParticleIndex(endFx)
    focusPlayerCamera(
        nil,
        pid,
        parent,
        parent:GetAbsOrigin()
    )
end
modifier_evo_cat_figure_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_cat_figure_passive")},
    modifier_evo_cat_figure_passive
)
____exports.modifier_evo_cat_figure_passive = modifier_evo_cat_figure_passive
____exports.item_evo_reflect_shield = __TS__Class()
local item_evo_reflect_shield = ____exports.item_evo_reflect_shield
item_evo_reflect_shield.name = "item_evo_reflect_shield"
__TS__ClassExtends(item_evo_reflect_shield, BaseItem)
function item_evo_reflect_shield.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_reflect_shield_passive"
end
function item_evo_reflect_shield.prototype.OnSpellStart(self)
    if not IsServer() then
        return
    end
    local caster = self:GetCaster()
    if isValidUnit(nil, caster) then
        caster:AddNewModifier(
            caster,
            self,
            "modifier_evo_reflect_shield_active",
            {duration = readSpecial(nil, self, "active_duration", 5.5)}
        )
    end
end
item_evo_reflect_shield = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_reflect_shield")},
    item_evo_reflect_shield
)
____exports.item_evo_reflect_shield = item_evo_reflect_shield
____exports.modifier_evo_reflect_shield_passive = __TS__Class()
local modifier_evo_reflect_shield_passive = ____exports.modifier_evo_reflect_shield_passive
modifier_evo_reflect_shield_passive.name = "modifier_evo_reflect_shield_passive"
__TS__ClassExtends(modifier_evo_reflect_shield_passive, EvoDefPassiveBase)
function modifier_evo_reflect_shield_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_reflect_shield_passive.prototype.getDefaults(self)
    return {
        bonus_health = 350,
        bonus_health_regen = 8,
        bonus_armor = 22,
        bonus_damage = 20,
        block_chance = 75,
        block_damage_melee = 90,
        block_damage_ranged = 45,
        passive_reflect_flat = 20,
        passive_reflect_pct = 20
    }
end
function modifier_evo_reflect_shield_passive.prototype.onServerSync(self, first)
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
    if first then
        self:StartIntervalThink(0.25)
    end
end
function modifier_evo_reflect_shield_passive.prototype.OnIntervalThink(self)
    if IsServer() then
        self:onServerSync(false)
    end
end
function modifier_evo_reflect_shield_passive.prototype.OnDestroy(self)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) then
        return
    end
    local ____array_8 = __TS__SparseArrayNew(unpack(parent:FindAllModifiersByName("modifier_evo_armor_plate")))
    __TS__SparseArrayPush(
        ____array_8,
        unpack(parent:FindAllModifiersByName("modifier_evo_advanced_armor_plate"))
    )
    __TS__SparseArrayPush(
        ____array_8,
        unpack(parent:FindAllModifiersByName("modifier_evo_reflect_shield_passive"))
    )
    local remaining = __TS__ArrayFilter(
        {__TS__SparseArraySpread(____array_8)},
        function(____, mod) return mod ~= self end
    )
    if #remaining == 0 then
        parent:RemoveModifierByName("modifier_evo_no_crit")
    end
end
function modifier_evo_reflect_shield_passive.prototype.DeclareFunctions(self)
    return df(nil, {
        "MODIFIER_PROPERTY_HEALTH_BONUS",
        "MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT",
        "MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS",
        "MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE",
        "MODIFIER_PROPERTY_PHYSICAL_CONSTANT_BLOCK",
        "MODIFIER_EVENT_ON_TAKEDAMAGE"
    })
end
function modifier_evo_reflect_shield_passive.prototype.GetModifierPhysical_ConstantBlock(self, params)
    if not IsServer() or bit.band(params.damage_flags, 16) ~= 0 then
        return 0
    end
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) or params.target ~= parent or not isPrimaryItemCopy(
        nil,
        parent,
        self:GetAbility()
    ) then
        return 0
    end
    if params.damage_category ~= 1 or not RollPercentage(self:val("block_chance", 75)) then
        return 0
    end
    return parent:IsRangedAttacker() and self:val("block_damage_ranged", 45) or self:val("block_damage_melee", 90)
end
function modifier_evo_reflect_shield_passive.prototype.OnTakeDamage(self, event)
    if not IsServer() or bit.band(
        event.damage_flags,
        bit.bor(16, 32)
    ) ~= 0 then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or not ab or ab:IsNull() or parent:IsIllusion() or not isPrimaryItemCopy(nil, parent, ab) then
        return
    end
    if event.unit ~= parent or event.damage_category ~= 1 then
        return
    end
    local raw = event.original_damage > 0 and event.original_damage or event.damage
    if raw > 0 then
        applyReflectedDamage(
            nil,
            parent,
            ab,
            event,
            self:val("passive_reflect_flat", 20) + raw * (self:val("passive_reflect_pct", 20) / 100)
        )
    end
end
modifier_evo_reflect_shield_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_reflect_shield_passive")},
    modifier_evo_reflect_shield_passive
)
____exports.modifier_evo_reflect_shield_passive = modifier_evo_reflect_shield_passive
____exports.modifier_evo_reflect_shield_active = __TS__Class()
local modifier_evo_reflect_shield_active = ____exports.modifier_evo_reflect_shield_active
modifier_evo_reflect_shield_active.name = "modifier_evo_reflect_shield_active"
__TS__ClassExtends(modifier_evo_reflect_shield_active, BaseModifier)
function modifier_evo_reflect_shield_active.prototype.IsHidden(self)
    return false
end
function modifier_evo_reflect_shield_active.prototype.IsDebuff(self)
    return false
end
function modifier_evo_reflect_shield_active.prototype.IsPurgable(self)
    return false
end
function modifier_evo_reflect_shield_active.prototype.GetTexture(self)
    return "item_reflect_shield"
end
function modifier_evo_reflect_shield_active.prototype.GetEffectName(self)
    return "particles/items_fx/blademail.vpcf"
end
function modifier_evo_reflect_shield_active.prototype.GetEffectAttachType(self)
    return 1
end
function modifier_evo_reflect_shield_active.prototype.GetStatusEffectName(self)
    return "particles/status_fx/status_effect_blademail.vpcf"
end
function modifier_evo_reflect_shield_active.prototype.StatusEffectPriority(self)
    return 2
end
function modifier_evo_reflect_shield_active.prototype.OnCreated(self)
    self.reflectPct = readSpecial(
        nil,
        self:GetAbility(),
        "active_reflect_pct",
        100
    )
    self.lastSfxTime = -1
    if IsServer() and isValidUnit(
        nil,
        self:GetParent()
    ) then
        self:GetParent():EmitSound("DOTA_Item.BladeMail.Activate")
    end
end
function modifier_evo_reflect_shield_active.prototype.OnRefresh(self)
    self.reflectPct = readSpecial(
        nil,
        self:GetAbility(),
        "active_reflect_pct",
        100
    )
    self.lastSfxTime = self.lastSfxTime or -1
end
function modifier_evo_reflect_shield_active.prototype.OnDestroy(self)
    if IsServer() and isValidUnit(
        nil,
        self:GetParent()
    ) then
        self:GetParent():EmitSound("DOTA_Item.BladeMail.Deactivate")
    end
end
function modifier_evo_reflect_shield_active.prototype.DeclareFunctions(self)
    return df(nil, {"MODIFIER_EVENT_ON_TAKEDAMAGE"})
end
function modifier_evo_reflect_shield_active.prototype.OnTakeDamage(self, event)
    if not IsServer() or bit.band(
        event.damage_flags,
        bit.bor(16, 32)
    ) ~= 0 then
        return
    end
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) or event.unit ~= parent or parent:IsIllusion() or parent:HasModifier("modifier_item_blade_mail_reflect") then
        return
    end
    local raw = event.original_damage > 0 and event.original_damage or event.damage
    if raw <= 0 then
        return
    end
    local target = applyReflectedDamage(
        nil,
        parent,
        self:GetAbility(),
        event,
        raw * ((self.reflectPct or 100) / 100)
    )
    local now = GameRules:GetDOTATime(false, false)
    if target and target:IsHero() and now - (self.lastSfxTime or -1) >= 0.15 then
        self.lastSfxTime = now
        target:EmitSound("DOTA_Item.BladeMail.Damage")
    end
end
modifier_evo_reflect_shield_active = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_reflect_shield_active")},
    modifier_evo_reflect_shield_active
)
____exports.modifier_evo_reflect_shield_active = modifier_evo_reflect_shield_active
return ____exports
