local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local __TS__ClassExtends = ____lualib.__TS__ClassExtends
local __TS__DecorateLegacy = ____lualib.__TS__DecorateLegacy
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["10"] = 1,["11"] = 1,["12"] = 1,["13"] = 1,["14"] = 1,["15"] = 1,["16"] = 2,["17"] = 3,["18"] = 3,["19"] = 3,["20"] = 4,["21"] = 4,["22"] = 4,["23"] = 4,["24"] = 7,["25"] = 8,["26"] = 9,["27"] = 10,["28"] = 11,["29"] = 12,["30"] = 13,["31"] = 14,["32"] = 16,["33"] = 17,["34"] = 16,["35"] = 20,["36"] = 21,["37"] = 20,["38"] = 21,["39"] = 22,["40"] = 22,["41"] = 22,["42"] = 21,["43"] = 20,["44"] = 21,["46"] = 21,["47"] = 25,["48"] = 26,["49"] = 25,["50"] = 26,["51"] = 41,["52"] = 41,["53"] = 41,["54"] = 42,["55"] = 42,["56"] = 42,["57"] = 43,["58"] = 43,["59"] = 43,["60"] = 44,["61"] = 44,["62"] = 44,["63"] = 45,["64"] = 45,["65"] = 45,["66"] = 46,["67"] = 47,["68"] = 48,["69"] = 49,["70"] = 50,["73"] = 51,["74"] = 52,["75"] = 46,["76"] = 54,["77"] = 55,["78"] = 56,["79"] = 57,["80"] = 57,["81"] = 57,["83"] = 57,["84"] = 58,["87"] = 59,["88"] = 54,["89"] = 61,["90"] = 62,["91"] = 63,["92"] = 64,["93"] = 65,["94"] = 66,["95"] = 67,["96"] = 68,["97"] = 69,["98"] = 70,["99"] = 71,["100"] = 72,["101"] = 73,["102"] = 61,["103"] = 75,["104"] = 76,["105"] = 77,["106"] = 78,["109"] = 79,["110"] = 80,["113"] = 81,["114"] = 82,["115"] = 83,["116"] = 84,["117"] = 85,["118"] = 86,["121"] = 89,["122"] = 89,["123"] = 89,["124"] = 89,["125"] = 90,["126"] = 90,["128"] = 91,["129"] = 91,["131"] = 75,["132"] = 93,["133"] = 94,["136"] = 95,["137"] = 96,["138"] = 97,["139"] = 98,["141"] = 93,["142"] = 101,["143"] = 102,["144"] = 102,["145"] = 102,["146"] = 102,["147"] = 102,["148"] = 102,["149"] = 102,["150"] = 102,["151"] = 102,["152"] = 102,["153"] = 102,["154"] = 102,["155"] = 101,["156"] = 115,["157"] = 115,["158"] = 115,["159"] = 116,["160"] = 116,["161"] = 116,["162"] = 117,["163"] = 117,["164"] = 117,["165"] = 118,["166"] = 118,["167"] = 118,["168"] = 119,["169"] = 119,["170"] = 119,["171"] = 120,["172"] = 120,["173"] = 120,["174"] = 121,["175"] = 121,["176"] = 121,["177"] = 122,["178"] = 122,["179"] = 122,["180"] = 123,["181"] = 124,["184"] = 125,["185"] = 126,["188"] = 127,["191"] = 128,["192"] = 129,["195"] = 130,["196"] = 130,["197"] = 130,["198"] = 130,["199"] = 123,["200"] = 132,["201"] = 133,["204"] = 134,["205"] = 135,["206"] = 136,["209"] = 137,["210"] = 138,["213"] = 139,["214"] = 140,["217"] = 141,["218"] = 141,["219"] = 141,["222"] = 142,["225"] = 143,["226"] = 144,["227"] = 145,["228"] = 146,["229"] = 147,["230"] = 148,["231"] = 149,["232"] = 150,["233"] = 151,["235"] = 153,["236"] = 154,["239"] = 155,["240"] = 156,["241"] = 156,["242"] = 156,["243"] = 156,["244"] = 157,["245"] = 158,["246"] = 159,["247"] = 132,["248"] = 26,["249"] = 25,["250"] = 26,["252"] = 26,["253"] = 163,["254"] = 164,["255"] = 163,["256"] = 164,["257"] = 165,["258"] = 165,["259"] = 165,["260"] = 166,["261"] = 167,["264"] = 168,["265"] = 169,["268"] = 170,["269"] = 170,["270"] = 170,["271"] = 170,["272"] = 170,["273"] = 170,["274"] = 171,["275"] = 166,["276"] = 164,["277"] = 163,["278"] = 164,["280"] = 164,["281"] = 175,["282"] = 176,["283"] = 175,["284"] = 176,["285"] = 181,["286"] = 181,["287"] = 181,["288"] = 182,["289"] = 182,["290"] = 182,["291"] = 183,["292"] = 183,["293"] = 183,["294"] = 184,["295"] = 184,["296"] = 184,["297"] = 185,["298"] = 185,["299"] = 185,["300"] = 186,["301"] = 187,["302"] = 188,["303"] = 189,["304"] = 190,["305"] = 186,["306"] = 192,["307"] = 193,["308"] = 193,["309"] = 193,["310"] = 193,["311"] = 193,["312"] = 192,["313"] = 199,["314"] = 199,["315"] = 199,["316"] = 200,["317"] = 200,["318"] = 200,["319"] = 201,["320"] = 201,["321"] = 201,["322"] = 176,["323"] = 175,["324"] = 176,["326"] = 176,["327"] = 204,["328"] = 205,["329"] = 204,["330"] = 205,["331"] = 209,["332"] = 209,["333"] = 209,["334"] = 210,["335"] = 210,["336"] = 210,["337"] = 211,["338"] = 211,["339"] = 211,["340"] = 212,["341"] = 212,["342"] = 212,["343"] = 213,["344"] = 213,["345"] = 213,["346"] = 214,["347"] = 214,["348"] = 214,["349"] = 215,["350"] = 216,["351"] = 216,["352"] = 216,["353"] = 216,["354"] = 216,["355"] = 216,["356"] = 217,["357"] = 218,["360"] = 219,["361"] = 220,["364"] = 221,["365"] = 222,["366"] = 222,["367"] = 222,["368"] = 222,["369"] = 222,["370"] = 222,["371"] = 222,["372"] = 225,["373"] = 226,["374"] = 226,["375"] = 226,["376"] = 226,["377"] = 227,["378"] = 228,["379"] = 229,["380"] = 222,["381"] = 231,["382"] = 231,["383"] = 231,["385"] = 222,["386"] = 222,["387"] = 222,["388"] = 215,["389"] = 234,["390"] = 234,["391"] = 234,["392"] = 234,["393"] = 234,["394"] = 234,["395"] = 234,["397"] = 234,["398"] = 235,["399"] = 235,["400"] = 235,["401"] = 236,["402"] = 237,["403"] = 237,["405"] = 238,["406"] = 238,["408"] = 239,["409"] = 239,["410"] = 239,["411"] = 239,["412"] = 240,["413"] = 241,["414"] = 242,["415"] = 242,["417"] = 243,["418"] = 236,["419"] = 205,["420"] = 204,["421"] = 205,["423"] = 205,["424"] = 247,["425"] = 248,["426"] = 247,["427"] = 248,["428"] = 249,["429"] = 249,["430"] = 249,["431"] = 248,["432"] = 247,["433"] = 248,["435"] = 248,["436"] = 252,["437"] = 253,["438"] = 252,["439"] = 253,["440"] = 258,["441"] = 258,["442"] = 258,["443"] = 259,["444"] = 259,["445"] = 259,["446"] = 260,["447"] = 260,["448"] = 260,["449"] = 261,["450"] = 261,["451"] = 261,["452"] = 262,["453"] = 262,["454"] = 262,["455"] = 263,["456"] = 264,["457"] = 265,["458"] = 266,["459"] = 267,["460"] = 263,["461"] = 269,["462"] = 270,["463"] = 270,["464"] = 270,["465"] = 270,["466"] = 270,["467"] = 269,["468"] = 276,["469"] = 276,["470"] = 276,["471"] = 277,["472"] = 277,["473"] = 277,["474"] = 278,["475"] = 279,["478"] = 280,["479"] = 281,["480"] = 282,["483"] = 283,["486"] = 284,["489"] = 285,["492"] = 286,["493"] = 287,["496"] = 288,["499"] = 289,["500"] = 278,["501"] = 253,["502"] = 252,["503"] = 253,["505"] = 253,["506"] = 293,["507"] = 294,["508"] = 293,["509"] = 294,["510"] = 300,["511"] = 300,["512"] = 300,["513"] = 301,["514"] = 301,["515"] = 301,["516"] = 302,["517"] = 302,["518"] = 302,["519"] = 303,["520"] = 303,["521"] = 303,["522"] = 304,["523"] = 305,["524"] = 306,["525"] = 306,["527"] = 304,["528"] = 308,["529"] = 308,["530"] = 308,["531"] = 309,["532"] = 310,["533"] = 311,["534"] = 312,["535"] = 313,["536"] = 314,["537"] = 309,["538"] = 316,["539"] = 317,["540"] = 317,["541"] = 317,["542"] = 317,["543"] = 316,["544"] = 322,["545"] = 322,["546"] = 322,["547"] = 323,["548"] = 323,["549"] = 323,["550"] = 324,["551"] = 325,["554"] = 326,["555"] = 327,["556"] = 328,["557"] = 329,["560"] = 330,["561"] = 331,["562"] = 331,["564"] = 332,["565"] = 332,["566"] = 332,["567"] = 332,["568"] = 332,["569"] = 332,["570"] = 332,["571"] = 324,["572"] = 294,["573"] = 293,["574"] = 294,["576"] = 294,["577"] = 336,["578"] = 337,["579"] = 336,["580"] = 337,["581"] = 338,["582"] = 338,["583"] = 338,["584"] = 339,["585"] = 340,["588"] = 341,["589"] = 342,["592"] = 343,["593"] = 343,["594"] = 343,["595"] = 343,["596"] = 344,["597"] = 344,["598"] = 344,["599"] = 344,["600"] = 344,["601"] = 344,["602"] = 345,["603"] = 339,["604"] = 337,["605"] = 336,["606"] = 337,["608"] = 337,["609"] = 349,["610"] = 350,["611"] = 349,["612"] = 350,["613"] = 355,["614"] = 355,["615"] = 355,["616"] = 356,["617"] = 356,["618"] = 356,["619"] = 357,["620"] = 357,["621"] = 357,["622"] = 358,["623"] = 358,["624"] = 358,["625"] = 359,["626"] = 359,["627"] = 359,["628"] = 360,["629"] = 361,["630"] = 362,["631"] = 363,["632"] = 364,["633"] = 360,["634"] = 366,["635"] = 367,["636"] = 367,["637"] = 367,["638"] = 367,["639"] = 367,["640"] = 367,["641"] = 367,["642"] = 367,["643"] = 367,["644"] = 366,["645"] = 377,["646"] = 377,["647"] = 377,["648"] = 378,["649"] = 378,["650"] = 378,["651"] = 379,["652"] = 379,["653"] = 379,["654"] = 380,["655"] = 380,["656"] = 380,["657"] = 381,["658"] = 381,["659"] = 381,["660"] = 382,["661"] = 382,["662"] = 382,["663"] = 383,["664"] = 383,["665"] = 383,["666"] = 350,["667"] = 349,["668"] = 350,["670"] = 350,["671"] = 386,["672"] = 387,["673"] = 386,["674"] = 387,["675"] = 390,["676"] = 390,["677"] = 390,["678"] = 391,["679"] = 391,["680"] = 391,["681"] = 392,["682"] = 392,["683"] = 392,["684"] = 393,["685"] = 393,["686"] = 393,["687"] = 394,["688"] = 394,["689"] = 394,["690"] = 394,["691"] = 394,["692"] = 394,["693"] = 394,["694"] = 394,["695"] = 395,["696"] = 395,["697"] = 395,["698"] = 395,["699"] = 395,["700"] = 395,["701"] = 395,["702"] = 395,["703"] = 396,["704"] = 397,["705"] = 397,["706"] = 397,["707"] = 397,["708"] = 397,["709"] = 396,["710"] = 403,["711"] = 403,["712"] = 403,["713"] = 404,["714"] = 404,["715"] = 404,["716"] = 405,["717"] = 405,["718"] = 405,["719"] = 387,["720"] = 386,["721"] = 387,["723"] = 387,["724"] = 408,["725"] = 409,["726"] = 408,["727"] = 409,["728"] = 410,["729"] = 410,["730"] = 410,["731"] = 409,["732"] = 408,["733"] = 409,["735"] = 409,["736"] = 413,["737"] = 414,["738"] = 413,["739"] = 414,["740"] = 418,["741"] = 418,["742"] = 418,["743"] = 419,["744"] = 419,["745"] = 419,["746"] = 420,["747"] = 420,["748"] = 420,["749"] = 421,["750"] = 421,["751"] = 421,["752"] = 422,["753"] = 422,["754"] = 422,["755"] = 423,["756"] = 424,["757"] = 425,["758"] = 426,["759"] = 423,["760"] = 428,["761"] = 429,["762"] = 429,["763"] = 429,["764"] = 429,["765"] = 429,["766"] = 429,["767"] = 428,["768"] = 436,["769"] = 436,["770"] = 436,["771"] = 437,["772"] = 437,["773"] = 437,["774"] = 438,["775"] = 438,["776"] = 438,["777"] = 439,["778"] = 439,["779"] = 439,["780"] = 414,["781"] = 413,["782"] = 414,["784"] = 414});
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
LinkLuaModifier("modifier_evo_champion_mentality", "items/t2/evo_t2_magic", 0)
LinkLuaModifier("modifier_evo_hood_of_defiance_passive", "items/t2/evo_t2_magic", 0)
LinkLuaModifier("modifier_evo_hood_of_defiance_barrier", "items/t2/evo_t2_magic", 0)
LinkLuaModifier("modifier_evo_pyrexia_passive", "items/t2/evo_t2_magic", 0)
LinkLuaModifier("modifier_evo_pyrexia_poison", "items/t2/evo_t2_magic", 0)
LinkLuaModifier("modifier_evo_dragneels_ring_passive", "items/t2/evo_t2_magic", 0)
LinkLuaModifier("modifier_evo_dragneels_ring_active", "items/t2/evo_t2_magic", 0)
LinkLuaModifier("modifier_evo_almas_grimoire_passive", "items/t2/evo_t2_magic", 0)
local function readSpecial(self, ab, key, fallback)
    return ab and not ab:IsNull() and ab:GetSpecialValueFor(key) or fallback
