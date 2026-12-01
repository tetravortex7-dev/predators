local ____lualib = require("lualib_bundle")
local __TS__ArrayMap = ____lualib.__TS__ArrayMap
local Map = ____lualib.Map
local __TS__Class = ____lualib.__TS__Class
local __TS__ClassExtends = ____lualib.__TS__ClassExtends
local __TS__DecorateLegacy = ____lualib.__TS__DecorateLegacy
local __TS__New = ____lualib.__TS__New
local Set = ____lualib.Set
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["12"] = 1,["13"] = 1,["14"] = 1,["15"] = 1,["16"] = 1,["17"] = 1,["18"] = 1,["19"] = 2,["20"] = 2,["21"] = 2,["22"] = 2,["23"] = 2,["24"] = 4,["25"] = 5,["26"] = 5,["27"] = 5,["28"] = 5,["29"] = 5,["30"] = 5,["31"] = 6,["32"] = 6,["33"] = 6,["34"] = 8,["35"] = 8,["36"] = 8,["37"] = 8,["38"] = 8,["39"] = 8,["40"] = 8,["41"] = 8,["42"] = 15,["44"] = 17,["45"] = 18,["46"] = 18,["48"] = 19,["50"] = 20,["51"] = 20,["52"] = 21,["53"] = 22,["54"] = 22,["56"] = 20,["59"] = 24,["60"] = 17,["61"] = 27,["62"] = 28,["63"] = 27,["64"] = 31,["65"] = 41,["68"] = 42,["71"] = 43,["74"] = 45,["75"] = 46,["76"] = 47,["79"] = 48,["80"] = 50,["81"] = 51,["82"] = 52,["83"] = 53,["84"] = 54,["85"] = 54,["86"] = 54,["87"] = 54,["88"] = 54,["89"] = 55,["90"] = 31,["91"] = 58,["92"] = 59,["93"] = 58,["94"] = 59,["95"] = 60,["96"] = 60,["97"] = 60,["98"] = 62,["99"] = 63,["102"] = 64,["103"] = 65,["104"] = 66,["107"] = 67,["108"] = 68,["109"] = 68,["110"] = 68,["111"] = 68,["112"] = 68,["113"] = 68,["114"] = 68,["115"] = 68,["116"] = 68,["117"] = 62,["118"] = 79,["119"] = 80,["120"] = 80,["122"] = 81,["123"] = 82,["124"] = 82,["126"] = 83,["127"] = 84,["128"] = 85,["129"] = 85,["130"] = 85,["131"] = 85,["132"] = 85,["133"] = 86,["134"] = 88,["135"] = 88,["136"] = 88,["137"] = 88,["138"] = 88,["139"] = 89,["140"] = 89,["141"] = 89,["142"] = 89,["143"] = 89,["144"] = 89,["145"] = 91,["146"] = 92,["147"] = 93,["148"] = 93,["149"] = 93,["150"] = 93,["151"] = 93,["152"] = 93,["153"] = 93,["154"] = 94,["155"] = 79,["156"] = 59,["157"] = 58,["158"] = 59,["160"] = 59,["161"] = 98,["162"] = 99,["163"] = 98,["164"] = 99,["165"] = 103,["166"] = 103,["167"] = 103,["168"] = 104,["169"] = 104,["170"] = 104,["171"] = 105,["172"] = 105,["173"] = 105,["174"] = 106,["175"] = 106,["176"] = 106,["177"] = 107,["178"] = 108,["179"] = 109,["180"] = 109,["181"] = 110,["182"] = 110,["183"] = 111,["184"] = 111,["185"] = 107,["186"] = 113,["187"] = 113,["188"] = 113,["189"] = 114,["190"] = 115,["191"] = 114,["192"] = 117,["193"] = 117,["194"] = 117,["195"] = 118,["196"] = 118,["197"] = 118,["198"] = 119,["199"] = 120,["202"] = 121,["203"] = 121,["204"] = 122,["207"] = 123,["210"] = 124,["211"] = 125,["212"] = 126,["213"] = 126,["215"] = 127,["216"] = 128,["217"] = 128,["219"] = 129,["220"] = 129,["221"] = 129,["222"] = 129,["223"] = 129,["224"] = 129,["225"] = 129,["226"] = 129,["228"] = 119,["229"] = 99,["230"] = 98,["231"] = 99,["233"] = 99,["234"] = 133,["235"] = 134,["236"] = 133,["237"] = 134,["238"] = 135,["239"] = 135,["240"] = 135,["241"] = 136,["242"] = 136,["243"] = 136,["244"] = 137,["245"] = 137,["246"] = 137,["247"] = 138,["248"] = 138,["249"] = 138,["250"] = 139,["251"] = 139,["252"] = 139,["253"] = 140,["254"] = 140,["255"] = 140,["256"] = 134,["257"] = 133,["258"] = 134,["260"] = 134,["261"] = 143,["262"] = 143,["263"] = 143,["264"] = 145,["265"] = 145,["266"] = 145,["267"] = 146,["268"] = 146,["269"] = 146,["270"] = 147,["271"] = 147,["272"] = 147,["273"] = 148,["274"] = 148,["275"] = 148,["276"] = 149,["277"] = 149,["278"] = 149,["279"] = 149,["280"] = 149,["281"] = 149,["282"] = 149,["283"] = 149,["284"] = 150,["285"] = 150,["286"] = 150,["287"] = 151,["288"] = 151,["289"] = 151,["290"] = 152,["291"] = 152,["292"] = 152,["293"] = 155,["294"] = 156,["295"] = 155,["296"] = 156,["297"] = 157,["298"] = 157,["299"] = 157,["300"] = 156,["301"] = 155,["302"] = 156,["304"] = 156,["305"] = 160,["306"] = 161,["307"] = 160,["308"] = 161,["309"] = 165,["310"] = 165,["311"] = 165,["312"] = 166,["313"] = 166,["314"] = 166,["315"] = 167,["316"] = 167,["317"] = 167,["318"] = 168,["319"] = 168,["320"] = 168,["321"] = 169,["322"] = 169,["323"] = 169,["324"] = 169,["325"] = 170,["326"] = 170,["327"] = 170,["328"] = 170,["329"] = 171,["330"] = 172,["331"] = 173,["332"] = 173,["333"] = 174,["334"] = 174,["335"] = 175,["336"] = 175,["337"] = 176,["338"] = 171,["339"] = 178,["340"] = 179,["341"] = 179,["342"] = 179,["343"] = 179,["344"] = 179,["345"] = 179,["346"] = 179,["347"] = 178,["348"] = 181,["349"] = 181,["350"] = 181,["351"] = 182,["352"] = 182,["353"] = 182,["354"] = 183,["355"] = 183,["356"] = 183,["357"] = 184,["358"] = 184,["359"] = 184,["360"] = 185,["361"] = 186,["364"] = 187,["365"] = 187,["366"] = 188,["369"] = 189,["372"] = 190,["373"] = 190,["374"] = 190,["375"] = 190,["376"] = 190,["377"] = 190,["378"] = 190,["379"] = 190,["380"] = 190,["381"] = 190,["382"] = 190,["383"] = 185,["384"] = 161,["385"] = 160,["386"] = 161,["388"] = 161,["389"] = 194,["390"] = 195,["391"] = 194,["392"] = 195,["393"] = 196,["394"] = 196,["395"] = 196,["396"] = 197,["397"] = 197,["398"] = 197,["399"] = 195,["400"] = 194,["401"] = 195,["403"] = 195,["404"] = 200,["405"] = 201,["406"] = 200,["407"] = 201,["408"] = 202,["409"] = 202,["410"] = 202,["411"] = 204,["412"] = 205,["413"] = 205,["415"] = 206,["416"] = 207,["417"] = 207,["419"] = 208,["420"] = 209,["421"] = 209,["422"] = 209,["423"] = 209,["424"] = 209,["425"] = 209,["426"] = 209,["427"] = 209,["429"] = 210,["430"] = 211,["431"] = 212,["432"] = 212,["435"] = 214,["436"] = 204,["437"] = 201,["438"] = 200,["439"] = 201,["441"] = 201,["442"] = 218,["443"] = 219,["444"] = 218,["445"] = 219,["446"] = 227,["447"] = 227,["448"] = 227,["449"] = 228,["450"] = 228,["451"] = 228,["452"] = 229,["453"] = 229,["454"] = 229,["455"] = 230,["456"] = 230,["457"] = 230,["458"] = 231,["459"] = 231,["460"] = 231,["461"] = 231,["462"] = 231,["463"] = 232,["464"] = 232,["465"] = 232,["466"] = 232,["467"] = 232,["468"] = 234,["469"] = 235,["470"] = 236,["471"] = 236,["472"] = 237,["473"] = 237,["474"] = 238,["475"] = 238,["476"] = 239,["477"] = 239,["478"] = 240,["479"] = 240,["480"] = 241,["481"] = 241,["482"] = 242,["483"] = 242,["484"] = 234,["485"] = 245,["486"] = 246,["487"] = 246,["488"] = 247,["491"] = 248,["492"] = 248,["493"] = 248,["494"] = 248,["495"] = 248,["496"] = 248,["497"] = 248,["498"] = 248,["499"] = 248,["500"] = 248,["501"] = 248,["502"] = 245,["503"] = 251,["504"] = 252,["505"] = 252,["506"] = 252,["507"] = 252,["508"] = 252,["509"] = 252,["510"] = 252,["511"] = 252,["512"] = 252,["513"] = 252,["514"] = 252,["515"] = 251,["516"] = 259,["517"] = 259,["518"] = 259,["519"] = 260,["520"] = 260,["521"] = 260,["522"] = 261,["523"] = 261,["524"] = 261,["525"] = 262,["526"] = 262,["527"] = 262,["528"] = 263,["529"] = 264,["530"] = 265,["531"] = 265,["532"] = 265,["533"] = 265,["534"] = 265,["535"] = 265,["537"] = 266,["538"] = 263,["539"] = 268,["540"] = 269,["541"] = 269,["543"] = 270,["544"] = 271,["545"] = 271,["547"] = 272,["548"] = 272,["549"] = 268,["550"] = 275,["551"] = 276,["554"] = 277,["555"] = 277,["556"] = 278,["559"] = 279,["562"] = 280,["565"] = 282,["566"] = 283,["567"] = 284,["568"] = 285,["569"] = 286,["570"] = 287,["571"] = 288,["572"] = 290,["573"] = 290,["574"] = 290,["575"] = 290,["576"] = 290,["577"] = 290,["578"] = 290,["579"] = 293,["580"] = 293,["581"] = 293,["582"] = 290,["583"] = 290,["584"] = 290,["585"] = 290,["586"] = 296,["587"] = 297,["588"] = 298,["589"] = 298,["590"] = 298,["591"] = 298,["592"] = 299,["593"] = 300,["594"] = 302,["596"] = 303,["599"] = 304,["600"] = 304,["602"] = 305,["603"] = 306,["604"] = 307,["605"] = 308,["606"] = 309,["607"] = 309,["610"] = 311,["611"] = 312,["612"] = 312,["613"] = 312,["614"] = 312,["615"] = 312,["616"] = 312,["617"] = 312,["618"] = 312,["619"] = 312,["620"] = 312,["621"] = 316,["625"] = 275,["626"] = 320,["627"] = 321,["630"] = 322,["631"] = 322,["632"] = 323,["635"] = 324,["636"] = 320,["637"] = 327,["638"] = 328,["639"] = 328,["641"] = 328,["644"] = 327,["645"] = 219,["646"] = 218,["647"] = 219,["649"] = 219,["650"] = 332,["651"] = 333,["652"] = 332,["653"] = 333,["654"] = 334,["655"] = 334,["656"] = 334,["657"] = 335,["658"] = 335,["659"] = 335,["660"] = 333,["661"] = 332,["662"] = 333,["664"] = 333});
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
local destroyTargetBarriers = ____item_helpers.destroyTargetBarriers
local isValidUnit = ____item_helpers.isValidUnit
local isWardOrBioTurret = ____item_helpers.isWardOrBioTurret
local SCRIPT_PATH = "items/t5/evo_t5_signature_off_b"
local function df(____, names)
    return __TS__ArrayMap(
        names,
        function(____, n) return dotaModifierFunction(nil, n) end
    )
