local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local __TS__ClassExtends = ____lualib.__TS__ClassExtends
local __TS__DecorateLegacy = ____lualib.__TS__DecorateLegacy
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["8"] = 1,["9"] = 1,["10"] = 1,["11"] = 1,["12"] = 1,["13"] = 1,["14"] = 1,["15"] = 2,["16"] = 2,["17"] = 2,["18"] = 2,["19"] = 2,["20"] = 2,["21"] = 2,["22"] = 4,["23"] = 5,["24"] = 5,["25"] = 5,["26"] = 5,["27"] = 5,["28"] = 5,["29"] = 5,["30"] = 5,["31"] = 5,["32"] = 5,["33"] = 5,["34"] = 5,["35"] = 10,["36"] = 11,["38"] = 14,["39"] = 15,["40"] = 14,["41"] = 18,["42"] = 19,["43"] = 19,["45"] = 20,["47"] = 21,["48"] = 21,["49"] = 22,["50"] = 23,["51"] = 23,["53"] = 21,["56"] = 25,["57"] = 18,["58"] = 28,["59"] = 29,["60"] = 28,["61"] = 32,["62"] = 33,["63"] = 34,["64"] = 32,["65"] = 37,["66"] = 37,["67"] = 37,["68"] = 38,["69"] = 38,["70"] = 38,["71"] = 39,["72"] = 39,["73"] = 39,["74"] = 40,["75"] = 40,["76"] = 40,["77"] = 41,["78"] = 41,["79"] = 41,["80"] = 42,["81"] = 42,["82"] = 42,["83"] = 43,["84"] = 43,["85"] = 46,["86"] = 47,["87"] = 46,["88"] = 47,["89"] = 48,["90"] = 48,["91"] = 48,["92"] = 47,["93"] = 46,["94"] = 47,["96"] = 47,["97"] = 51,["98"] = 52,["99"] = 51,["100"] = 52,["101"] = 60,["102"] = 60,["103"] = 60,["104"] = 61,["105"] = 62,["106"] = 63,["107"] = 64,["108"] = 65,["109"] = 66,["110"] = 67,["111"] = 68,["112"] = 61,["113"] = 70,["114"] = 71,["115"] = 71,["116"] = 71,["117"] = 71,["118"] = 71,["119"] = 70,["120"] = 73,["121"] = 73,["122"] = 73,["123"] = 74,["124"] = 74,["125"] = 74,["126"] = 75,["127"] = 76,["130"] = 77,["131"] = 78,["132"] = 79,["135"] = 80,["138"] = 81,["139"] = 82,["140"] = 83,["141"] = 83,["143"] = 84,["144"] = 85,["145"] = 85,["147"] = 86,["148"] = 86,["149"] = 86,["150"] = 86,["151"] = 86,["152"] = 86,["153"] = 86,["154"] = 86,["156"] = 75,["157"] = 52,["158"] = 51,["159"] = 52,["161"] = 52,["162"] = 90,["163"] = 91,["164"] = 90,["165"] = 91,["166"] = 92,["167"] = 92,["168"] = 92,["169"] = 91,["170"] = 90,["171"] = 91,["173"] = 91,["174"] = 95,["175"] = 96,["176"] = 95,["177"] = 96,["178"] = 103,["179"] = 103,["180"] = 103,["181"] = 104,["182"] = 105,["183"] = 106,["184"] = 107,["185"] = 108,["186"] = 109,["187"] = 110,["188"] = 104,["189"] = 112,["190"] = 113,["191"] = 113,["192"] = 113,["193"] = 113,["194"] = 113,["195"] = 113,["196"] = 113,["197"] = 112,["198"] = 119,["199"] = 119,["200"] = 119,["201"] = 120,["202"] = 120,["203"] = 120,["204"] = 121,["205"] = 121,["206"] = 121,["207"] = 122,["208"] = 122,["209"] = 122,["210"] = 123,["211"] = 124,["214"] = 125,["215"] = 126,["216"] = 127,["219"] = 128,["222"] = 129,["223"] = 123,["224"] = 96,["225"] = 95,["226"] = 96,["228"] = 96,["229"] = 133,["230"] = 134,["231"] = 133,["232"] = 134,["233"] = 138,["234"] = 138,["235"] = 138,["236"] = 139,["237"] = 139,["238"] = 139,["239"] = 140,["240"] = 140,["241"] = 140,["242"] = 141,["243"] = 141,["244"] = 141,["245"] = 142,["246"] = 142,["247"] = 142,["248"] = 143,["249"] = 143,["250"] = 143,["251"] = 144,["252"] = 145,["253"] = 146,["254"] = 147,["255"] = 144,["256"] = 149,["257"] = 150,["258"] = 150,["259"] = 150,["260"] = 150,["261"] = 150,["262"] = 149,["263"] = 155,["264"] = 155,["265"] = 155,["266"] = 156,["267"] = 156,["268"] = 156,["269"] = 157,["270"] = 157,["271"] = 157,["272"] = 134,["273"] = 133,["274"] = 134,["276"] = 134,["277"] = 160,["278"] = 161,["279"] = 160,["280"] = 161,["281"] = 162,["282"] = 162,["283"] = 162,["284"] = 161,["285"] = 160,["286"] = 161,["288"] = 161,["289"] = 165,["290"] = 166,["291"] = 165,["292"] = 166,["293"] = 176,["294"] = 176,["295"] = 176,["296"] = 177,["297"] = 178,["298"] = 179,["299"] = 180,["300"] = 181,["301"] = 182,["302"] = 183,["303"] = 184,["304"] = 185,["305"] = 186,["306"] = 177,["307"] = 188,["308"] = 189,["309"] = 189,["310"] = 189,["311"] = 189,["312"] = 189,["313"] = 189,["314"] = 188,["315"] = 194,["316"] = 194,["317"] = 194,["318"] = 195,["319"] = 195,["320"] = 195,["321"] = 196,["322"] = 196,["323"] = 196,["324"] = 197,["325"] = 198,["328"] = 199,["329"] = 200,["330"] = 201,["333"] = 202,["336"] = 203,["339"] = 204,["340"] = 205,["343"] = 206,["344"] = 207,["345"] = 208,["346"] = 209,["347"] = 210,["348"] = 210,["349"] = 210,["350"] = 210,["351"] = 210,["352"] = 210,["353"] = 210,["354"] = 197,["355"] = 166,["356"] = 165,["357"] = 166,["359"] = 166,["360"] = 214,["361"] = 215,["362"] = 214,["363"] = 215,["364"] = 216,["365"] = 216,["366"] = 216,["367"] = 217,["368"] = 217,["369"] = 217,["370"] = 218,["371"] = 218,["372"] = 218,["373"] = 219,["374"] = 219,["375"] = 219,["376"] = 220,["377"] = 220,["378"] = 220,["379"] = 221,["380"] = 221,["381"] = 221,["382"] = 222,["383"] = 222,["384"] = 222,["385"] = 223,["386"] = 223,["387"] = 223,["388"] = 224,["389"] = 224,["390"] = 224,["391"] = 225,["392"] = 225,["393"] = 225,["394"] = 226,["395"] = 226,["396"] = 226,["397"] = 215,["398"] = 214,["399"] = 215,["401"] = 215,["402"] = 229,["403"] = 230,["404"] = 229,["405"] = 230,["406"] = 231,["407"] = 231,["408"] = 231,["409"] = 232,["410"] = 233,["413"] = 234,["414"] = 235,["417"] = 236,["418"] = 236,["419"] = 236,["420"] = 236,["421"] = 236,["422"] = 236,["423"] = 237,["424"] = 232,["425"] = 230,["426"] = 229,["427"] = 230,["429"] = 230,["430"] = 241,["431"] = 242,["432"] = 241,["433"] = 242,["434"] = 248,["435"] = 248,["436"] = 248,["437"] = 249,["438"] = 250,["439"] = 251,["440"] = 252,["441"] = 253,["442"] = 254,["443"] = 249,["444"] = 256,["445"] = 257,["446"] = 257,["447"] = 257,["448"] = 257,["449"] = 257,["450"] = 257,["451"] = 257,["452"] = 256,["453"] = 263,["454"] = 263,["455"] = 263,["456"] = 264,["457"] = 264,["458"] = 264,["459"] = 265,["460"] = 265,["461"] = 265,["462"] = 266,["463"] = 266,["464"] = 266,["465"] = 267,["466"] = 267,["467"] = 267,["468"] = 242,["469"] = 241,["470"] = 242,["472"] = 242,["473"] = 270,["474"] = 271,["475"] = 270,["476"] = 271,["477"] = 276,["478"] = 276,["479"] = 276,["480"] = 277,["481"] = 277,["482"] = 277,["483"] = 278,["484"] = 278,["485"] = 278,["486"] = 279,["487"] = 279,["488"] = 279,["489"] = 280,["490"] = 280,["491"] = 280,["492"] = 281,["493"] = 281,["494"] = 281,["495"] = 282,["496"] = 283,["497"] = 284,["498"] = 285,["499"] = 286,["500"] = 282,["501"] = 288,["502"] = 288,["503"] = 288,["504"] = 289,["505"] = 290,["506"] = 290,["507"] = 290,["508"] = 290,["509"] = 289,["510"] = 292,["511"] = 292,["512"] = 292,["513"] = 293,["514"] = 294,["517"] = 295,["518"] = 296,["521"] = 297,["522"] = 298,["525"] = 299,["526"] = 300,["529"] = 301,["530"] = 302,["531"] = 302,["532"] = 302,["533"] = 302,["534"] = 293,["535"] = 271,["536"] = 270,["537"] = 271,["539"] = 271,["540"] = 306,["541"] = 307,["542"] = 306,["543"] = 307,["544"] = 308,["545"] = 308,["546"] = 308,["547"] = 307,["548"] = 306,["549"] = 307,["551"] = 307,["552"] = 311,["553"] = 312,["554"] = 311,["555"] = 312,["556"] = 319,["557"] = 319,["558"] = 319,["559"] = 320,["560"] = 321,["561"] = 322,["562"] = 323,["563"] = 324,["564"] = 325,["565"] = 326,["566"] = 320,["567"] = 328,["568"] = 329,["569"] = 329,["570"] = 329,["571"] = 329,["572"] = 329,["573"] = 329,["574"] = 329,["575"] = 328,["576"] = 335,["577"] = 335,["578"] = 335,["579"] = 336,["580"] = 336,["581"] = 336,["582"] = 337,["583"] = 337,["584"] = 337,["585"] = 338,["586"] = 338,["587"] = 338,["588"] = 339,["589"] = 340,["592"] = 341,["593"] = 342,["594"] = 343,["597"] = 344,["600"] = 345,["601"] = 346,["604"] = 347,["605"] = 348,["606"] = 349,["607"] = 350,["610"] = 351,["611"] = 351,["612"] = 351,["613"] = 351,["614"] = 351,["615"] = 351,["616"] = 351,["617"] = 352,["618"] = 353,["619"] = 354,["620"] = 355,["622"] = 339,["623"] = 312,["624"] = 311,["625"] = 312,["627"] = 312,["628"] = 360,["629"] = 361,["630"] = 360,["631"] = 361,["632"] = 365,["633"] = 365,["634"] = 365,["635"] = 366,["636"] = 366,["637"] = 366,["638"] = 367,["639"] = 367,["640"] = 367,["641"] = 368,["642"] = 368,["643"] = 368,["644"] = 369,["645"] = 369,["646"] = 369,["647"] = 370,["648"] = 370,["649"] = 370,["650"] = 371,["651"] = 372,["652"] = 373,["653"] = 373,["654"] = 373,["655"] = 373,["656"] = 373,["657"] = 373,["658"] = 374,["659"] = 374,["660"] = 374,["661"] = 374,["662"] = 375,["665"] = 376,["666"] = 376,["667"] = 376,["668"] = 376,["669"] = 377,["670"] = 377,["673"] = 378,["674"] = 379,["675"] = 380,["676"] = 380,["677"] = 380,["678"] = 380,["679"] = 380,["680"] = 380,["681"] = 380,["682"] = 383,["683"] = 384,["684"] = 384,["685"] = 384,["686"] = 384,["687"] = 385,["688"] = 386,["689"] = 387,["690"] = 380,["691"] = 389,["692"] = 389,["693"] = 389,["695"] = 380,["696"] = 380,["697"] = 380,["699"] = 371,["700"] = 393,["701"] = 393,["702"] = 393,["703"] = 393,["704"] = 393,["705"] = 393,["706"] = 393,["708"] = 393,["709"] = 394,["710"] = 394,["711"] = 394,["712"] = 395,["713"] = 396,["714"] = 396,["716"] = 397,["717"] = 397,["719"] = 398,["720"] = 398,["721"] = 398,["722"] = 398,["723"] = 399,["724"] = 400,["725"] = 401,["726"] = 401,["728"] = 402,["729"] = 395,["730"] = 361,["731"] = 360,["732"] = 361,["734"] = 361,["735"] = 406,["736"] = 407,["737"] = 406,["738"] = 407,["739"] = 408,["740"] = 408,["741"] = 408,["742"] = 407,["743"] = 406,["744"] = 407,["746"] = 407,["747"] = 411,["748"] = 412,["749"] = 411,["750"] = 412,["751"] = 421,["752"] = 421,["753"] = 421,["754"] = 422,["755"] = 423,["756"] = 424,["757"] = 425,["758"] = 426,["759"] = 427,["760"] = 428,["761"] = 429,["762"] = 430,["763"] = 422,["764"] = 432,["765"] = 433,["766"] = 433,["767"] = 433,["768"] = 433,["769"] = 433,["770"] = 433,["771"] = 432,["772"] = 438,["773"] = 438,["774"] = 438,["775"] = 439,["776"] = 439,["777"] = 439,["778"] = 440,["779"] = 440,["780"] = 440,["781"] = 441,["782"] = 442,["785"] = 443,["786"] = 444,["787"] = 445,["790"] = 446,["793"] = 447,["794"] = 448,["797"] = 449,["798"] = 450,["799"] = 451,["800"] = 452,["801"] = 453,["802"] = 453,["803"] = 453,["804"] = 453,["805"] = 454,["809"] = 458,["810"] = 459,["812"] = 461,["813"] = 462,["816"] = 463,["817"] = 464,["818"] = 465,["819"] = 466,["820"] = 467,["822"] = 441,["823"] = 412,["824"] = 411,["825"] = 412,["827"] = 412});
local ____exports = {}
local ____dota_ts_adapter = require("lib.dota_ts_adapter")
local BaseItem = ____dota_ts_adapter.BaseItem
local BaseModifier = ____dota_ts_adapter.BaseModifier
local dotaModifierFunction = ____dota_ts_adapter.dotaModifierFunction
local dotaModifierState = ____dota_ts_adapter.dotaModifierState
local registerItem = ____dota_ts_adapter.registerItem
local registerModifier = ____dota_ts_adapter.registerModifier
local ____item_helpers = require("items.item_helpers")
local applyBonusBarrierDamage = ____item_helpers.applyBonusBarrierDamage
local isHeroOrBoss = ____item_helpers.isHeroOrBoss
local isValidUnit = ____item_helpers.isValidUnit
local isWardOrBioTurret = ____item_helpers.isWardOrBioTurret
local registerBarrier = ____item_helpers.registerBarrier
local unregisterBarrier = ____item_helpers.unregisterBarrier
local SCRIPT_PATH = "items/t3/evo_t3_combat"
local LINKED_MODIFIERS = {
    "modifier_evo_shieldbreaker_passive",
    "modifier_evo_cursed_gloves_passive",
    "modifier_evo_cursed_gloves_debuff",
    "modifier_evo_dark_bashilium_passive",
    "modifier_evo_dark_bashilium_stun",
    "modifier_evo_qanaghat_passive",
    "modifier_evo_qanaghat_active",
    "modifier_evo_bijou_passive",
    "modifier_evo_bijou_barrier",
    "modifier_evo_arc_wand_passive"
}
for ____, modName in ipairs(LINKED_MODIFIERS) do
    LinkLuaModifier(modName, SCRIPT_PATH, 0)