end
____exports.item_evo_champion_mentality = __TS__Class()
local item_evo_champion_mentality = ____exports.item_evo_champion_mentality
item_evo_champion_mentality.name = "item_evo_champion_mentality"
__TS__ClassExtends(item_evo_champion_mentality, BaseItem)
function item_evo_champion_mentality.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_champion_mentality"
end
item_evo_champion_mentality = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_champion_mentality")},
    item_evo_champion_mentality
)
____exports.item_evo_champion_mentality = item_evo_champion_mentality
____exports.modifier_evo_champion_mentality = __TS__Class()
local modifier_evo_champion_mentality = ____exports.modifier_evo_champion_mentality
modifier_evo_champion_mentality.name = "modifier_evo_champion_mentality"
__TS__ClassExtends(modifier_evo_champion_mentality, BaseModifier)
function modifier_evo_champion_mentality.prototype.IsHidden(self)
    return false
end
function modifier_evo_champion_mentality.prototype.IsDebuff(self)
    return false
end
function modifier_evo_champion_mentality.prototype.IsPurgable(self)
    return false
end
function modifier_evo_champion_mentality.prototype.RemoveOnDeath(self)
    return false
end
function modifier_evo_champion_mentality.prototype.GetTexture(self)
    return "item_circlet_of_majesty"