end
local function readSpecial(____, ab, key, fallback)
    return (not ab or ab:IsNull()) and fallback or (ab:GetSpecialValueFor(key) ~= 0 and ab:GetSpecialValueFor(key) or fallback)
end
for ____, modName in ipairs({
    "modifier_evo_thors_hammer_passive",
    "modifier_evo_thors_hammer_break",
    "modifier_evo_boomerang_of_luck_passive",
    "modifier_evo_boomerang_of_luck_speed",
    "modifier_evo_polar_spear_passive",
    "modifier_evo_polar_spear_speed"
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
local function isValidCombatTarget(self, parent, target)
    return isValidUnit(nil, target) and target:IsAlive() and not target:IsBuilding() and not target:IsOther() and target:GetTeamNumber() ~= parent:GetTeamNumber()
end
local function tryApplyRangedKnockbackAndSpeed(self, parent, target, ab, targetIcd, dist, msDur, icd, speedModName)
    if not isValidUnit(nil, parent) or parent:IsIllusion() or isWardOrBioTurret(nil, parent) or not parent:IsRangedAttacker() then
        return
    end
    if not isValidUnit(nil, target) or not target:IsAlive() or not target:IsRealHero() or target:GetTeamNumber() == parent:GetTeamNumber() then
        return
    end
    if target:IsInvulnerable() or target:IsOutOfGame() then
        return
    end
    local now = GameRules:GetDOTATime(false, false)
    local tIdx = target:entindex()
    if now - (targetIcd:get(tIdx) or -999) < icd then
        return
    end
    targetIcd:set(tIdx, now)
    local targetPos = target:GetAbsOrigin()
    local dir = targetPos - parent:GetAbsOrigin()
    dir.z = 0
    local norm = dir:Length2D() > 0.001 and dir:Normalized() or parent:GetForwardVector()
    FindClearSpaceForUnit(
        target,
        Vector(targetPos.x + norm.x * dist, targetPos.y + norm.y * dist, targetPos.z),
        true
    )
    parent:AddNewModifier(parent, ab, speedModName, {duration = msDur})
end
____exports.item_evo_thors_hammer = __TS__Class()
local item_evo_thors_hammer = ____exports.item_evo_thors_hammer
item_evo_thors_hammer.name = "item_evo_thors_hammer"
__TS__ClassExtends(item_evo_thors_hammer, BaseItem)
function item_evo_thors_hammer.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_thors_hammer_passive"
end
function item_evo_thors_hammer.prototype.OnSpellStart(self)
    if not IsServer() then
        return
    end
    local caster = self:GetCaster()
    local target = self:GetCursorTarget()
    if not isValidUnit(nil, caster) or not isValidUnit(nil, target) or not target:IsAlive() then
        return
    end
    caster:EmitSound("DOTA_Item.HavocHammer.Cast")
    ProjectileManager:CreateTrackingProjectile({
        Target = target,
        Source = caster,
        Ability = self,
        EffectName = "particles/items2_fx/khanda_break_projectileshot_projectile.vpcf",
        iMoveSpeed = readSpecial(nil, self, "projectile_speed", 1600),
        bDodgeable = true,
        bProvidesVision = false
    })
end
function item_evo_thors_hammer.prototype.OnProjectileHit(self, target, _location)
    if not IsServer() then
        return true
    end
    local caster = self:GetCaster()
    if not isValidUnit(nil, caster) or not isValidUnit(nil, target) or not target:IsAlive() or target:TriggerSpellAbsorb(self) then
        return true
    end
    target:EmitSound("DOTA_Item.SilverEdge.Target")
    local pfx = ParticleManager:CreateParticle("particles/items5_fx/havoc_hammer.vpcf", 1, target)
    ParticleManager:SetParticleControl(
        pfx,
        1,
        Vector(250, 250, 250)
    )
    ParticleManager:ReleaseParticleIndex(pfx)
    destroyTargetBarriers(
        nil,
        target,
        readSpecial(nil, self, "active_barrier_destroy", 500)
    )
    target:AddNewModifier(
        caster,
        self,
        "modifier_evo_thors_hammer_break",
        {duration = readSpecial(nil, self, "break_duration", 3)}
    )
    local str = caster:IsHero() and caster:GetStrength() or 0
    local dmg = readSpecial(nil, self, "active_base_damage", 120) + str * (readSpecial(nil, self, "active_str_pct", 100) / 100)
    ApplyDamage({
        victim = target,
        attacker = caster,
        ability = self,
        damage = dmg,
        damage_type = 1
    })
    return true
end
item_evo_thors_hammer = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_thors_hammer")},
    item_evo_thors_hammer
)
____exports.item_evo_thors_hammer = item_evo_thors_hammer
____exports.modifier_evo_thors_hammer_passive = __TS__Class()
local modifier_evo_thors_hammer_passive = ____exports.modifier_evo_thors_hammer_passive
modifier_evo_thors_hammer_passive.name = "modifier_evo_thors_hammer_passive"
__TS__ClassExtends(modifier_evo_thors_hammer_passive, BaseModifier)
function modifier_evo_thors_hammer_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_thors_hammer_passive.prototype.IsPurgable(self)
    return false
end
function modifier_evo_thors_hammer_passive.prototype.RemoveOnDeath(self)
    return false
end
function modifier_evo_thors_hammer_passive.prototype.GetAttributes(self)
    return 2
end
function modifier_evo_thors_hammer_passive.prototype.OnCreated(self)
    local ab = self:GetAbility()
    self.bonusDamage = readSpecial(nil, ab, "bonus_damage", 55)
    self.bonusStrength = readSpecial(nil, ab, "bonus_strength", 24)
    self.shatterMeleePct = readSpecial(nil, ab, "shatter_melee_pct", 5)
    self.shatterRangedPct = readSpecial(nil, ab, "shatter_ranged_pct", 3)
    self.shatterCreepCap = readSpecial(nil, ab, "shatter_creep_cap", 80)
    self.barrierBonusPct = readSpecial(nil, ab, "barrier_bonus_pct", 80)
end
function modifier_evo_thors_hammer_passive.prototype.OnRefresh(self)
    self:OnCreated()
end
function modifier_evo_thors_hammer_passive.prototype.DeclareFunctions(self)
    return df(nil, {"MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE", "MODIFIER_PROPERTY_STATS_STRENGTH_BONUS", "MODIFIER_EVENT_ON_ATTACK_LANDED"})
end
function modifier_evo_thors_hammer_passive.prototype.GetModifierPreAttack_BonusDamage(self)
    return self.bonusDamage or 55
end
function modifier_evo_thors_hammer_passive.prototype.GetModifierBonusStats_Strength(self)
    return self.bonusStrength or 24
end
function modifier_evo_thors_hammer_passive.prototype.OnAttackLanded(self, event)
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
    local pct = parent:IsRangedAttacker() and (self.shatterRangedPct or 3) or (self.shatterMeleePct or 5)
    local shatterDmg = event.target:GetHealth() * (pct / 100)
    if not event.target:IsRealHero() then
        shatterDmg = math.min(shatterDmg, self.shatterCreepCap or 80)
    end
    local totalDmg = (event.damage > 0 and event.damage or (event.original_damage or 0)) + math.max(0, shatterDmg)
    if totalDmg > 0 then
        applyBonusBarrierDamage(nil, event.target, totalDmg * ((self.barrierBonusPct or 80) / 100), "any")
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
modifier_evo_thors_hammer_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_thors_hammer_passive")},
    modifier_evo_thors_hammer_passive
)
____exports.modifier_evo_thors_hammer_passive = modifier_evo_thors_hammer_passive
____exports.modifier_evo_thors_hammer_break = __TS__Class()
local modifier_evo_thors_hammer_break = ____exports.modifier_evo_thors_hammer_break
modifier_evo_thors_hammer_break.name = "modifier_evo_thors_hammer_break"
__TS__ClassExtends(modifier_evo_thors_hammer_break, BaseModifier)
function modifier_evo_thors_hammer_break.prototype.IsHidden(self)
    return false