end
local function readSpecial(self, ab, key, fallback)
    return ab and not ab:IsNull() and ab:GetSpecialValueFor(key) or fallback
end
local function isPrimaryCopy(self, unit, ab)
    if not ab or ab:IsNull() or not IsValidEntity(ab) then
        return false
    end
    local itemName = ab:GetAbilityName()
    do
        local slot = 0
        while slot <= 5 do
            local slotItem = unit:GetItemInSlot(slot)
            if slotItem and not slotItem:IsNull() and IsValidEntity(slotItem) and slotItem:GetAbilityName() == itemName then
                return slotItem == ab
            end
            slot = slot + 1
        end
    end
    return false
end
local function isValidCombatTarget(self, parent, target)
    return isValidUnit(nil, target) and target:IsAlive() and not target:IsBuilding() and not target:IsOther() and target:GetTeamNumber() ~= parent:GetTeamNumber()
end
local function spawnLifestealFx(self, unit)
    local fx = ParticleManager:CreateParticle("particles/generic_gameplay/generic_lifesteal.vpcf", 1, unit)
    ParticleManager:ReleaseParticleIndex(fx)
end
local EvoCombatPassiveBase = __TS__Class()
EvoCombatPassiveBase.name = "EvoCombatPassiveBase"
__TS__ClassExtends(EvoCombatPassiveBase, BaseModifier)
function EvoCombatPassiveBase.prototype.IsPurgable(self)
    return false
