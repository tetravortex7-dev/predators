local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local __TS__ClassExtends = ____lualib.__TS__ClassExtends
local __TS__DecorateLegacy = ____lualib.__TS__DecorateLegacy
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["11"] = 1,["12"] = 2,["13"] = 3,["14"] = 4,["15"] = 5,["16"] = 6,["17"] = 8,["18"] = 8,["19"] = 8,["20"] = 8,["21"] = 10,["22"] = 12,["23"] = 17,["25"] = 20,["26"] = 21,["27"] = 21,["29"] = 22,["30"] = 23,["31"] = 20,["32"] = 26,["33"] = 27,["34"] = 27,["36"] = 28,["38"] = 29,["39"] = 29,["40"] = 30,["41"] = 31,["42"] = 32,["44"] = 29,["47"] = 35,["48"] = 26,["49"] = 38,["50"] = 39,["51"] = 38,["52"] = 39,["53"] = 40,["54"] = 40,["55"] = 40,["56"] = 39,["57"] = 38,["58"] = 39,["60"] = 39,["61"] = 43,["62"] = 44,["63"] = 43,["64"] = 44,["65"] = 54,["66"] = 54,["67"] = 54,["68"] = 55,["69"] = 55,["70"] = 55,["71"] = 56,["72"] = 56,["73"] = 56,["74"] = 57,["75"] = 57,["76"] = 57,["77"] = 58,["78"] = 58,["79"] = 58,["80"] = 59,["81"] = 59,["82"] = 59,["83"] = 61,["84"] = 62,["85"] = 63,["88"] = 64,["89"] = 65,["90"] = 61,["91"] = 68,["92"] = 69,["93"] = 70,["94"] = 70,["96"] = 68,["97"] = 73,["98"] = 74,["99"] = 75,["100"] = 76,["101"] = 77,["102"] = 78,["103"] = 79,["104"] = 80,["105"] = 81,["106"] = 82,["107"] = 73,["108"] = 85,["109"] = 86,["110"] = 87,["113"] = 88,["114"] = 89,["115"] = 90,["116"] = 90,["117"] = 90,["118"] = 90,["119"] = 90,["120"] = 91,["121"] = 91,["122"] = 90,["123"] = 93,["124"] = 94,["125"] = 95,["126"] = 95,["129"] = 85,["130"] = 99,["131"] = 99,["132"] = 99,["134"] = 99,["135"] = 101,["136"] = 102,["137"] = 102,["138"] = 102,["139"] = 102,["140"] = 102,["141"] = 102,["142"] = 102,["143"] = 102,["144"] = 102,["145"] = 102,["146"] = 101,["147"] = 114,["148"] = 114,["149"] = 114,["150"] = 115,["151"] = 115,["152"] = 115,["153"] = 116,["154"] = 116,["155"] = 116,["156"] = 117,["157"] = 117,["158"] = 117,["159"] = 118,["160"] = 118,["161"] = 118,["162"] = 119,["163"] = 119,["164"] = 119,["165"] = 120,["166"] = 120,["167"] = 120,["168"] = 122,["169"] = 123,["172"] = 124,["173"] = 125,["174"] = 125,["175"] = 125,["176"] = 125,["177"] = 125,["180"] = 126,["183"] = 127,["186"] = 128,["187"] = 129,["189"] = 131,["191"] = 122,["192"] = 44,["193"] = 43,["194"] = 44,["196"] = 44,["197"] = 136,["198"] = 137,["199"] = 136,["200"] = 137,["201"] = 138,["202"] = 138,["203"] = 138,["204"] = 137,["205"] = 136,["206"] = 137,["208"] = 137,["209"] = 141,["210"] = 142,["211"] = 141,["212"] = 142,["213"] = 149,["214"] = 149,["215"] = 149,["216"] = 150,["217"] = 150,["218"] = 150,["219"] = 151,["220"] = 151,["221"] = 151,["222"] = 152,["223"] = 152,["224"] = 152,["225"] = 154,["226"] = 155,["227"] = 156,["230"] = 157,["231"] = 158,["232"] = 154,["233"] = 161,["234"] = 162,["235"] = 163,["236"] = 163,["238"] = 161,["239"] = 166,["240"] = 167,["241"] = 168,["242"] = 169,["243"] = 170,["244"] = 171,["245"] = 172,["246"] = 166,["247"] = 175,["248"] = 176,["249"] = 177,["250"] = 178,["253"] = 179,["254"] = 180,["256"] = 175,["257"] = 184,["258"] = 184,["259"] = 184,["261"] = 184,["262"] = 186,["263"] = 187,["266"] = 188,["267"] = 189,["270"] = 190,["271"] = 190,["272"] = 190,["273"] = 190,["274"] = 191,["275"] = 192,["276"] = 193,["277"] = 193,["279"] = 194,["280"] = 195,["281"] = 196,["282"] = 197,["283"] = 198,["286"] = 186,["287"] = 203,["288"] = 204,["289"] = 204,["290"] = 204,["291"] = 204,["292"] = 204,["293"] = 204,["294"] = 204,["295"] = 204,["296"] = 204,["297"] = 203,["298"] = 215,["299"] = 215,["300"] = 215,["301"] = 216,["302"] = 216,["303"] = 216,["304"] = 217,["305"] = 217,["306"] = 217,["307"] = 218,["308"] = 218,["309"] = 218,["310"] = 219,["311"] = 219,["312"] = 219,["313"] = 220,["314"] = 220,["315"] = 220,["316"] = 221,["317"] = 221,["318"] = 221,["319"] = 142,["320"] = 141,["321"] = 142,["323"] = 142,["324"] = 224,["325"] = 225,["326"] = 224,["327"] = 225,["328"] = 242,["329"] = 242,["330"] = 242,["331"] = 243,["332"] = 243,["333"] = 243,["334"] = 244,["335"] = 244,["336"] = 244,["337"] = 245,["338"] = 245,["339"] = 245,["340"] = 246,["341"] = 246,["342"] = 246,["343"] = 248,["344"] = 249,["345"] = 250,["346"] = 251,["347"] = 252,["348"] = 253,["349"] = 254,["350"] = 255,["351"] = 256,["352"] = 257,["353"] = 258,["356"] = 259,["357"] = 260,["358"] = 261,["359"] = 248,["360"] = 264,["361"] = 265,["362"] = 266,["363"] = 267,["364"] = 267,["365"] = 267,["367"] = 267,["368"] = 268,["369"] = 269,["370"] = 270,["371"] = 271,["372"] = 272,["373"] = 273,["376"] = 274,["377"] = 275,["378"] = 264,["379"] = 278,["380"] = 279,["381"] = 280,["382"] = 281,["383"] = 282,["384"] = 283,["385"] = 284,["386"] = 285,["387"] = 286,["388"] = 287,["389"] = 278,["390"] = 290,["391"] = 291,["392"] = 292,["393"] = 293,["396"] = 294,["397"] = 295,["400"] = 296,["401"] = 297,["402"] = 298,["403"] = 299,["404"] = 300,["405"] = 301,["408"] = 304,["409"] = 304,["410"] = 304,["411"] = 304,["412"] = 305,["413"] = 305,["415"] = 306,["416"] = 306,["418"] = 290,["419"] = 309,["420"] = 310,["421"] = 311,["424"] = 312,["425"] = 313,["426"] = 313,["427"] = 313,["428"] = 313,["429"] = 314,["430"] = 314,["431"] = 314,["432"] = 314,["433"] = 315,["434"] = 315,["435"] = 315,["436"] = 315,["437"] = 316,["438"] = 317,["439"] = 318,["442"] = 319,["443"] = 321,["444"] = 322,["445"] = 323,["446"] = 325,["447"] = 326,["448"] = 327,["449"] = 328,["450"] = 330,["451"] = 331,["452"] = 332,["453"] = 333,["454"] = 334,["455"] = 335,["456"] = 335,["457"] = 335,["458"] = 335,["459"] = 335,["460"] = 335,["461"] = 335,["462"] = 336,["463"] = 336,["464"] = 336,["465"] = 336,["466"] = 336,["467"] = 336,["468"] = 336,["470"] = 338,["471"] = 309,["472"] = 341,["473"] = 342,["474"] = 341,["475"] = 345,["476"] = 346,["477"] = 347,["478"] = 348,["479"] = 345,["480"] = 351,["481"] = 352,["484"] = 353,["485"] = 354,["486"] = 355,["487"] = 356,["488"] = 357,["490"] = 351,["491"] = 361,["492"] = 362,["493"] = 362,["494"] = 362,["495"] = 362,["496"] = 362,["497"] = 362,["498"] = 362,["499"] = 362,["500"] = 362,["501"] = 361,["502"] = 373,["503"] = 374,["504"] = 373,["505"] = 376,["506"] = 377,["507"] = 376,["508"] = 379,["509"] = 380,["510"] = 379,["511"] = 382,["512"] = 382,["513"] = 382,["514"] = 383,["515"] = 383,["516"] = 383,["517"] = 385,["518"] = 386,["521"] = 387,["522"] = 388,["525"] = 389,["528"] = 390,["529"] = 391,["532"] = 392,["533"] = 392,["534"] = 392,["535"] = 392,["536"] = 385,["537"] = 395,["538"] = 396,["541"] = 397,["542"] = 398,["543"] = 399,["546"] = 400,["547"] = 401,["550"] = 402,["551"] = 403,["554"] = 404,["555"] = 405,["556"] = 406,["559"] = 409,["562"] = 410,["563"] = 411,["564"] = 412,["565"] = 413,["566"] = 414,["567"] = 415,["568"] = 416,["569"] = 417,["570"] = 418,["572"] = 420,["573"] = 421,["576"] = 422,["577"] = 423,["578"] = 423,["579"] = 423,["580"] = 423,["581"] = 424,["582"] = 425,["583"] = 426,["584"] = 427,["585"] = 395,["586"] = 225,["587"] = 224,["588"] = 225,["590"] = 225});
local ____exports = {}
local ____dota_ts_adapter = require("lib.dota_ts_adapter")
local BaseItem = ____dota_ts_adapter.BaseItem
local BaseModifier = ____dota_ts_adapter.BaseModifier
local dotaModifierFunction = ____dota_ts_adapter.dotaModifierFunction
local registerItem = ____dota_ts_adapter.registerItem
local registerModifier = ____dota_ts_adapter.registerModifier
local ____item_helpers = require("items.item_helpers")
local EvoItemStateStore = ____item_helpers.EvoItemStateStore
local getPrimaryAttrExtraBonus = ____item_helpers.getPrimaryAttrExtraBonus
local isValidUnit = ____item_helpers.isValidUnit
local SCRIPT_PATH = "items/t5/evo_t5_signature_def_b"
for ____, modName in ipairs({"modifier_evo_codex_of_evolution_passive", "modifier_evo_tetragrammaton_passive", "modifier_evo_tetragrammaton_crown"}) do
    LinkLuaModifier(modName, SCRIPT_PATH, 0)