end
function modifier_evo_thors_hammer_break.prototype.IsDebuff(self)
    return true
end
function modifier_evo_thors_hammer_break.prototype.IsPurgable(self)
    return false
end
function modifier_evo_thors_hammer_break.prototype.IsPurgeException(self)
    return false
end
function modifier_evo_thors_hammer_break.prototype.GetTexture(self)
    return "item_thors_hammer"
end
function modifier_evo_thors_hammer_break.prototype.CheckState(self)
    return {[dotaModifierState(nil, "MODIFIER_STATE_PASSIVES_DISABLED")] = true}
end
modifier_evo_thors_hammer_break = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_thors_hammer_break")},
    modifier_evo_thors_hammer_break
)
____exports.modifier_evo_thors_hammer_break = modifier_evo_thors_hammer_break
local EvoSpeedBuffBase = __TS__Class()
EvoSpeedBuffBase.name = "EvoSpeedBuffBase"
__TS__ClassExtends(EvoSpeedBuffBase, BaseModifier)
function EvoSpeedBuffBase.prototype.getDefaultMs(self)
    return 6
end
function EvoSpeedBuffBase.prototype.IsHidden(self)
    return false
end
function EvoSpeedBuffBase.prototype.IsDebuff(self)
    return false
end
function EvoSpeedBuffBase.prototype.IsPurgable(self)
    return true