end
function modifier_evo_champion_mentality.prototype.OnCreated(self)
    self:initValues()
    self.recentDamaged = __TS__New(Map)
    self.syncPending = false
    if not IsServer() then
        return
    end
    self:syncFromStore(true)
    self:StartIntervalThink(0.5)
end
function modifier_evo_champion_mentality.prototype.OnRefresh(self)
    self:initValues()
    self.recentDamaged = self.recentDamaged or __TS__New(Map)
    local ____self_syncPending_0 = self.syncPending
    if ____self_syncPending_0 == nil then
        ____self_syncPending_0 = false
    end
    self.syncPending = ____self_syncPending_0
    if not IsServer() then
        return
    end
    self:syncFromStore(false)
end
function modifier_evo_champion_mentality.prototype.initValues(self)
    local ab = self:GetAbility()
    self.bonusAll = readSpecial(nil, ab, "bonus_all_stats", 12)
    self.bonusHealth = readSpecial(nil, ab, "bonus_health", 100)
    self.bonusMana = readSpecial(nil, ab, "bonus_mana", 100)
    self.bonusHpRegen = readSpecial(nil, ab, "bonus_hp_regen", 1.5)
    self.bonusManaRegen = readSpecial(nil, ab, "bonus_mana_regen", 1)
    self.maxStacks = readSpecial(nil, ab, "max_stacks", 10)
    self.killStacks = readSpecial(nil, ab, "kill_stacks", 2)
    self.assistStacks = readSpecial(nil, ab, "assist_stacks", 1)
    self.statsPerStack = readSpecial(nil, ab, "stats_per_stack", 1)
    self.assistRadius = readSpecial(nil, ab, "assist_radius", 1300)
    self.assistWindow = readSpecial(nil, ab, "assist_window", 15)