end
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
            local slotItem = unit:GetItemInSlot(slot)
            if slotItem and not slotItem:IsNull() and IsValidEntity(slotItem) and slotItem:GetAbilityName() == itemName then
                return slotItem == item
            end
            slot = slot + 1
        end
    end
    return false
end
____exports.item_evo_codex_of_evolution = __TS__Class()
local item_evo_codex_of_evolution = ____exports.item_evo_codex_of_evolution
item_evo_codex_of_evolution.name = "item_evo_codex_of_evolution"
__TS__ClassExtends(item_evo_codex_of_evolution, BaseItem)
function item_evo_codex_of_evolution.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_codex_of_evolution_passive"
end
item_evo_codex_of_evolution = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_codex_of_evolution")},
    item_evo_codex_of_evolution
)
____exports.item_evo_codex_of_evolution = item_evo_codex_of_evolution
____exports.modifier_evo_codex_of_evolution_passive = __TS__Class()
local modifier_evo_codex_of_evolution_passive = ____exports.modifier_evo_codex_of_evolution_passive
modifier_evo_codex_of_evolution_passive.name = "modifier_evo_codex_of_evolution_passive"
__TS__ClassExtends(modifier_evo_codex_of_evolution_passive, BaseModifier)
function modifier_evo_codex_of_evolution_passive.prototype.IsHidden(self)
    return self:GetStackCount() <= 0