end
function EvoSpeedBuffBase.prototype.OnCreated(self)
    self.msPct = readSpecial(
        nil,
        self:GetAbility(),
        "ms_buff_pct",
        self:getDefaultMs()
    )
end
function EvoSpeedBuffBase.prototype.OnRefresh(self)
    self:OnCreated()
end
function EvoSpeedBuffBase.prototype.DeclareFunctions(self)
    return df(nil, {"MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE"})
end
function EvoSpeedBuffBase.prototype.GetModifierMoveSpeedBonus_Percentage(self)
    return self.msPct or self:getDefaultMs()
end
____exports.item_evo_boomerang_of_luck = __TS__Class()
local item_evo_boomerang_of_luck = ____exports.item_evo_boomerang_of_luck
item_evo_boomerang_of_luck.name = "item_evo_boomerang_of_luck"
__TS__ClassExtends(item_evo_boomerang_of_luck, BaseItem)
function item_evo_boomerang_of_luck.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_boomerang_of_luck_passive"
end
item_evo_boomerang_of_luck = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_boomerang_of_luck")},
    item_evo_boomerang_of_luck
)
____exports.item_evo_boomerang_of_luck = item_evo_boomerang_of_luck
____exports.modifier_evo_boomerang_of_luck_passive = __TS__Class()
local modifier_evo_boomerang_of_luck_passive = ____exports.modifier_evo_boomerang_of_luck_passive
modifier_evo_boomerang_of_luck_passive.name = "modifier_evo_boomerang_of_luck_passive"
__TS__ClassExtends(modifier_evo_boomerang_of_luck_passive, BaseModifier)
function modifier_evo_boomerang_of_luck_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_boomerang_of_luck_passive.prototype.IsPurgable(self)
    return false