end
function modifier_evo_champion_mentality.prototype.syncFromStore(self, seedIfZero)
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or not ab or ab:IsNull() then
        return
    end
    local pid = parent:GetPlayerOwnerID()
    if not PlayerResource:IsValidPlayerID(pid) then
        return
    end
    local saved = EvoItemStateStore:getSavedChampionCharges(pid)
    if not parent:IsIllusion() and parent:IsRealHero() and seedIfZero and saved == 0 then
        local itemCharges = ab:GetCurrentCharges()
        if itemCharges > 0 then
            saved = math.min(self.maxStacks, itemCharges)
            EvoItemStateStore:setSavedChampionCharges(pid, saved)
        end
    end
    local clamped = math.min(
        self.maxStacks,
        math.max(0, saved)
    )
    if self:GetStackCount() ~= clamped then
        self:SetStackCount(clamped)
    end
    if not parent:IsIllusion() and ab:GetCurrentCharges() ~= clamped then
        ab:SetCurrentCharges(clamped)
    end
end
function modifier_evo_champion_mentality.prototype.OnIntervalThink(self)
    if not IsServer() then
        return
    end
    self:syncFromStore(false)
    if self.syncPending then
        self.syncPending = false
        self:StartIntervalThink(0.5)
    end
end
function modifier_evo_champion_mentality.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_HEALTH_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MANA_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MANA_REGEN_CONSTANT"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_TOOLTIP"),
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_TAKEDAMAGE"),
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_DEATH")
    }
end
function modifier_evo_champion_mentality.prototype.GetModifierBonusStats_Strength(self)
    return (self.bonusAll or 12) + self:GetStackCount() * (self.statsPerStack or 1)
end
function modifier_evo_champion_mentality.prototype.GetModifierBonusStats_Agility(self)
    return (self.bonusAll or 12) + self:GetStackCount() * (self.statsPerStack or 1)
end
function modifier_evo_champion_mentality.prototype.GetModifierBonusStats_Intellect(self)
    return (self.bonusAll or 12) + self:GetStackCount() * (self.statsPerStack or 1)
end
function modifier_evo_champion_mentality.prototype.GetModifierHealthBonus(self)
    return self.bonusHealth or 100
end
function modifier_evo_champion_mentality.prototype.GetModifierManaBonus(self)
    return self.bonusMana or 100
end
function modifier_evo_champion_mentality.prototype.GetModifierConstantHealthRegen(self)
    return self.bonusHpRegen or 1.5
end
function modifier_evo_champion_mentality.prototype.GetModifierConstantManaRegen(self)
    return self.bonusManaRegen or 1
end
function modifier_evo_champion_mentality.prototype.OnTooltip(self)
    return self:GetStackCount() * (self.statsPerStack or 1)
end
function modifier_evo_champion_mentality.prototype.OnTakeDamage(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) or parent:IsIllusion() or not parent:IsRealHero() then
        return
    end
    if event.attacker ~= parent or event.damage <= 0 then
        return
    end
    local victim = event.unit
    if not isValidUnit(nil, victim) or not victim:IsRealHero() or victim:GetTeamNumber() == parent:GetTeamNumber() then
        return
    end
    self.recentDamaged:set(
        victim:entindex(),
        GameRules:GetDOTATime(false, false)
    )