end
function EvoCombatPassiveBase.prototype.RemoveOnDeath(self)
    return false
end
function EvoCombatPassiveBase.prototype.GetAttributes(self)
    return 2
end
function EvoCombatPassiveBase.prototype.OnCreated(self)
    self:initValues()
end
function EvoCombatPassiveBase.prototype.OnRefresh(self)
    self:initValues()
end
function EvoCombatPassiveBase.prototype.initValues(self)
end
____exports.item_evo_shieldbreaker = __TS__Class()
local item_evo_shieldbreaker = ____exports.item_evo_shieldbreaker
item_evo_shieldbreaker.name = "item_evo_shieldbreaker"
__TS__ClassExtends(item_evo_shieldbreaker, BaseItem)
function item_evo_shieldbreaker.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_shieldbreaker_passive"
end
item_evo_shieldbreaker = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_shieldbreaker")},
    item_evo_shieldbreaker
)
____exports.item_evo_shieldbreaker = item_evo_shieldbreaker
____exports.modifier_evo_shieldbreaker_passive = __TS__Class()
local modifier_evo_shieldbreaker_passive = ____exports.modifier_evo_shieldbreaker_passive
modifier_evo_shieldbreaker_passive.name = "modifier_evo_shieldbreaker_passive"
__TS__ClassExtends(modifier_evo_shieldbreaker_passive, EvoCombatPassiveBase)
function modifier_evo_shieldbreaker_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_shieldbreaker_passive.prototype.initValues(self)
    local ab = self:GetAbility()
    self.bonusDamage = readSpecial(nil, ab, "bonus_damage", 30)
    self.bonusStrength = readSpecial(nil, ab, "bonus_strength", 12)
    self.shatterMeleePct = readSpecial(nil, ab, "shatter_melee_pct", 4)
    self.shatterRangedPct = readSpecial(nil, ab, "shatter_ranged_pct", 2.5)
    self.shatterCreepCap = readSpecial(nil, ab, "shatter_creep_cap", 60)
    self.barrierBonusPct = readSpecial(nil, ab, "barrier_bonus_pct", 60)