end
function modifier_evo_boomerang_of_luck_passive.prototype.RemoveOnDeath(self)
    return false
end
function modifier_evo_boomerang_of_luck_passive.prototype.GetAttributes(self)
    return 2
end
function modifier_evo_boomerang_of_luck_passive.prototype.OnCreated(self)
    self:initValues()
    self.targetIcd = __TS__New(Map)
end
function modifier_evo_boomerang_of_luck_passive.prototype.OnRefresh(self)
    self:initValues()
    self.targetIcd = self.targetIcd or __TS__New(Map)
end
function modifier_evo_boomerang_of_luck_passive.prototype.initValues(self)
    local ab = self:GetAbility()
    self.bonusAgility = readSpecial(nil, ab, "bonus_agility", 16)
    self.bonusDamage = readSpecial(nil, ab, "bonus_damage", 15)
    self.bonusAttackSpeed = readSpecial(nil, ab, "bonus_attack_speed", 30)
    self.bonusMoveSpeedPct = readSpecial(nil, ab, "bonus_move_speed_pct", 10)
    self.knockbackDist = readSpecial(nil, ab, "knockback_distance", 50)
    self.msBuffDuration = readSpecial(nil, ab, "ms_buff_duration", 2)
    self.knockbackIcd = readSpecial(nil, ab, "knockback_icd", 2.5)