end
function modifier_evo_champion_mentality.prototype.OnDeath(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or not ab or ab:IsNull() or parent:IsIllusion() or not parent:IsRealHero() then
        return
    end
    local pid = parent:GetPlayerOwnerID()
    if not PlayerResource:IsValidPlayerID(pid) then
        return
    end
    local victim = event.unit
    if not isValidUnit(nil, victim) then
        return
    end
    if victim == parent then
        self.syncPending = true
        self:StartIntervalThink(0.05)
        return
    end
    if not victim:IsRealHero() or victim:IsReincarnating() or victim:GetTeamNumber() == parent:GetTeamNumber() then
        return
    end
    local attacker = event.attacker
    local isKill = isValidUnit(nil, attacker) and (attacker == parent or attacker:GetPlayerOwnerID() == pid)
    local isAssist = false
    if not isKill then
        local now = GameRules:GetDOTATime(false, false)
        local lastHit = self.recentDamaged:get(victim:entindex())
        local dealtRecent = lastHit ~= nil and now - lastHit <= (self.assistWindow or 15)
        local dist = (parent:GetAbsOrigin() - victim:GetAbsOrigin()):Length2D()
        isAssist = dealtRecent or parent:IsAlive() and dist <= (self.assistRadius or 1300)
    end
    self.recentDamaged:delete(victim:entindex())
    if not isKill and not isAssist then
        return
    end
    local gain = isKill and (self.killStacks or 2) or (self.assistStacks or 1)
    local next = math.min(
        self.maxStacks or 10,
        EvoItemStateStore:getSavedChampionCharges(pid) + gain
    )
    EvoItemStateStore:setSavedChampionCharges(pid, next)
    ab:SetCurrentCharges(next)
    self:SetStackCount(next)
end
modifier_evo_champion_mentality = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_champion_mentality")},
    modifier_evo_champion_mentality
)
____exports.modifier_evo_champion_mentality = modifier_evo_champion_mentality
____exports.item_evo_hood_of_defiance = __TS__Class()
local item_evo_hood_of_defiance = ____exports.item_evo_hood_of_defiance
item_evo_hood_of_defiance.name = "item_evo_hood_of_defiance"
__TS__ClassExtends(item_evo_hood_of_defiance, BaseItem)
function item_evo_hood_of_defiance.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_hood_of_defiance_passive"
end
function item_evo_hood_of_defiance.prototype.OnSpellStart(self)
    if not IsServer() then
        return
    end
    local caster = self:GetCaster()
    if not isValidUnit(nil, caster) then
        return
    end
    caster:AddNewModifier(
        caster,
        self,
        "modifier_evo_hood_of_defiance_barrier",
        {duration = self:GetSpecialValueFor("barrier_duration")}
    )
    caster:EmitSound("Item.Pipe.Activate")
end
item_evo_hood_of_defiance = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_hood_of_defiance")},
    item_evo_hood_of_defiance
)
____exports.item_evo_hood_of_defiance = item_evo_hood_of_defiance
____exports.modifier_evo_hood_of_defiance_passive = __TS__Class()
local modifier_evo_hood_of_defiance_passive = ____exports.modifier_evo_hood_of_defiance_passive
modifier_evo_hood_of_defiance_passive.name = "modifier_evo_hood_of_defiance_passive"
__TS__ClassExtends(modifier_evo_hood_of_defiance_passive, BaseModifier)
function modifier_evo_hood_of_defiance_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_hood_of_defiance_passive.prototype.IsPurgable(self)
    return false
end
function modifier_evo_hood_of_defiance_passive.prototype.GetAttributes(self)
    return 2
end
function modifier_evo_hood_of_defiance_passive.prototype.OnCreated(self)
    self:initValues()
end
function modifier_evo_hood_of_defiance_passive.prototype.OnRefresh(self)
    self:initValues()
end
function modifier_evo_hood_of_defiance_passive.prototype.initValues(self)
    local ab = self:GetAbility()
    self.bonusMr = readSpecial(nil, ab, "bonus_magic_resist", 20)
    self.bonusHpRegen = readSpecial(nil, ab, "bonus_hp_regen", 6)
    self.bonusHealth = readSpecial(nil, ab, "bonus_health", 150)
end
function modifier_evo_hood_of_defiance_passive.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MAGICAL_RESISTANCE_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_HEALTH_BONUS")
    }
end
function modifier_evo_hood_of_defiance_passive.prototype.GetModifierMagicalResistanceBonus(self)
    return self.bonusMr or 20
end
function modifier_evo_hood_of_defiance_passive.prototype.GetModifierConstantHealthRegen(self)
    return self.bonusHpRegen or 6
end
function modifier_evo_hood_of_defiance_passive.prototype.GetModifierHealthBonus(self)
    return self.bonusHealth or 150
end
modifier_evo_hood_of_defiance_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_hood_of_defiance_passive")},
    modifier_evo_hood_of_defiance_passive
)
____exports.modifier_evo_hood_of_defiance_passive = modifier_evo_hood_of_defiance_passive
____exports.modifier_evo_hood_of_defiance_barrier = __TS__Class()
local modifier_evo_hood_of_defiance_barrier = ____exports.modifier_evo_hood_of_defiance_barrier
modifier_evo_hood_of_defiance_barrier.name = "modifier_evo_hood_of_defiance_barrier"
__TS__ClassExtends(modifier_evo_hood_of_defiance_barrier, BaseModifier)
function modifier_evo_hood_of_defiance_barrier.prototype.IsHidden(self)
    return false
end
function modifier_evo_hood_of_defiance_barrier.prototype.IsDebuff(self)
    return false
end
function modifier_evo_hood_of_defiance_barrier.prototype.IsPurgable(self)
    return true
end
function modifier_evo_hood_of_defiance_barrier.prototype.GetTexture(self)
    return "item_black_king_hood"