end
function modifier_evo_shieldbreaker_passive.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_ATTACK_LANDED")
    }
end
function modifier_evo_shieldbreaker_passive.prototype.GetModifierPreAttack_BonusDamage(self)
    return self.bonusDamage or 30
end
function modifier_evo_shieldbreaker_passive.prototype.GetModifierBonusStats_Strength(self)
    return self.bonusStrength or 12
end
function modifier_evo_shieldbreaker_passive.prototype.OnAttackLanded(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or event.attacker ~= parent or parent:IsIllusion() or isWardOrBioTurret(nil, parent) then
        return
    end
    if not ab or ab:IsNull() or not isPrimaryCopy(nil, parent, ab) or not isValidCombatTarget(nil, parent, event.target) then
        return
    end
    local pct = parent:IsRangedAttacker() and (self.shatterRangedPct or 2.5) or (self.shatterMeleePct or 4)
    local shatterDmg = event.target:GetHealth() * (pct / 100)
    if not event.target:IsRealHero() then
        shatterDmg = math.min(shatterDmg, self.shatterCreepCap or 60)
    end
    local totalDmg = (event.damage > 0 and event.damage or (event.original_damage or 0)) + math.max(0, shatterDmg)
    if totalDmg > 0 then
        applyBonusBarrierDamage(nil, event.target, totalDmg * ((self.barrierBonusPct or 60) / 100), "any")
    end
    if shatterDmg > 0 then
        ApplyDamage({
            victim = event.target,
            attacker = parent,
            ability = ab,
            damage = shatterDmg,
            damage_type = 1
        })
    end
end
modifier_evo_shieldbreaker_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_shieldbreaker_passive")},
    modifier_evo_shieldbreaker_passive
)
____exports.modifier_evo_shieldbreaker_passive = modifier_evo_shieldbreaker_passive
____exports.item_evo_cursed_gloves = __TS__Class()
local item_evo_cursed_gloves = ____exports.item_evo_cursed_gloves
item_evo_cursed_gloves.name = "item_evo_cursed_gloves"
__TS__ClassExtends(item_evo_cursed_gloves, BaseItem)
function item_evo_cursed_gloves.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_cursed_gloves_passive"
end
item_evo_cursed_gloves = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_cursed_gloves")},
    item_evo_cursed_gloves
)
____exports.item_evo_cursed_gloves = item_evo_cursed_gloves
____exports.modifier_evo_cursed_gloves_passive = __TS__Class()
local modifier_evo_cursed_gloves_passive = ____exports.modifier_evo_cursed_gloves_passive
modifier_evo_cursed_gloves_passive.name = "modifier_evo_cursed_gloves_passive"
__TS__ClassExtends(modifier_evo_cursed_gloves_passive, EvoCombatPassiveBase)
function modifier_evo_cursed_gloves_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_cursed_gloves_passive.prototype.initValues(self)
    local ab = self:GetAbility()
    self.bonusAttackSpeed = readSpecial(nil, ab, "bonus_attack_speed", 50)
    self.bonusDamage = readSpecial(nil, ab, "bonus_damage", 15)
    self.bonusIntellect = readSpecial(nil, ab, "bonus_intellect", 12)
    self.bonusManaRegen = readSpecial(nil, ab, "bonus_mana_regen", 1.5)
    self.curseDuration = readSpecial(nil, ab, "curse_duration", 3.5)
end
function modifier_evo_cursed_gloves_passive.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MANA_REGEN_CONSTANT"),
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_ATTACK_LANDED")
    }
end
function modifier_evo_cursed_gloves_passive.prototype.GetModifierAttackSpeedBonus_Constant(self)
    return self.bonusAttackSpeed or 50
end
function modifier_evo_cursed_gloves_passive.prototype.GetModifierPreAttack_BonusDamage(self)
    return self.bonusDamage or 15
end
function modifier_evo_cursed_gloves_passive.prototype.GetModifierBonusStats_Intellect(self)
    return self.bonusIntellect or 12
end
function modifier_evo_cursed_gloves_passive.prototype.GetModifierConstantManaRegen(self)
    return self.bonusManaRegen or 1.5