end
function modifier_evo_boomerang_of_luck_passive.prototype.DeclareFunctions(self)
    return df(nil, {
        "MODIFIER_PROPERTY_STATS_AGILITY_BONUS",
        "MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE",
        "MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT",
        "MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE",
        "MODIFIER_EVENT_ON_ATTACK_LANDED"
    })
end
function modifier_evo_boomerang_of_luck_passive.prototype.GetModifierBonusStats_Agility(self)
    return self.bonusAgility or 16
end
function modifier_evo_boomerang_of_luck_passive.prototype.GetModifierPreAttack_BonusDamage(self)
    return self.bonusDamage or 15
end
function modifier_evo_boomerang_of_luck_passive.prototype.GetModifierAttackSpeedBonus_Constant(self)
    return self.bonusAttackSpeed or 30
end
function modifier_evo_boomerang_of_luck_passive.prototype.GetModifierMoveSpeedBonus_Percentage(self)
    return self.bonusMoveSpeedPct or 10
end
function modifier_evo_boomerang_of_luck_passive.prototype.OnAttackLanded(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or not ab or ab:IsNull() or event.attacker ~= parent or not isPrimaryCopy(nil, parent, ab) then
        return
    end
    if parent:HasItemInInventory("item_evo_polar_spear") then
        return
    end
    tryApplyRangedKnockbackAndSpeed(
        nil,
        parent,
        event.target,
        ab,
        self.targetIcd,
        self.knockbackDist or 50,
        self.msBuffDuration or 2,
        self.knockbackIcd or 2.5,
        "modifier_evo_boomerang_of_luck_speed"
    )
end
modifier_evo_boomerang_of_luck_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_boomerang_of_luck_passive")},
    modifier_evo_boomerang_of_luck_passive
)
____exports.modifier_evo_boomerang_of_luck_passive = modifier_evo_boomerang_of_luck_passive
____exports.modifier_evo_boomerang_of_luck_speed = __TS__Class()
local modifier_evo_boomerang_of_luck_speed = ____exports.modifier_evo_boomerang_of_luck_speed
modifier_evo_boomerang_of_luck_speed.name = "modifier_evo_boomerang_of_luck_speed"
__TS__ClassExtends(modifier_evo_boomerang_of_luck_speed, EvoSpeedBuffBase)
function modifier_evo_boomerang_of_luck_speed.prototype.getDefaultMs(self)
    return 6
end
function modifier_evo_boomerang_of_luck_speed.prototype.GetTexture(self)
    return "item_boomerang_of_luck"
end
modifier_evo_boomerang_of_luck_speed = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_boomerang_of_luck_speed")},
    modifier_evo_boomerang_of_luck_speed
)
____exports.modifier_evo_boomerang_of_luck_speed = modifier_evo_boomerang_of_luck_speed
____exports.item_evo_polar_spear = __TS__Class()
local item_evo_polar_spear = ____exports.item_evo_polar_spear
item_evo_polar_spear.name = "item_evo_polar_spear"
__TS__ClassExtends(item_evo_polar_spear, BaseItem)
function item_evo_polar_spear.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_polar_spear_passive"
end
function item_evo_polar_spear.prototype.OnProjectileHit_ExtraData(self, target, _location, extraData)
    if not IsServer() then
        return true
    end
    local caster = self:GetCaster()
    if not isValidUnit(nil, caster) or not caster:IsRangedAttacker() or not isValidCombatTarget(nil, caster, target) then
        return true
    end
    local dmg = extraData.dmg or 30
    if dmg > 0 then
        ApplyDamage({
            victim = target,
            attacker = caster,
            ability = self,
            damage = dmg,
            damage_type = 1
        })
    end
    if caster:IsAlive() and target:IsAlive() and target:IsRealHero() then
        local passive = caster:FindModifierByName("modifier_evo_polar_spear_passive")
        if passive and not passive:IsNull() then
            passive:applyKnockbackAndSpeed(target)
        end
    end
    return true