end
function modifier_evo_codex_of_evolution_passive.prototype.IsDebuff(self)
    return false
end
function modifier_evo_codex_of_evolution_passive.prototype.IsPurgable(self)
    return false
end
function modifier_evo_codex_of_evolution_passive.prototype.RemoveOnDeath(self)
    return false
end
function modifier_evo_codex_of_evolution_passive.prototype.GetAttributes(self)
    return 2
end
function modifier_evo_codex_of_evolution_passive.prototype.GetTexture(self)
    return "item_spellbook"
end
function modifier_evo_codex_of_evolution_passive.prototype.OnCreated(self)
    self:initValues()
    if not IsServer() then
        return
    end
    self:syncLevelBonus()
    self:StartIntervalThink(0.25)
end
function modifier_evo_codex_of_evolution_passive.prototype.OnRefresh(self)
    self:initValues()
    if IsServer() then
        self:syncLevelBonus()
    end
end
function modifier_evo_codex_of_evolution_passive.prototype.initValues(self)
    local ab = self:GetAbility()
    self.bonusAll = readSpecial(nil, ab, "bonus_all_stats", 12)
    self.bonusHealth = readSpecial(nil, ab, "bonus_health", 250)
    self.bonusMana = readSpecial(nil, ab, "bonus_mana", 250)
    self.bonusManaRegen = readSpecial(nil, ab, "bonus_mana_regen", 5)
    self.manaPerKill = readSpecial(nil, ab, "mana_per_kill", 6)
    self.manaPerHeroKill = readSpecial(nil, ab, "mana_per_hero_kill", 150)
    self.levelsPerStat = readSpecial(nil, ab, "levels_per_stat", 2)
    self.maxLevelStats = readSpecial(nil, ab, "max_level_stats", 17)