end
function modifier_evo_cursed_gloves_passive.prototype.OnAttackLanded(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or event.attacker ~= parent or isWardOrBioTurret(nil, parent) then
        return
    end
    if not ab or ab:IsNull() or not isPrimaryCopy(nil, parent, ab) or not isValidCombatTarget(nil, parent, event.target) then
        return
    end
    event.target:AddNewModifier(parent, ab, "modifier_evo_cursed_gloves_debuff", {duration = self.curseDuration or 3.5})
end
modifier_evo_cursed_gloves_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_cursed_gloves_passive")},
    modifier_evo_cursed_gloves_passive
)
____exports.modifier_evo_cursed_gloves_passive = modifier_evo_cursed_gloves_passive
____exports.modifier_evo_cursed_gloves_debuff = __TS__Class()
local modifier_evo_cursed_gloves_debuff = ____exports.modifier_evo_cursed_gloves_debuff
modifier_evo_cursed_gloves_debuff.name = "modifier_evo_cursed_gloves_debuff"
__TS__ClassExtends(modifier_evo_cursed_gloves_debuff, BaseModifier)
function modifier_evo_cursed_gloves_debuff.prototype.IsHidden(self)
    return false
end
function modifier_evo_cursed_gloves_debuff.prototype.IsDebuff(self)
    return true
end
function modifier_evo_cursed_gloves_debuff.prototype.IsPurgable(self)
    return true
end
function modifier_evo_cursed_gloves_debuff.prototype.GetTexture(self)
    return "item_cursed_gloves"
end
function modifier_evo_cursed_gloves_debuff.prototype.OnCreated(self)
    self:initValues()
end
function modifier_evo_cursed_gloves_debuff.prototype.OnRefresh(self)
    self:initValues()
end
function modifier_evo_cursed_gloves_debuff.prototype.initValues(self)
    local ab = self:GetAbility()
    self.manacostIncreasePct = readSpecial(nil, ab, "manacost_increase_pct", 25)
    self.castSpeedSlowPct = readSpecial(nil, ab, "cast_speed_slow_pct", 25)
end
function modifier_evo_cursed_gloves_debuff.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MANACOST_PERCENTAGE_STACKING"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_CASTTIME_PERCENTAGE"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_TOOLTIP")
    }
end
function modifier_evo_cursed_gloves_debuff.prototype.GetModifierPercentageManacostStacking(self)
    return -(self.manacostIncreasePct or 25)
end
function modifier_evo_cursed_gloves_debuff.prototype.GetModifierPercentageCasttime(self)
    return -(self.castSpeedSlowPct or 25)
end
function modifier_evo_cursed_gloves_debuff.prototype.OnTooltip(self)
    return self.manacostIncreasePct or 25
end
modifier_evo_cursed_gloves_debuff = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_cursed_gloves_debuff")},
    modifier_evo_cursed_gloves_debuff
)
____exports.modifier_evo_cursed_gloves_debuff = modifier_evo_cursed_gloves_debuff
____exports.item_evo_dark_bashilium = __TS__Class()
local item_evo_dark_bashilium = ____exports.item_evo_dark_bashilium
item_evo_dark_bashilium.name = "item_evo_dark_bashilium"
__TS__ClassExtends(item_evo_dark_bashilium, BaseItem)
function item_evo_dark_bashilium.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_dark_bashilium_passive"
end
item_evo_dark_bashilium = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_dark_bashilium")},
    item_evo_dark_bashilium
)
____exports.item_evo_dark_bashilium = item_evo_dark_bashilium
____exports.modifier_evo_dark_bashilium_passive = __TS__Class()
local modifier_evo_dark_bashilium_passive = ____exports.modifier_evo_dark_bashilium_passive
modifier_evo_dark_bashilium_passive.name = "modifier_evo_dark_bashilium_passive"
__TS__ClassExtends(modifier_evo_dark_bashilium_passive, EvoCombatPassiveBase)
function modifier_evo_dark_bashilium_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_dark_bashilium_passive.prototype.initValues(self)
    local ab = self:GetAbility()
    self.bonusStrength = readSpecial(nil, ab, "bonus_strength", 16)
    self.bonusDamage = readSpecial(nil, ab, "bonus_damage", 34)
    self.bonusManaRegen = readSpecial(nil, ab, "bonus_mana_regen", 1.75)
    self.bashChanceMelee = readSpecial(nil, ab, "bash_chance_melee", 25)
    self.bashChanceRanged = readSpecial(nil, ab, "bash_chance_ranged", 10)
    self.bashDuration = readSpecial(nil, ab, "bash_duration", 0.8)
    self.bashDamage = readSpecial(nil, ab, "bash_damage", 120)
    self.bashCooldown = readSpecial(nil, ab, "bash_cooldown", 2.3)
end
function modifier_evo_dark_bashilium_passive.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MANA_REGEN_CONSTANT"),
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_ATTACK_LANDED")
    }
end
function modifier_evo_dark_bashilium_passive.prototype.GetModifierBonusStats_Strength(self)
    return self.bonusStrength or 16
end
function modifier_evo_dark_bashilium_passive.prototype.GetModifierPreAttack_BonusDamage(self)
    return self.bonusDamage or 34
end
function modifier_evo_dark_bashilium_passive.prototype.GetModifierConstantManaRegen(self)
    return self.bonusManaRegen or 1.75