end
item_evo_polar_spear = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_polar_spear")},
    item_evo_polar_spear
)
____exports.item_evo_polar_spear = item_evo_polar_spear
____exports.modifier_evo_polar_spear_passive = __TS__Class()
local modifier_evo_polar_spear_passive = ____exports.modifier_evo_polar_spear_passive
modifier_evo_polar_spear_passive.name = "modifier_evo_polar_spear_passive"
__TS__ClassExtends(modifier_evo_polar_spear_passive, BaseModifier)
function modifier_evo_polar_spear_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_polar_spear_passive.prototype.IsPurgable(self)
    return false
end
function modifier_evo_polar_spear_passive.prototype.RemoveOnDeath(self)
    return false
end
function modifier_evo_polar_spear_passive.prototype.GetAttributes(self)
    return 2
end
function modifier_evo_polar_spear_passive.prototype.OnCreated(self)
    self:initValues()
    self.targetIcd = __TS__New(Map)
    self.proccedRecords = __TS__New(Set)
end
function modifier_evo_polar_spear_passive.prototype.OnRefresh(self)
    self:initValues()
    self.targetIcd = self.targetIcd or __TS__New(Map)
    self.proccedRecords = self.proccedRecords or __TS__New(Set)
end
function modifier_evo_polar_spear_passive.prototype.initValues(self)
    local ab = self:GetAbility()
    self.bonusAgility = readSpecial(nil, ab, "bonus_agility", 32)
    self.bonusDamage = readSpecial(nil, ab, "bonus_damage", 40)
    self.bonusAttackSpeed = readSpecial(nil, ab, "bonus_attack_speed", 35)
    self.bonusMoveSpeedPct = readSpecial(nil, ab, "bonus_move_speed_pct", 10)
    self.rangedAttackRange = readSpecial(nil, ab, "ranged_attack_range", 100)
    self.volleyChance = readSpecial(nil, ab, "volley_chance", 35)
    self.volleyCount = readSpecial(nil, ab, "volley_count", 2)
    self.volleyRangeBonus = readSpecial(nil, ab, "volley_range_bonus", 150)
    self.volleyAngle = readSpecial(nil, ab, "volley_angle", 120)
    self.volleyBonusDamage = readSpecial(nil, ab, "volley_bonus_damage", 30)
    self.volleyDamagePct = readSpecial(nil, ab, "volley_damage_pct", 80)
    self.knockbackDist = readSpecial(nil, ab, "knockback_distance", 65)
    self.msBuffDuration = readSpecial(nil, ab, "ms_buff_duration", 2)
    self.knockbackIcd = readSpecial(nil, ab, "knockback_icd", 2.2)
end
function modifier_evo_polar_spear_passive.prototype.applyKnockbackAndSpeed(self, target)
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or not ab or ab:IsNull() then
        return
    end
    tryApplyRangedKnockbackAndSpeed(
        nil,
        parent,
        target,
        ab,
        self.targetIcd,
        self.knockbackDist or 65,
        self.msBuffDuration or 2,
        self.knockbackIcd or 2.2,
        "modifier_evo_polar_spear_speed"
    )
end
function modifier_evo_polar_spear_passive.prototype.DeclareFunctions(self)
    return df(nil, {
        "MODIFIER_PROPERTY_STATS_AGILITY_BONUS",
        "MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE",
        "MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT",
        "MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE",
        "MODIFIER_PROPERTY_ATTACK_RANGE_BONUS",
        "MODIFIER_PROPERTY_PROCATTACK_BONUS_DAMAGE_PHYSICAL",
        "MODIFIER_EVENT_ON_ATTACK",
        "MODIFIER_EVENT_ON_ATTACK_LANDED",
        "MODIFIER_EVENT_ON_ATTACK_RECORD_DESTROY"
    })
end
function modifier_evo_polar_spear_passive.prototype.GetModifierBonusStats_Agility(self)
    return self.bonusAgility or 32
end
function modifier_evo_polar_spear_passive.prototype.GetModifierPreAttack_BonusDamage(self)
    return self.bonusDamage or 40
end
function modifier_evo_polar_spear_passive.prototype.GetModifierAttackSpeedBonus_Constant(self)
    return self.bonusAttackSpeed or 35
end
function modifier_evo_polar_spear_passive.prototype.GetModifierMoveSpeedBonus_Percentage(self)
    return self.bonusMoveSpeedPct or 10
end
function modifier_evo_polar_spear_passive.prototype.GetModifierAttackRangeBonus(self)
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) or not parent:IsRangedAttacker() or not isPrimaryCopy(
        nil,
        parent,
        self:GetAbility()
    ) then
        return 0
    end
    return self.rangedAttackRange or 100