end
function modifier_evo_codex_of_evolution_passive.prototype.syncLevelBonus(self)
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) then
        return
    end
    local step = math.max(1, self.levelsPerStat or 2)
    local cap = self.maxLevelStats or 17
    local next = not parent:IsIllusion() and isPrimaryItemCopy(
        nil,
        parent,
        self:GetAbility()
    ) and math.min(
        cap,
        math.floor(parent:GetLevel() / step)
    ) or 0
    if self:GetStackCount() ~= next then
        self:SetStackCount(next)
        if parent:IsHero() then
            parent:CalculateStatBonus(true)
        end
    end
end
function modifier_evo_codex_of_evolution_passive.prototype.OnIntervalThink(self)
    if IsServer() then
        self:syncLevelBonus()
    end
end
function modifier_evo_codex_of_evolution_passive.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_HEALTH_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MANA_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MANA_REGEN_CONSTANT"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_TOOLTIP"),
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_DEATH")
    }
end
function modifier_evo_codex_of_evolution_passive.prototype.GetModifierBonusStats_Strength(self)
    return (self.bonusAll or 12) + self:GetStackCount()
end
function modifier_evo_codex_of_evolution_passive.prototype.GetModifierBonusStats_Agility(self)
    return (self.bonusAll or 12) + self:GetStackCount()
end
function modifier_evo_codex_of_evolution_passive.prototype.GetModifierBonusStats_Intellect(self)
    return (self.bonusAll or 12) + self:GetStackCount()
end
function modifier_evo_codex_of_evolution_passive.prototype.GetModifierHealthBonus(self)
    return self.bonusHealth or 250
end
function modifier_evo_codex_of_evolution_passive.prototype.GetModifierManaBonus(self)
    return self.bonusMana or 250
end
function modifier_evo_codex_of_evolution_passive.prototype.GetModifierConstantManaRegen(self)
    return self.bonusManaRegen or 5
end
function modifier_evo_codex_of_evolution_passive.prototype.OnTooltip(self)
    return self:GetStackCount()
end
function modifier_evo_codex_of_evolution_passive.prototype.OnDeath(self, params)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) or parent:IsIllusion() or not isPrimaryItemCopy(
        nil,
        parent,
        self:GetAbility()
    ) then
        return
    end
    if params.attacker ~= parent or not isValidUnit(nil, params.unit) or params.unit == parent then
        return
    end
    if params.unit:IsReincarnating() then
        return
    end
    if params.unit:IsRealHero() and params.unit:GetTeamNumber() ~= parent:GetTeamNumber() then
        parent:GiveMana(self.manaPerHeroKill or 150)
    else
        parent:GiveMana(self.manaPerKill or 6)
    end