end
function modifier_evo_hood_of_defiance_barrier.prototype.OnCreated(self)
    self:initBarrier()
end
function modifier_evo_hood_of_defiance_barrier.prototype.OnRefresh(self)
    self:initBarrier()
end
function modifier_evo_hood_of_defiance_barrier.prototype.initBarrier(self)
    self.maxBarrier = readSpecial(
        nil,
        self:GetAbility(),
        "barrier_amount",
        375
    )
    self.remaining = self.maxBarrier
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) then
        return
    end
    self:SetStackCount(math.ceil(self.remaining))
    registerBarrier(
        nil,
        parent,
        "evo_hood_of_defiance",
        {
            kind = "magic",
            getRemaining = function() return self.remaining end,
            consume = function(____, amount)
                local drained = math.min(
                    self.remaining,
                    math.max(0, amount)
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
function modifier_evo_hood_of_defiance_barrier.prototype.OnDestroy(self)
    if IsServer() then
        unregisterBarrier(
            nil,
            self:GetParent(),
            "evo_hood_of_defiance"
        )
    end
end
function modifier_evo_hood_of_defiance_barrier.prototype.DeclareFunctions(self)
    return {dotaModifierFunction(nil, "MODIFIER_PROPERTY_INCOMING_SPELL_DAMAGE_CONSTANT")}
end
function modifier_evo_hood_of_defiance_barrier.prototype.GetModifierIncomingSpellDamageConstant(self, event)
    if IsClient() then
        return event.report_max and (self.maxBarrier or 375) or self:GetStackCount()
    end
    if not IsServer() or event.damage_type ~= 2 or self.remaining <= 0 or event.damage <= 0 then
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
modifier_evo_hood_of_defiance_barrier = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_hood_of_defiance_barrier")},
    modifier_evo_hood_of_defiance_barrier
)
____exports.modifier_evo_hood_of_defiance_barrier = modifier_evo_hood_of_defiance_barrier
____exports.item_evo_pyrexia = __TS__Class()
local item_evo_pyrexia = ____exports.item_evo_pyrexia
item_evo_pyrexia.name = "item_evo_pyrexia"
__TS__ClassExtends(item_evo_pyrexia, BaseItem)
function item_evo_pyrexia.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_pyrexia_passive"
end
item_evo_pyrexia = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_pyrexia")},
    item_evo_pyrexia
)
____exports.item_evo_pyrexia = item_evo_pyrexia
____exports.modifier_evo_pyrexia_passive = __TS__Class()
local modifier_evo_pyrexia_passive = ____exports.modifier_evo_pyrexia_passive
modifier_evo_pyrexia_passive.name = "modifier_evo_pyrexia_passive"
__TS__ClassExtends(modifier_evo_pyrexia_passive, BaseModifier)
function modifier_evo_pyrexia_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_pyrexia_passive.prototype.IsPurgable(self)
    return false
end
function modifier_evo_pyrexia_passive.prototype.GetAttributes(self)
    return 2
end
function modifier_evo_pyrexia_passive.prototype.OnCreated(self)
    self:initValues()
end
function modifier_evo_pyrexia_passive.prototype.OnRefresh(self)
    self:initValues()
end
function modifier_evo_pyrexia_passive.prototype.initValues(self)
    local ab = self:GetAbility()
    self.bonusHealth = readSpecial(nil, ab, "bonus_health", 275)
    self.bonusIntellect = readSpecial(nil, ab, "bonus_intellect", 14)
    self.poisonDuration = readSpecial(nil, ab, "duration", 3.5)
end
function modifier_evo_pyrexia_passive.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_HEALTH_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_TAKEDAMAGE")
    }
end
function modifier_evo_pyrexia_passive.prototype.GetModifierHealthBonus(self)
    return self.bonusHealth or 275
end
function modifier_evo_pyrexia_passive.prototype.GetModifierBonusStats_Intellect(self)
    return self.bonusIntellect or 14
end
function modifier_evo_pyrexia_passive.prototype.OnTakeDamage(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or not ab or ab:IsNull() or parent:IsIllusion() then
        return
    end
    if event.attacker ~= parent or bit.band(event.damage_flags, 16) ~= 0 then
        return
    end
    if event.inflictor == nil or event.inflictor:IsNull() then
        return
    end
    if event.inflictor:GetAbilityName() == "item_evo_pyrexia" or isWardOrBioTurret(nil, event.attacker) then
        return
    end
    local victim = event.unit
    if not isValidUnit(nil, victim) or not victim:IsAlive() or victim:IsBuilding() then
        return
    end
    if victim:GetTeamNumber() == parent:GetTeamNumber() or event.damage <= 0 then
        return
    end
    victim:AddNewModifier(parent, ab, "modifier_evo_pyrexia_poison", {duration = self.poisonDuration or 3.5})
end
modifier_evo_pyrexia_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_pyrexia_passive")},
    modifier_evo_pyrexia_passive
)
____exports.modifier_evo_pyrexia_passive = modifier_evo_pyrexia_passive
____exports.modifier_evo_pyrexia_poison = __TS__Class()
local modifier_evo_pyrexia_poison = ____exports.modifier_evo_pyrexia_poison
modifier_evo_pyrexia_poison.name = "modifier_evo_pyrexia_poison"
__TS__ClassExtends(modifier_evo_pyrexia_poison, BaseModifier)
function modifier_evo_pyrexia_poison.prototype.IsHidden(self)
    return false