end
function modifier_evo_polar_spear_passive.prototype.GetModifierProcAttack_BonusDamage_Physical(self, event)
    if not IsServer() then
        return 0
    end
    local parent = self:GetParent()
    if not isValidUnit(nil, parent) or parent:IsIllusion() or not parent:IsRangedAttacker() or event.attacker ~= parent then
        return 0
    end
    local ____opt_0 = self.proccedRecords
    return ____opt_0 and ____opt_0:has(event.record) and (self.volleyBonusDamage or 30) or 0
end
function modifier_evo_polar_spear_passive.prototype.OnAttack(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or parent:IsIllusion() or isWardOrBioTurret(nil, parent) or not parent:IsRangedAttacker() then
        return
    end
    if not ab or ab:IsNull() or not isPrimaryCopy(nil, parent, ab) or event.attacker ~= parent then
        return
    end
    if not isValidCombatTarget(nil, parent, event.target) or not RollPercentage(self.volleyChance or 35) then
        return
    end
    self.proccedRecords:add(event.record)
    local origin = parent:GetAbsOrigin()
    local mainDir = event.target:GetAbsOrigin() - origin
    mainDir.z = 0
    local fwd = mainDir:Length2D() > 0.001 and mainDir:Normalized() or parent:GetForwardVector()
    local halfCos = math.cos((self.volleyAngle or 120) * 0.5 * math.pi / 180)
    local searchRadius = parent:Script_GetAttackRange() + (self.volleyRangeBonus or 150)
    local candidates = FindUnitsInRadius(
        parent:GetTeamNumber(),
        origin,
        nil,
        searchRadius,
        2,
        bit.bor(1, 18),
        bit.bor(
            bit.bor(128, 256),
            16
        ),
        1,
        false
    )
    local rawFx = parent:GetRangedProjectileName()
    local projFx = rawFx and #rawFx > 0 and rawFx or "particles/base_attacks/ranged_goodguy.vpcf"
    local speed = math.max(
        900,
        parent:GetProjectileSpeed()
    )
    local maxExtra = self.volleyCount or 2
    local launched = 0
    for ____, unit in ipairs(candidates) do
        do
            if launched >= maxExtra then
                break
            end
            if unit == event.target or not isValidCombatTarget(nil, parent, unit) or unit:IsAttackImmune() or unit:IsInvulnerable() then
                goto __continue104
            end
            local delta = unit:GetAbsOrigin() - origin
            delta.z = 0
            if delta:Length2D() > 0.001 then
                local dir = delta:Normalized()
                if fwd.x * dir.x + fwd.y * dir.y < halfCos then
                    goto __continue104
                end
            end
            local dmg = (self.volleyBonusDamage or 30) + parent:GetAverageTrueAttackDamage(unit) * ((self.volleyDamagePct or 80) / 100)
            ProjectileManager:CreateTrackingProjectile({
                Target = unit,
                Source = parent,
                Ability = ab,
                EffectName = projFx,
                iMoveSpeed = speed,
                bDodgeable = true,
                bProvidesVision = false,
                ExtraData = {dmg = dmg}
            })
            launched = launched + 1
        end
        ::__continue104::
    end
end
function modifier_evo_polar_spear_passive.prototype.OnAttackLanded(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or not ab or ab:IsNull() or event.attacker ~= parent or not isPrimaryCopy(nil, parent, ab) then
        return
    end
    self:applyKnockbackAndSpeed(event.target)
end
function modifier_evo_polar_spear_passive.prototype.OnAttackRecordDestroy(self, event)
    if IsServer() then
        local ____opt_2 = self.proccedRecords
        if ____opt_2 ~= nil then
            ____opt_2:delete(event.record)
        end
    end
end
modifier_evo_polar_spear_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_polar_spear_passive")},
    modifier_evo_polar_spear_passive
)
____exports.modifier_evo_polar_spear_passive = modifier_evo_polar_spear_passive
____exports.modifier_evo_polar_spear_speed = __TS__Class()
local modifier_evo_polar_spear_speed = ____exports.modifier_evo_polar_spear_speed
modifier_evo_polar_spear_speed.name = "modifier_evo_polar_spear_speed"
__TS__ClassExtends(modifier_evo_polar_spear_speed, EvoSpeedBuffBase)
function modifier_evo_polar_spear_speed.prototype.getDefaultMs(self)
    return 8
end
function modifier_evo_polar_spear_speed.prototype.GetTexture(self)
    return "item_polar_spear"
end
modifier_evo_polar_spear_speed = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_polar_spear_speed")},
    modifier_evo_polar_spear_speed
)
____exports.modifier_evo_polar_spear_speed = modifier_evo_polar_spear_speed
return ____exports