end
modifier_evo_codex_of_evolution_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_codex_of_evolution_passive")},
    modifier_evo_codex_of_evolution_passive
)
____exports.modifier_evo_codex_of_evolution_passive = modifier_evo_codex_of_evolution_passive
____exports.item_evo_tetragrammaton = __TS__Class()
local item_evo_tetragrammaton = ____exports.item_evo_tetragrammaton
item_evo_tetragrammaton.name = "item_evo_tetragrammaton"
__TS__ClassExtends(item_evo_tetragrammaton, BaseItem)
function item_evo_tetragrammaton.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_tetragrammaton_passive"
end
item_evo_tetragrammaton = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_tetragrammaton")},
    item_evo_tetragrammaton
)
____exports.item_evo_tetragrammaton = item_evo_tetragrammaton
____exports.modifier_evo_tetragrammaton_passive = __TS__Class()
local modifier_evo_tetragrammaton_passive = ____exports.modifier_evo_tetragrammaton_passive
modifier_evo_tetragrammaton_passive.name = "modifier_evo_tetragrammaton_passive"
__TS__ClassExtends(modifier_evo_tetragrammaton_passive, BaseModifier)
function modifier_evo_tetragrammaton_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_tetragrammaton_passive.prototype.IsPurgable(self)
    return false
end
function modifier_evo_tetragrammaton_passive.prototype.RemoveOnDeath(self)
    return false
end
function modifier_evo_tetragrammaton_passive.prototype.GetAttributes(self)
    return 2
end
function modifier_evo_tetragrammaton_passive.prototype.OnCreated(self)
    self:initValues()
    if not IsServer() then
        return
    end
    self:ensureCrownModifier()
    self:StartIntervalThink(0.5)
end
function modifier_evo_tetragrammaton_passive.prototype.OnRefresh(self)
    self:initValues()
    if IsServer() then
        self:ensureCrownModifier()
    end
end
function modifier_evo_tetragrammaton_passive.prototype.initValues(self)
    local ab = self:GetAbility()
    self.bonusAll = readSpecial(nil, ab, "bonus_all_stats", 35)
    self.bonusHealth = readSpecial(nil, ab, "bonus_health", 200)
    self.bonusMana = readSpecial(nil, ab, "bonus_mana", 200)
    self.bonusHpRegen = readSpecial(nil, ab, "bonus_hp_regen", 2.5)
    self.bonusManaRegen = readSpecial(nil, ab, "bonus_mana_regen", 2)
end
function modifier_evo_tetragrammaton_passive.prototype.ensureCrownModifier(self)
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or not ab or ab:IsNull() or not isPrimaryItemCopy(nil, parent, ab) then
        return
    end
    if not parent:HasModifier("modifier_evo_tetragrammaton_crown") then
        parent:AddNewModifier(parent, ab, "modifier_evo_tetragrammaton_crown", {})
    end
end
function modifier_evo_tetragrammaton_passive.prototype.OnIntervalThink(self)
    if IsServer() then
        self:ensureCrownModifier()
    end
end
function modifier_evo_tetragrammaton_passive.prototype.OnDestroy(self)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) then
        return
    end
    local remaining = __TS__ArrayFilter(
        parent:FindAllModifiersByName("modifier_evo_tetragrammaton_passive"),
        function(____, m) return m ~= self end
    )
    local crown = parent:FindModifierByName("modifier_evo_tetragrammaton_crown")
    if #remaining == 0 then
        if crown and not crown:IsNull() then
            crown:Destroy()
        end
    elseif crown and not crown:IsNull() and crown:GetAbility() == self:GetAbility() then
        crown:Destroy()
        local fallbackAb = remaining[1]:GetAbility()
        if fallbackAb and not fallbackAb:IsNull() then
            parent:AddNewModifier(parent, fallbackAb, "modifier_evo_tetragrammaton_crown", {})
        end
    end
end
function modifier_evo_tetragrammaton_passive.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_HEALTH_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MANA_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MANA_REGEN_CONSTANT")
    }
end
function modifier_evo_tetragrammaton_passive.prototype.GetModifierBonusStats_Strength(self)
    return self.bonusAll or 35
end
function modifier_evo_tetragrammaton_passive.prototype.GetModifierBonusStats_Agility(self)
    return self.bonusAll or 35
end
function modifier_evo_tetragrammaton_passive.prototype.GetModifierBonusStats_Intellect(self)
    return self.bonusAll or 35
end
function modifier_evo_tetragrammaton_passive.prototype.GetModifierHealthBonus(self)
    return self.bonusHealth or 200
end
function modifier_evo_tetragrammaton_passive.prototype.GetModifierManaBonus(self)
    return self.bonusMana or 200