end
function modifier_evo_dark_bashilium_passive.prototype.OnAttackLanded(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or event.attacker ~= parent or parent:IsIllusion() or isWardOrBioTurret(nil, parent) then
        return
    end
    if parent:HasItemInInventory("item_basher") or parent:HasItemInInventory("item_abyssal_blade") then
        return
    end
    if not ab or ab:IsNull() or not isPrimaryCopy(nil, parent, ab) or not ab:IsCooldownReady() or not isValidCombatTarget(nil, parent, event.target) then
        return
    end
    local chance = parent:IsRangedAttacker() and (self.bashChanceRanged or 10) or (self.bashChanceMelee or 25)
    if not RollPercentage(chance) then
        return
    end
    ab:StartCooldown(self.bashCooldown or 2.3)
    event.target:EmitSound("DOTA_Item.SkullBasher")
    local stunDur = (self.bashDuration or 0.8) * (1 - event.target:GetStatusResistance())
    event.target:AddNewModifier(parent, ab, "modifier_evo_dark_bashilium_stun", {duration = stunDur})
    ApplyDamage({
        victim = event.target,
        attacker = parent,
        ability = ab,
        damage = self.bashDamage or 120,
        damage_type = 1
    })
end
modifier_evo_dark_bashilium_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_dark_bashilium_passive")},
    modifier_evo_dark_bashilium_passive
)
____exports.modifier_evo_dark_bashilium_passive = modifier_evo_dark_bashilium_passive
____exports.modifier_evo_dark_bashilium_stun = __TS__Class()
local modifier_evo_dark_bashilium_stun = ____exports.modifier_evo_dark_bashilium_stun
modifier_evo_dark_bashilium_stun.name = "modifier_evo_dark_bashilium_stun"
__TS__ClassExtends(modifier_evo_dark_bashilium_stun, BaseModifier)
function modifier_evo_dark_bashilium_stun.prototype.IsHidden(self)
    return false
end
function modifier_evo_dark_bashilium_stun.prototype.IsDebuff(self)
    return true
end
function modifier_evo_dark_bashilium_stun.prototype.IsStunDebuff(self)
    return true
end
function modifier_evo_dark_bashilium_stun.prototype.IsPurgable(self)
    return false
end
function modifier_evo_dark_bashilium_stun.prototype.IsPurgeException(self)
    return true
end
function modifier_evo_dark_bashilium_stun.prototype.GetTexture(self)
    return "item_dark_bashilium"
end
function modifier_evo_dark_bashilium_stun.prototype.GetEffectName(self)
    return "particles/generic_gameplay/generic_stunned.vpcf"
end
function modifier_evo_dark_bashilium_stun.prototype.GetEffectAttachType(self)
    return 7
end
function modifier_evo_dark_bashilium_stun.prototype.CheckState(self)
    return {[dotaModifierState(nil, "MODIFIER_STATE_STUNNED")] = true}
end
function modifier_evo_dark_bashilium_stun.prototype.DeclareFunctions(self)
    return {dotaModifierFunction(nil, "MODIFIER_PROPERTY_OVERRIDE_ANIMATION")}
end
function modifier_evo_dark_bashilium_stun.prototype.GetOverrideAnimation(self)
    return 1509
end
modifier_evo_dark_bashilium_stun = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_dark_bashilium_stun")},
    modifier_evo_dark_bashilium_stun
)
____exports.modifier_evo_dark_bashilium_stun = modifier_evo_dark_bashilium_stun
____exports.item_evo_qanaghat = __TS__Class()
local item_evo_qanaghat = ____exports.item_evo_qanaghat
item_evo_qanaghat.name = "item_evo_qanaghat"
__TS__ClassExtends(item_evo_qanaghat, BaseItem)
function item_evo_qanaghat.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_qanaghat_passive"
end
function item_evo_qanaghat.prototype.OnSpellStart(self)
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
        "modifier_evo_qanaghat_active",
        {duration = self:GetSpecialValueFor("active_duration")}
    )
    caster:EmitSound("DOTA_Item.PhaseBoots.Activate")
end
item_evo_qanaghat = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_qanaghat")},
    item_evo_qanaghat
)
____exports.item_evo_qanaghat = item_evo_qanaghat
____exports.modifier_evo_qanaghat_passive = __TS__Class()
local modifier_evo_qanaghat_passive = ____exports.modifier_evo_qanaghat_passive
modifier_evo_qanaghat_passive.name = "modifier_evo_qanaghat_passive"
__TS__ClassExtends(modifier_evo_qanaghat_passive, EvoCombatPassiveBase)
function modifier_evo_qanaghat_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_qanaghat_passive.prototype.initValues(self)
    local ab = self:GetAbility()
    self.bonusAgility = readSpecial(nil, ab, "bonus_agility", 18)
    self.bonusAll = readSpecial(nil, ab, "bonus_all_stats", 4)
    self.bonusEvasion = readSpecial(nil, ab, "bonus_evasion", 20)
    self.bonusMoveSpeed = readSpecial(nil, ab, "bonus_move_speed", 20)
end
function modifier_evo_qanaghat_passive.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_EVASION_CONSTANT"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MOVESPEED_BONUS_CONSTANT")
    }
end
function modifier_evo_qanaghat_passive.prototype.GetModifierBonusStats_Strength(self)
    return self.bonusAll or 4
end
function modifier_evo_qanaghat_passive.prototype.GetModifierBonusStats_Agility(self)
    return (self.bonusAgility or 18) + (self.bonusAll or 4)
end
function modifier_evo_qanaghat_passive.prototype.GetModifierBonusStats_Intellect(self)
    return self.bonusAll or 4
end
function modifier_evo_qanaghat_passive.prototype.GetModifierEvasion_Constant(self)
    return self.bonusEvasion or 20
end
function modifier_evo_qanaghat_passive.prototype.GetModifierMoveSpeedBonus_Constant(self)
    return self.bonusMoveSpeed or 20
end
modifier_evo_qanaghat_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_qanaghat_passive")},
    modifier_evo_qanaghat_passive
)
____exports.modifier_evo_qanaghat_passive = modifier_evo_qanaghat_passive
____exports.modifier_evo_qanaghat_active = __TS__Class()
local modifier_evo_qanaghat_active = ____exports.modifier_evo_qanaghat_active
modifier_evo_qanaghat_active.name = "modifier_evo_qanaghat_active"
__TS__ClassExtends(modifier_evo_qanaghat_active, BaseModifier)
function modifier_evo_qanaghat_active.prototype.IsHidden(self)
    return false
end
function modifier_evo_qanaghat_active.prototype.IsDebuff(self)
    return false
end
function modifier_evo_qanaghat_active.prototype.IsPurgable(self)
    return true
end
function modifier_evo_qanaghat_active.prototype.GetTexture(self)
    return "item_evasion_wings"