end
function modifier_evo_pyrexia_poison.prototype.IsDebuff(self)
    return true
end
function modifier_evo_pyrexia_poison.prototype.IsPurgable(self)
    return true
end
function modifier_evo_pyrexia_poison.prototype.GetTexture(self)
    return "item_gu"
end
function modifier_evo_pyrexia_poison.prototype.OnCreated(self)
    self:initValues()
    if IsServer() then
        self:StartIntervalThink(self.tickInterval)
    end
end
function modifier_evo_pyrexia_poison.prototype.OnRefresh(self)
    self:initValues()
end
function modifier_evo_pyrexia_poison.prototype.initValues(self)
    local ab = self:GetAbility()
    self.slowPct = readSpecial(nil, ab, "slow_pct", 16)
    self.dps = readSpecial(nil, ab, "dps", 24)
    self.tickInterval = readSpecial(nil, ab, "tick_interval", 0.5)
    self.creepDamagePct = readSpecial(nil, ab, "creep_damage_pct", 50)
end
function modifier_evo_pyrexia_poison.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_TOOLTIP")
    }
end
function modifier_evo_pyrexia_poison.prototype.GetModifierMoveSpeedBonus_Percentage(self)
    return -(self.slowPct or 16)
end
function modifier_evo_pyrexia_poison.prototype.OnTooltip(self)
    return self.dps or 24
end
function modifier_evo_pyrexia_poison.prototype.OnIntervalThink(self)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local caster = self:GetCaster()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or not parent:IsAlive() or not isValidUnit(nil, caster) then
        return
    end
    local dmg = (self.dps or 24) * (self.tickInterval or 0.5)
    if not isHeroOrBoss(nil, parent) then
        dmg = dmg * ((self.creepDamagePct or 50) / 100)
    end
    ApplyDamage({
        victim = parent,
        attacker = caster,
        ability = ab and not ab:IsNull() and ab or nil,
        damage = dmg,
        damage_type = 2
    })
end
modifier_evo_pyrexia_poison = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_pyrexia_poison")},
    modifier_evo_pyrexia_poison
)
____exports.modifier_evo_pyrexia_poison = modifier_evo_pyrexia_poison
____exports.item_evo_dragneels_ring = __TS__Class()
local item_evo_dragneels_ring = ____exports.item_evo_dragneels_ring
item_evo_dragneels_ring.name = "item_evo_dragneels_ring"
__TS__ClassExtends(item_evo_dragneels_ring, BaseItem)
function item_evo_dragneels_ring.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_dragneels_ring_passive"
end
function item_evo_dragneels_ring.prototype.OnSpellStart(self)
    if not IsServer() then
        return
    end
    local caster = self:GetCaster()
    if not isValidUnit(nil, caster) then
        return
    end
    caster:Heal(
        self:GetSpecialValueFor("active_heal") * getItemPotencyMultiplier(nil, caster),
        self
    )
    caster:AddNewModifier(
        caster,
        self,
        "modifier_evo_dragneels_ring_active",
        {duration = self:GetSpecialValueFor("active_duration")}
    )
    caster:EmitSound("DOTA_Item.Mekansm.Activate")
end
item_evo_dragneels_ring = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_dragneels_ring")},
    item_evo_dragneels_ring
)
____exports.item_evo_dragneels_ring = item_evo_dragneels_ring
____exports.modifier_evo_dragneels_ring_passive = __TS__Class()
local modifier_evo_dragneels_ring_passive = ____exports.modifier_evo_dragneels_ring_passive
modifier_evo_dragneels_ring_passive.name = "modifier_evo_dragneels_ring_passive"
__TS__ClassExtends(modifier_evo_dragneels_ring_passive, BaseModifier)
function modifier_evo_dragneels_ring_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_dragneels_ring_passive.prototype.IsPurgable(self)
    return false
end
function modifier_evo_dragneels_ring_passive.prototype.GetAttributes(self)
    return 2
end
function modifier_evo_dragneels_ring_passive.prototype.OnCreated(self)
    self:initValues()
end
function modifier_evo_dragneels_ring_passive.prototype.OnRefresh(self)
    self:initValues()
end
function modifier_evo_dragneels_ring_passive.prototype.initValues(self)
    local ab = self:GetAbility()
    self.bonusHpRegen = readSpecial(nil, ab, "bonus_hp_regen", 7)
    self.bonusAll = readSpecial(nil, ab, "bonus_all_stats", 5)
    self.passiveHealAmp = readSpecial(nil, ab, "passive_heal_amp", 18)
end
function modifier_evo_dragneels_ring_passive.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_HEAL_AMPLIFY_PERCENTAGE_TARGET"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_HP_REGEN_AMPLIFY_PERCENTAGE"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_LIFESTEAL_AMPLIFY_PERCENTAGE")
    }
end
function modifier_evo_dragneels_ring_passive.prototype.GetModifierConstantHealthRegen(self)
    return self.bonusHpRegen or 7
end
function modifier_evo_dragneels_ring_passive.prototype.GetModifierBonusStats_Strength(self)
    return self.bonusAll or 5
end
function modifier_evo_dragneels_ring_passive.prototype.GetModifierBonusStats_Agility(self)
    return self.bonusAll or 5
end
function modifier_evo_dragneels_ring_passive.prototype.GetModifierBonusStats_Intellect(self)
    return self.bonusAll or 5