end
function modifier_evo_tetragrammaton_passive.prototype.GetModifierConstantHealthRegen(self)
    return self.bonusHpRegen or 2.5
end
function modifier_evo_tetragrammaton_passive.prototype.GetModifierConstantManaRegen(self)
    return self.bonusManaRegen or 2
end
modifier_evo_tetragrammaton_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_tetragrammaton_passive")},
    modifier_evo_tetragrammaton_passive
)
____exports.modifier_evo_tetragrammaton_passive = modifier_evo_tetragrammaton_passive
____exports.modifier_evo_tetragrammaton_crown = __TS__Class()
local modifier_evo_tetragrammaton_crown = ____exports.modifier_evo_tetragrammaton_crown
modifier_evo_tetragrammaton_crown.name = "modifier_evo_tetragrammaton_crown"
__TS__ClassExtends(modifier_evo_tetragrammaton_crown, BaseModifier)
function modifier_evo_tetragrammaton_crown.prototype.IsHidden(self)
    return false
end
function modifier_evo_tetragrammaton_crown.prototype.IsDebuff(self)
    return false
end
function modifier_evo_tetragrammaton_crown.prototype.IsPurgable(self)
    return false
end
function modifier_evo_tetragrammaton_crown.prototype.RemoveOnDeath(self)
    return false
end
function modifier_evo_tetragrammaton_crown.prototype.GetTexture(self)
    return "item_tetragrammaton"
end
function modifier_evo_tetragrammaton_crown.prototype.OnCreated(self)
    self:initValues()
    self.recentDamaged = __TS__New(Map)
    self.syncPending = false
    self.extraStr = 0
    self.extraAgi = 0
    self.extraInt = 0
    self.suppressExtra = false
    self.lastBaseSig = ""
    self:SetHasCustomTransmitterData(true)
    if not IsServer() then
        return
    end
    self:syncFromStore(true)
    self:recalculatePrimaryBonus()
    self:StartIntervalThink(0.25)
end
function modifier_evo_tetragrammaton_crown.prototype.OnRefresh(self)
    self:initValues()
    self.recentDamaged = self.recentDamaged or __TS__New(Map)
    local ____self_syncPending_0 = self.syncPending
    if ____self_syncPending_0 == nil then
        ____self_syncPending_0 = false
    end
    self.syncPending = ____self_syncPending_0
    self.extraStr = self.extraStr or 0
    self.extraAgi = self.extraAgi or 0
    self.extraInt = self.extraInt or 0
    self.suppressExtra = false
    self.lastBaseSig = self.lastBaseSig or ""
    if not IsServer() then
        return
    end
    self:syncFromStore(false)
    self:recalculatePrimaryBonus()
end
function modifier_evo_tetragrammaton_crown.prototype.initValues(self)
    local ab = self:GetAbility()
    self.maxStacks = readSpecial(nil, ab, "max_stacks", 12)
    self.killStacks = readSpecial(nil, ab, "kill_stacks", 2)
    self.assistStacks = readSpecial(nil, ab, "assist_stacks", 1)
    self.statsPerStack = readSpecial(nil, ab, "stats_per_stack", 2)
    self.primaryPct = readSpecial(nil, ab, "primary_attr_pct", 8)
    self.universalPct = readSpecial(nil, ab, "universal_attr_pct", 6)
    self.assistRadius = readSpecial(nil, ab, "assist_radius", 1300)
    self.assistWindow = readSpecial(nil, ab, "assist_window", 15)
end
function modifier_evo_tetragrammaton_crown.prototype.syncFromStore(self, seedIfZero)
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
            saved = math.min(self.maxStacks or 12, itemCharges)
            EvoItemStateStore:setSavedChampionCharges(pid, saved)
        end
    end
    local clamped = math.min(
        self.maxStacks or 12,
        math.max(0, saved)
    )
    if self:GetStackCount() ~= clamped then
        self:SetStackCount(clamped)
    end
    if not parent:IsIllusion() and ab:GetCurrentCharges() ~= clamped then
        ab:SetCurrentCharges(clamped)
    end