end
function modifier_evo_qanaghat_active.prototype.OnCreated(self)
    self:initValues()
end
function modifier_evo_qanaghat_active.prototype.OnRefresh(self)
    self:initValues()
end
function modifier_evo_qanaghat_active.prototype.initValues(self)
    local ab = self:GetAbility()
    self.bonusMsPct = readSpecial(nil, ab, "active_movespeed_pct", 25)
    self.extendDuration = readSpecial(nil, ab, "evade_extend_duration", 1)
    self.extended = false
end
function modifier_evo_qanaghat_active.prototype.CheckState(self)
    return {[dotaModifierState(nil, "MODIFIER_STATE_NO_UNIT_COLLISION")] = true}
end
function modifier_evo_qanaghat_active.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE"),
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_ATTACK_FAIL")
    }
end
function modifier_evo_qanaghat_active.prototype.GetModifierMoveSpeedBonus_Percentage(self)
    return self.bonusMsPct or 25
end
function modifier_evo_qanaghat_active.prototype.OnAttackFail(self, event)
    if not IsServer() or self.extended then
        return
    end
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) or event.target ~= parent then
        return
    end
    local attacker = event.attacker
    if not isValidUnit(nil, attacker) or not attacker:IsRealHero() or attacker:GetTeamNumber() == parent:GetTeamNumber() then
        return
    end
    local failType = event.fail_type
    if failType ~= nil and (failType <= 0 or failType > 3) then
        return
    end
    self.extended = true
    self:SetDuration(
        self:GetRemainingTime() + (self.extendDuration or 1),
        true
    )
end
modifier_evo_qanaghat_active = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_qanaghat_active")},
    modifier_evo_qanaghat_active
)
____exports.modifier_evo_qanaghat_active = modifier_evo_qanaghat_active
____exports.item_evo_bijou = __TS__Class()
local item_evo_bijou = ____exports.item_evo_bijou
item_evo_bijou.name = "item_evo_bijou"
__TS__ClassExtends(item_evo_bijou, BaseItem)
function item_evo_bijou.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_bijou_passive"
end
item_evo_bijou = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_bijou")},
    item_evo_bijou
)
____exports.item_evo_bijou = item_evo_bijou
____exports.modifier_evo_bijou_passive = __TS__Class()
local modifier_evo_bijou_passive = ____exports.modifier_evo_bijou_passive
modifier_evo_bijou_passive.name = "modifier_evo_bijou_passive"
__TS__ClassExtends(modifier_evo_bijou_passive, EvoCombatPassiveBase)
function modifier_evo_bijou_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_bijou_passive.prototype.initValues(self)
    local ab = self:GetAbility()
    self.bonusHealth = readSpecial(nil, ab, "bonus_health", 250)
    self.bonusAll = readSpecial(nil, ab, "bonus_all_stats", 8)
    self.lifestealPct = readSpecial(nil, ab, "lifesteal_pct", 20)
    self.lifestealCreepsPct = readSpecial(nil, ab, "lifesteal_creeps_pct", 50)
    self.barrierDuration = readSpecial(nil, ab, "barrier_duration", 6)
end
function modifier_evo_bijou_passive.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_HEALTH_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_TAKEDAMAGE")
    }
end
function modifier_evo_bijou_passive.prototype.GetModifierHealthBonus(self)
    return self.bonusHealth or 250
end
function modifier_evo_bijou_passive.prototype.GetModifierBonusStats_Strength(self)
    return self.bonusAll or 8
end
function modifier_evo_bijou_passive.prototype.GetModifierBonusStats_Agility(self)
    return self.bonusAll or 8
end
function modifier_evo_bijou_passive.prototype.GetModifierBonusStats_Intellect(self)
    return self.bonusAll or 8
end
function modifier_evo_bijou_passive.prototype.OnTakeDamage(self, params)
    if not IsServer() or bit.band(params.damage_flags, 16) ~= 0 then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or params.attacker ~= parent or parent:IsIllusion() or isWardOrBioTurret(nil, parent) then
        return
    end
    if not ab or ab:IsNull() or not isPrimaryCopy(nil, parent, ab) or params.damage_category ~= 1 or params.damage <= 0 then
        return
    end
    local target = params.unit
    if not isValidUnit(nil, target) or target:IsBuilding() or target:IsOther() or target:GetTeamNumber() == parent:GetTeamNumber() then
        return
    end
    local isCreep = target:IsCreep() and not isHeroOrBoss(nil, target)
    local pct = (self.lifestealPct or 20) * (isCreep and (self.lifestealCreepsPct or 50) / 100 or 1)
    local healAmount = params.damage * (pct / 100)
    if healAmount <= 0 then
        return
    end
    local overheal = math.max(
        0,
        healAmount - math.max(
            0,
            parent:GetMaxHealth() - parent:GetHealth()
        )
    )
    parent:Heal(healAmount, ab)
    spawnLifestealFx(nil, parent)
    if overheal > 0 and parent:IsAlive() then
        parent:AddNewModifier(parent, ab, "modifier_evo_bijou_barrier", {duration = self.barrierDuration or 6, add_amount = overheal})
    end
end
modifier_evo_bijou_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_bijou_passive")},
    modifier_evo_bijou_passive
)
____exports.modifier_evo_bijou_passive = modifier_evo_bijou_passive
____exports.modifier_evo_bijou_barrier = __TS__Class()
local modifier_evo_bijou_barrier = ____exports.modifier_evo_bijou_barrier
modifier_evo_bijou_barrier.name = "modifier_evo_bijou_barrier"
__TS__ClassExtends(modifier_evo_bijou_barrier, BaseModifier)
function modifier_evo_bijou_barrier.prototype.IsHidden(self)
    return false
end
function modifier_evo_bijou_barrier.prototype.IsDebuff(self)
    return false
end
function modifier_evo_bijou_barrier.prototype.IsPurgable(self)
    return true
end
function modifier_evo_bijou_barrier.prototype.GetTexture(self)
    return "item_amulet_of_life"