end
function modifier_evo_dragneels_ring_passive.prototype.GetModifierHealAmplify_PercentageTarget(self)
    return self.passiveHealAmp or 18
end
function modifier_evo_dragneels_ring_passive.prototype.GetModifierHPRegenAmplify_Percentage(self)
    return self.passiveHealAmp or 18
end
function modifier_evo_dragneels_ring_passive.prototype.GetModifierLifestealRegenAmplify_Percentage(self)
    return self.passiveHealAmp or 18
end
modifier_evo_dragneels_ring_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_dragneels_ring_passive")},
    modifier_evo_dragneels_ring_passive
)
____exports.modifier_evo_dragneels_ring_passive = modifier_evo_dragneels_ring_passive
____exports.modifier_evo_dragneels_ring_active = __TS__Class()
local modifier_evo_dragneels_ring_active = ____exports.modifier_evo_dragneels_ring_active
modifier_evo_dragneels_ring_active.name = "modifier_evo_dragneels_ring_active"
__TS__ClassExtends(modifier_evo_dragneels_ring_active, BaseModifier)
function modifier_evo_dragneels_ring_active.prototype.IsHidden(self)
    return false
end
function modifier_evo_dragneels_ring_active.prototype.IsDebuff(self)
    return false
end
function modifier_evo_dragneels_ring_active.prototype.IsPurgable(self)
    return true
end
function modifier_evo_dragneels_ring_active.prototype.GetTexture(self)
    return "item_healing_ring"
end
function modifier_evo_dragneels_ring_active.prototype.OnCreated(self)
    self.activeHealAmp = readSpecial(
        nil,
        self:GetAbility(),
        "active_heal_amp",
        20
    )
end
function modifier_evo_dragneels_ring_active.prototype.OnRefresh(self)
    self.activeHealAmp = readSpecial(
        nil,
        self:GetAbility(),
        "active_heal_amp",
        20
    )
end
function modifier_evo_dragneels_ring_active.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_HEAL_AMPLIFY_PERCENTAGE_TARGET"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_HP_REGEN_AMPLIFY_PERCENTAGE"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_LIFESTEAL_AMPLIFY_PERCENTAGE")
    }
end
function modifier_evo_dragneels_ring_active.prototype.GetModifierHealAmplify_PercentageTarget(self)
    return self.activeHealAmp or 20
end
function modifier_evo_dragneels_ring_active.prototype.GetModifierHPRegenAmplify_Percentage(self)
    return self.activeHealAmp or 20
end
function modifier_evo_dragneels_ring_active.prototype.GetModifierLifestealRegenAmplify_Percentage(self)
    return self.activeHealAmp or 20
end
modifier_evo_dragneels_ring_active = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_dragneels_ring_active")},
    modifier_evo_dragneels_ring_active
)
____exports.modifier_evo_dragneels_ring_active = modifier_evo_dragneels_ring_active
____exports.item_evo_almas_grimoire = __TS__Class()
local item_evo_almas_grimoire = ____exports.item_evo_almas_grimoire
item_evo_almas_grimoire.name = "item_evo_almas_grimoire"
__TS__ClassExtends(item_evo_almas_grimoire, BaseItem)
function item_evo_almas_grimoire.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_almas_grimoire_passive"
end
item_evo_almas_grimoire = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_almas_grimoire")},
    item_evo_almas_grimoire
)
____exports.item_evo_almas_grimoire = item_evo_almas_grimoire
____exports.modifier_evo_almas_grimoire_passive = __TS__Class()
local modifier_evo_almas_grimoire_passive = ____exports.modifier_evo_almas_grimoire_passive
modifier_evo_almas_grimoire_passive.name = "modifier_evo_almas_grimoire_passive"
__TS__ClassExtends(modifier_evo_almas_grimoire_passive, BaseModifier)
function modifier_evo_almas_grimoire_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_almas_grimoire_passive.prototype.IsPurgable(self)
    return false
end
function modifier_evo_almas_grimoire_passive.prototype.GetAttributes(self)
    return 2
end
function modifier_evo_almas_grimoire_passive.prototype.OnCreated(self)
    self:initValues()
end
function modifier_evo_almas_grimoire_passive.prototype.OnRefresh(self)
    self:initValues()
end
function modifier_evo_almas_grimoire_passive.prototype.initValues(self)
    local ab = self:GetAbility()
    self.bonusAll = readSpecial(nil, ab, "bonus_all_stats", 8)
    self.bonusManaRegen = readSpecial(nil, ab, "bonus_mana_regen", 2)
end
function modifier_evo_almas_grimoire_passive.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MANA_REGEN_CONSTANT")
    }
end
function modifier_evo_almas_grimoire_passive.prototype.GetModifierBonusStats_Strength(self)
    return self.bonusAll or 8
end
function modifier_evo_almas_grimoire_passive.prototype.GetModifierBonusStats_Agility(self)
    return self.bonusAll or 8
end
function modifier_evo_almas_grimoire_passive.prototype.GetModifierBonusStats_Intellect(self)
    return self.bonusAll or 8
end
function modifier_evo_almas_grimoire_passive.prototype.GetModifierConstantManaRegen(self)
    return self.bonusManaRegen or 2
end
modifier_evo_almas_grimoire_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_almas_grimoire_passive")},
    modifier_evo_almas_grimoire_passive
)
____exports.modifier_evo_almas_grimoire_passive = modifier_evo_almas_grimoire_passive
return ____exports