end
function modifier_evo_tetragrammaton_crown.prototype.recalculatePrimaryBonus(self)
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) or not parent:IsHero() then
        return
    end
    local hero = parent
    local baseStr = math.max(
        0,
        math.floor(hero:GetStrength() - (self.extraStr or 0) + 0.5)
    )
    local baseAgi = math.max(
        0,
        math.floor(hero:GetAgility() - (self.extraAgi or 0) + 0.5)
    )
    local baseInt = math.max(
        0,
        math.floor(hero:GetIntellect(false) - (self.extraInt or 0) + 0.5)
    )
    local primary = hero:GetPrimaryAttribute()
    local sig = (((((tostring(baseStr) .. ":") .. tostring(baseAgi)) .. ":") .. tostring(baseInt)) .. ":") .. tostring(primary)
    if sig == self.lastBaseSig then
        return
    end
    self.lastBaseSig = sig
    local alive = hero:IsAlive()
    local prevHp = alive and hero:GetHealth() or 0
    local prevMana = alive and hero:GetMana() or 0
    self.suppressExtra = true
    hero:CalculateStatBonus(false)
    local extra = getPrimaryAttrExtraBonus(nil, hero, self.primaryPct or 8, self.universalPct or 6)
    self.suppressExtra = false
    self.extraStr = extra.str
    self.extraAgi = extra.agi
    self.extraInt = extra.int
    hero:CalculateStatBonus(false)
    if alive and hero:IsAlive() then
        hero:SetHealth(math.max(
            1,
            math.min(
                hero:GetMaxHealth(),
                prevHp
            )
        ))
        hero:SetMana(math.max(
            0,
            math.min(
                hero:GetMaxMana(),
                prevMana
            )
        ))
    end
    self:SendBuffRefreshToClients()
end
function modifier_evo_tetragrammaton_crown.prototype.AddCustomTransmitterData(self)
    return {extraStr = self.extraStr or 0, extraAgi = self.extraAgi or 0, extraInt = self.extraInt or 0}
end
function modifier_evo_tetragrammaton_crown.prototype.HandleCustomTransmitterData(self, data)
    self.extraStr = data.extraStr or 0
    self.extraAgi = data.extraAgi or 0
    self.extraInt = data.extraInt or 0
end
function modifier_evo_tetragrammaton_crown.prototype.OnIntervalThink(self)
    if not IsServer() then
        return
    end
    self:syncFromStore(false)
    self:recalculatePrimaryBonus()
    if self.syncPending then
        self.syncPending = false
        self:StartIntervalThink(0.25)
    end
end
function modifier_evo_tetragrammaton_crown.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_TOOLTIP"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_TOOLTIP2"),
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_TAKEDAMAGE"),
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_DEATH")
    }
end
function modifier_evo_tetragrammaton_crown.prototype.GetModifierBonusStats_Strength(self)
    return self:GetStackCount() * (self.statsPerStack or 2) + (self.suppressExtra and 0 or (self.extraStr or 0))
end
function modifier_evo_tetragrammaton_crown.prototype.GetModifierBonusStats_Agility(self)
    return self:GetStackCount() * (self.statsPerStack or 2) + (self.suppressExtra and 0 or (self.extraAgi or 0))
end
function modifier_evo_tetragrammaton_crown.prototype.GetModifierBonusStats_Intellect(self)
    return self:GetStackCount() * (self.statsPerStack or 2) + (self.suppressExtra and 0 or (self.extraInt or 0))
end
function modifier_evo_tetragrammaton_crown.prototype.OnTooltip(self)
    return self:GetStackCount() * (self.statsPerStack or 2)
end
function modifier_evo_tetragrammaton_crown.prototype.OnTooltip2(self)
    return (self.extraStr or 0) + (self.extraAgi or 0) + (self.extraInt or 0)
end
function modifier_evo_tetragrammaton_crown.prototype.OnTakeDamage(self, event)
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
function modifier_evo_tetragrammaton_crown.prototype.OnDeath(self, event)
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
        self.maxStacks or 12,
        EvoItemStateStore:getSavedChampionCharges(pid) + gain
    )
    EvoItemStateStore:setSavedChampionCharges(pid, next)
    ab:SetCurrentCharges(next)
    self:SetStackCount(next)
    self:recalculatePrimaryBonus()
end
modifier_evo_tetragrammaton_crown = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_tetragrammaton_crown")},
    modifier_evo_tetragrammaton_crown
)
____exports.modifier_evo_tetragrammaton_crown = modifier_evo_tetragrammaton_crown
return ____exports