end
function modifier_evo_bijou_barrier.prototype.OnCreated(self, params)
    self:initBarrier(params, true)
end
function modifier_evo_bijou_barrier.prototype.OnRefresh(self, params)
    self:initBarrier(params, false)
end
function modifier_evo_bijou_barrier.prototype.initBarrier(self, params, isNew)
    local parent = self:GetParent()
    local maxPct = readSpecial(
        nil,
        self:GetAbility(),
        "max_barrier_pct",
        20
    )
    self.maxBarrier = isValidUnit(nil, parent) and math.max(
        1,
        math.floor(parent:GetMaxHealth() * (maxPct / 100))
    ) or 0
    if not IsServer() or not isValidUnit(nil, parent) then
        return
    end
    self.remaining = math.min(
        self.maxBarrier,
        (isNew and 0 or (self.remaining or 0)) + math.max(0, params and params.add_amount or 0)
    )
    if self.remaining <= 0 then
        self:Destroy()
        return
    end
    self:SetStackCount(math.ceil(self.remaining))
    if isNew then
        registerBarrier(
            nil,
            parent,
            "evo_bijou",
            {
                kind = "universal",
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
end
function modifier_evo_bijou_barrier.prototype.OnDestroy(self)
    if IsServer() then
        unregisterBarrier(
            nil,
            self:GetParent(),
            "evo_bijou"
        )
    end
end
function modifier_evo_bijou_barrier.prototype.DeclareFunctions(self)
    return {dotaModifierFunction(nil, "MODIFIER_PROPERTY_INCOMING_DAMAGE_CONSTANT")}
end
function modifier_evo_bijou_barrier.prototype.GetModifierIncomingDamageConstant(self, event)
    if IsClient() then
        return event.report_max and (self.maxBarrier or 0) or self:GetStackCount()
    end
    if not IsServer() or self.remaining <= 0 or event.damage <= 0 then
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
modifier_evo_bijou_barrier = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_bijou_barrier")},
    modifier_evo_bijou_barrier
)
____exports.modifier_evo_bijou_barrier = modifier_evo_bijou_barrier
____exports.item_evo_arc_wand = __TS__Class()
local item_evo_arc_wand = ____exports.item_evo_arc_wand
item_evo_arc_wand.name = "item_evo_arc_wand"
__TS__ClassExtends(item_evo_arc_wand, BaseItem)
function item_evo_arc_wand.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_arc_wand_passive"
end
item_evo_arc_wand = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_arc_wand")},
    item_evo_arc_wand
)
____exports.item_evo_arc_wand = item_evo_arc_wand
____exports.modifier_evo_arc_wand_passive = __TS__Class()
local modifier_evo_arc_wand_passive = ____exports.modifier_evo_arc_wand_passive
modifier_evo_arc_wand_passive.name = "modifier_evo_arc_wand_passive"
__TS__ClassExtends(modifier_evo_arc_wand_passive, EvoCombatPassiveBase)
function modifier_evo_arc_wand_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_arc_wand_passive.prototype.initValues(self)
    local ab = self:GetAbility()
    self.bonusAll = readSpecial(nil, ab, "bonus_all_stats", 12)
    self.lifestealPct = readSpecial(nil, ab, "lifesteal_pct", 18)
    self.lifestealCreepsPct = readSpecial(nil, ab, "lifesteal_creeps_pct", 50)
    self.spellLifestealPct = readSpecial(nil, ab, "spell_lifesteal_pct", 18)
    self.crimsonHpThreshold = readSpecial(nil, ab, "crimson_hp_threshold", 45)
    self.crimsonAmpPct = readSpecial(nil, ab, "crimson_lifesteal_amp_pct", 25)
    self.lastFxTime = self.lastFxTime or -1
end
function modifier_evo_arc_wand_passive.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_TAKEDAMAGE")
    }
end
function modifier_evo_arc_wand_passive.prototype.GetModifierBonusStats_Strength(self)
    return self.bonusAll or 12
end
function modifier_evo_arc_wand_passive.prototype.GetModifierBonusStats_Agility(self)
    return self.bonusAll or 12
end
function modifier_evo_arc_wand_passive.prototype.GetModifierBonusStats_Intellect(self)
    return self.bonusAll or 12
end
function modifier_evo_arc_wand_passive.prototype.OnTakeDamage(self, params)
    if not IsServer() or bit.band(params.damage_flags, 16) ~= 0 then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or params.attacker ~= parent or parent:IsIllusion() or isWardOrBioTurret(nil, parent) then
        return
    end
    if not ab or ab:IsNull() or not isPrimaryCopy(nil, parent, ab) or params.damage <= 0 then
        return
    end
    local target = params.unit
    if not isValidUnit(nil, target) or target:IsBuilding() or target:IsOther() or target:GetTeamNumber() == parent:GetTeamNumber() then
        return
    end
    local pct = 0
    if params.damage_category == 1 then
        local isCreep = target:IsCreep() and not isHeroOrBoss(nil, target)
        pct = (self.lifestealPct or 18) * (isCreep and (self.lifestealCreepsPct or 50) / 100 or 1)
    elseif params.inflictor ~= nil and not params.inflictor:IsNull() and bit.band(
        params.damage_flags,
        bit.bor(4096, 32)
    ) == 0 then
        pct = self.spellLifestealPct or 18
    else
        return
    end
    if target:IsRealHero() and target:GetHealthPercent() < (self.crimsonHpThreshold or 45) then
        pct = pct * (1 + (self.crimsonAmpPct or 25) / 100)
    end
    local heal = params.damage * (pct / 100)
    if heal <= 0 then
        return
    end
    parent:Heal(heal, ab)
    local now = GameRules:GetDOTATime(false, false)
    if now - (self.lastFxTime or -1) >= 0.2 then
        self.lastFxTime = now
        spawnLifestealFx(nil, parent)
    end
end
modifier_evo_arc_wand_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_arc_wand_passive")},
    modifier_evo_arc_wand_passive
)
____exports.modifier_evo_arc_wand_passive = modifier_evo_arc_wand_passive
return ____exports
