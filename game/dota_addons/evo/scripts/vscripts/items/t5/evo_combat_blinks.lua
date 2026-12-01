local ____lualib = require("lualib_bundle")
local __TS__ObjectEntries = ____lualib.__TS__ObjectEntries
local __TS__Class = ____lualib.__TS__Class
local __TS__ClassExtends = ____lualib.__TS__ClassExtends
local __TS__DecorateLegacy = ____lualib.__TS__DecorateLegacy
local __TS__SparseArrayNew = ____lualib.__TS__SparseArrayNew
local __TS__SparseArrayPush = ____lualib.__TS__SparseArrayPush
local __TS__SparseArraySpread = ____lualib.__TS__SparseArraySpread
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["12"] = 1,["13"] = 1,["14"] = 1,["15"] = 1,["16"] = 1,["17"] = 1,["18"] = 1,["19"] = 2,["20"] = 2,["21"] = 2,["22"] = 2,["23"] = 2,["24"] = 2,["25"] = 4,["26"] = 6,["27"] = 6,["28"] = 6,["29"] = 6,["30"] = 6,["31"] = 6,["32"] = 6,["33"] = 6,["34"] = 6,["35"] = 6,["36"] = 16,["38"] = 19,["39"] = 20,["40"] = 20,["42"] = 21,["43"] = 22,["44"] = 19,["45"] = 25,["46"] = 26,["47"] = 27,["48"] = 27,["49"] = 27,["50"] = 28,["52"] = 30,["53"] = 25,["54"] = 33,["55"] = 33,["56"] = 33,["57"] = 34,["58"] = 35,["59"] = 34,["60"] = 37,["61"] = 37,["62"] = 39,["63"] = 40,["64"] = 41,["65"] = 42,["66"] = 43,["67"] = 43,["69"] = 44,["70"] = 45,["71"] = 45,["72"] = 45,["73"] = 45,["74"] = 39,["75"] = 48,["76"] = 49,["79"] = 50,["80"] = 51,["83"] = 53,["84"] = 54,["85"] = 55,["86"] = 56,["87"] = 57,["88"] = 58,["89"] = 60,["90"] = 61,["91"] = 62,["92"] = 63,["93"] = 64,["94"] = 66,["95"] = 71,["96"] = 72,["97"] = 73,["98"] = 75,["99"] = 76,["100"] = 77,["101"] = 78,["102"] = 80,["103"] = 81,["104"] = 86,["105"] = 87,["106"] = 88,["107"] = 90,["108"] = 91,["109"] = 48,["110"] = 95,["111"] = 95,["112"] = 95,["113"] = 97,["114"] = 97,["115"] = 97,["116"] = 98,["117"] = 98,["118"] = 98,["119"] = 99,["120"] = 99,["121"] = 99,["122"] = 100,["123"] = 100,["124"] = 100,["125"] = 101,["126"] = 101,["127"] = 101,["128"] = 102,["129"] = 102,["130"] = 102,["131"] = 103,["132"] = 103,["133"] = 103,["134"] = 103,["135"] = 103,["136"] = 103,["137"] = 103,["138"] = 104,["139"] = 104,["140"] = 104,["141"] = 104,["142"] = 104,["143"] = 104,["144"] = 104,["145"] = 105,["146"] = 105,["147"] = 105,["148"] = 106,["149"] = 107,["152"] = 108,["155"] = 109,["156"] = 110,["157"] = 111,["160"] = 112,["163"] = 113,["166"] = 114,["169"] = 115,["170"] = 116,["171"] = 106,["172"] = 120,["173"] = 120,["174"] = 120,["175"] = 123,["176"] = 123,["177"] = 123,["178"] = 124,["179"] = 124,["180"] = 124,["181"] = 125,["182"] = 125,["183"] = 125,["184"] = 126,["185"] = 126,["186"] = 126,["187"] = 127,["188"] = 127,["189"] = 127,["190"] = 128,["191"] = 128,["192"] = 128,["193"] = 129,["194"] = 130,["195"] = 131,["196"] = 132,["197"] = 133,["198"] = 133,["200"] = 129,["201"] = 135,["202"] = 136,["203"] = 136,["205"] = 135,["206"] = 138,["207"] = 139,["208"] = 140,["211"] = 141,["212"] = 141,["213"] = 141,["214"] = 141,["215"] = 142,["216"] = 143,["217"] = 144,["218"] = 145,["219"] = 146,["220"] = 146,["221"] = 146,["222"] = 146,["223"] = 146,["224"] = 146,["225"] = 146,["226"] = 149,["227"] = 150,["228"] = 150,["229"] = 150,["230"] = 150,["231"] = 151,["232"] = 152,["233"] = 153,["234"] = 146,["235"] = 155,["236"] = 155,["237"] = 155,["239"] = 146,["240"] = 146,["241"] = 146,["242"] = 138,["243"] = 158,["244"] = 159,["245"] = 159,["247"] = 160,["248"] = 160,["250"] = 161,["251"] = 161,["253"] = 162,["254"] = 162,["255"] = 162,["256"] = 162,["257"] = 163,["258"] = 164,["259"] = 165,["260"] = 165,["262"] = 166,["263"] = 158,["264"] = 168,["265"] = 168,["266"] = 168,["267"] = 169,["268"] = 169,["269"] = 169,["270"] = 170,["271"] = 170,["272"] = 170,["273"] = 170,["274"] = 170,["275"] = 170,["276"] = 170,["278"] = 170,["279"] = 173,["280"] = 174,["281"] = 173,["282"] = 174,["283"] = 176,["284"] = 176,["285"] = 176,["286"] = 177,["287"] = 177,["288"] = 177,["289"] = 178,["290"] = 178,["291"] = 178,["292"] = 179,["293"] = 180,["294"] = 181,["295"] = 182,["296"] = 183,["297"] = 183,["299"] = 184,["300"] = 184,["302"] = 185,["303"] = 185,["306"] = 187,["307"] = 179,["308"] = 189,["309"] = 189,["310"] = 189,["311"] = 189,["312"] = 189,["313"] = 189,["314"] = 189,["315"] = 189,["316"] = 190,["317"] = 190,["318"] = 190,["319"] = 190,["320"] = 190,["321"] = 190,["322"] = 190,["323"] = 190,["324"] = 191,["325"] = 191,["326"] = 191,["327"] = 192,["328"] = 192,["329"] = 192,["330"] = 174,["331"] = 173,["332"] = 174,["334"] = 174,["335"] = 195,["336"] = 196,["337"] = 195,["338"] = 196,["339"] = 197,["340"] = 197,["341"] = 197,["342"] = 198,["343"] = 198,["344"] = 198,["345"] = 199,["346"] = 200,["347"] = 201,["348"] = 202,["349"] = 199,["350"] = 196,["351"] = 195,["352"] = 196,["354"] = 196,["355"] = 206,["356"] = 207,["357"] = 206,["358"] = 207,["359"] = 208,["360"] = 208,["361"] = 208,["362"] = 209,["363"] = 209,["364"] = 209,["365"] = 210,["366"] = 207,["369"] = 213,["370"] = 214,["372"] = 211,["373"] = 210,["374"] = 217,["375"] = 217,["376"] = 217,["377"] = 217,["378"] = 218,["379"] = 218,["380"] = 218,["381"] = 218,["382"] = 207,["383"] = 206,["384"] = 207,["386"] = 207,["387"] = 221,["388"] = 222,["389"] = 221,["390"] = 222,["391"] = 223,["392"] = 223,["393"] = 223,["394"] = 224,["395"] = 224,["396"] = 224,["397"] = 225,["398"] = 225,["399"] = 225,["400"] = 226,["401"] = 226,["402"] = 226,["403"] = 227,["404"] = 227,["405"] = 227,["406"] = 228,["407"] = 228,["408"] = 228,["409"] = 222,["410"] = 221,["411"] = 222,["413"] = 222,["414"] = 231,["415"] = 232,["416"] = 231,["417"] = 232,["418"] = 233,["419"] = 233,["420"] = 233,["421"] = 234,["422"] = 234,["423"] = 234,["424"] = 235,["425"] = 236,["426"] = 237,["427"] = 235,["428"] = 232,["429"] = 231,["430"] = 232,["432"] = 232,["433"] = 241,["434"] = 242,["435"] = 241,["436"] = 242,["437"] = 243,["438"] = 243,["439"] = 243,["440"] = 244,["441"] = 244,["442"] = 244,["443"] = 245,["444"] = 242,["447"] = 248,["448"] = 249,["450"] = 246,["451"] = 245,["452"] = 252,["453"] = 252,["454"] = 252,["455"] = 252,["456"] = 253,["457"] = 253,["458"] = 253,["459"] = 253,["460"] = 242,["461"] = 241,["462"] = 242,["464"] = 242,["465"] = 256,["466"] = 257,["467"] = 256,["468"] = 257,["469"] = 259,["470"] = 259,["471"] = 259,["472"] = 260,["473"] = 260,["474"] = 260,["475"] = 261,["476"] = 261,["477"] = 261,["478"] = 262,["479"] = 262,["480"] = 262,["481"] = 263,["482"] = 263,["483"] = 263,["484"] = 263,["485"] = 263,["486"] = 263,["487"] = 263,["488"] = 263,["489"] = 264,["490"] = 264,["491"] = 264,["492"] = 264,["493"] = 264,["494"] = 264,["495"] = 264,["496"] = 264,["497"] = 265,["498"] = 265,["499"] = 265,["500"] = 266,["501"] = 266,["502"] = 266,["503"] = 267,["504"] = 267,["505"] = 267,["506"] = 257,["507"] = 256,["508"] = 257,["510"] = 257,["511"] = 270,["512"] = 271,["513"] = 270,["514"] = 271,["515"] = 272,["516"] = 272,["517"] = 272,["518"] = 273,["519"] = 273,["520"] = 273,["521"] = 274,["522"] = 275,["523"] = 276,["524"] = 277,["525"] = 278,["526"] = 274,["527"] = 271,["528"] = 270,["529"] = 271,["531"] = 271,["532"] = 282,["533"] = 283,["534"] = 282,["535"] = 283,["536"] = 284,["537"] = 284,["538"] = 284,["539"] = 285,["540"] = 285,["541"] = 285,["542"] = 286,["543"] = 283,["546"] = 289,["547"] = 290,["548"] = 291,["550"] = 287,["551"] = 286,["552"] = 294,["553"] = 294,["554"] = 294,["555"] = 294,["556"] = 295,["557"] = 295,["558"] = 295,["559"] = 295,["560"] = 296,["561"] = 296,["562"] = 296,["563"] = 296,["564"] = 283,["565"] = 282,["566"] = 283,["568"] = 283,["569"] = 299,["570"] = 300,["571"] = 299,["572"] = 300,["573"] = 301,["574"] = 301,["575"] = 301,["576"] = 302,["577"] = 302,["578"] = 302,["579"] = 303,["580"] = 303,["581"] = 303,["582"] = 304,["583"] = 304,["584"] = 304,["585"] = 305,["586"] = 305,["587"] = 305,["588"] = 306,["589"] = 306,["590"] = 306,["591"] = 300,["592"] = 299,["593"] = 300,["595"] = 300,["596"] = 309,["597"] = 310,["598"] = 309,["599"] = 310,["600"] = 312,["601"] = 312,["602"] = 312,["603"] = 313,["604"] = 313,["605"] = 313,["606"] = 314,["607"] = 314,["608"] = 314,["609"] = 315,["610"] = 315,["611"] = 315,["612"] = 316,["613"] = 316,["614"] = 316,["615"] = 316,["616"] = 316,["617"] = 316,["618"] = 316,["619"] = 316,["620"] = 317,["621"] = 317,["622"] = 317,["623"] = 317,["624"] = 317,["625"] = 317,["626"] = 317,["627"] = 317,["628"] = 318,["629"] = 319,["630"] = 319,["631"] = 319,["632"] = 319,["633"] = 318,["634"] = 324,["635"] = 324,["636"] = 324,["637"] = 325,["638"] = 325,["639"] = 325,["640"] = 310,["641"] = 309,["642"] = 310,["644"] = 310});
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
local isHeroOrBoss = ____item_helpers.isHeroOrBoss
local isValidUnit = ____item_helpers.isValidUnit
local registerBarrier = ____item_helpers.registerBarrier
local unregisterBarrier = ____item_helpers.unregisterBarrier
local SCRIPT_PATH = "items/t5/evo_combat_blinks"
for ____, modName in ipairs({
    "modifier_evo_combat_blink_penalty",
    "modifier_evo_ironclad_blink_passive",
    "modifier_evo_ironclad_blink_barrier",
    "modifier_evo_phantom_blink_passive",
    "modifier_evo_phantom_blink_buff",
    "modifier_evo_aether_blink_passive",
    "modifier_evo_aether_blink_barrier",
    "modifier_evo_aether_blink_range"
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
local EvoCombatBlinkItemBase = __TS__Class()
EvoCombatBlinkItemBase.name = "EvoCombatBlinkItemBase"
__TS__ClassExtends(EvoCombatBlinkItemBase, BaseItem)
function EvoCombatBlinkItemBase.prototype.getBlinkSound(self)
    return "DOTA_Item.BlinkDagger.Activate"
end
function EvoCombatBlinkItemBase.prototype.onAfterBlink(self, _caster)
end
function EvoCombatBlinkItemBase.prototype.GetCastRange(self, _location, _target)
    local normalRange = readSpecial(nil, self, "blink_range", 1200)
    local penaltyRange = readSpecial(nil, self, "penalty_blink_range", 650)
    local caster = self:GetCaster()
    if not isValidUnit(nil, caster) then
        return normalRange
    end
    local desired = caster:HasModifier("modifier_evo_combat_blink_penalty") and penaltyRange or normalRange
    return math.max(
        1,
        desired - caster:GetCastRangeBonus()
    )
end
function EvoCombatBlinkItemBase.prototype.OnSpellStart(self)
    if not IsServer() then
        return
    end
    local caster = self:GetCaster()
    if not isValidUnit(nil, caster) or not caster:IsAlive() then
        return
    end
    local origin = caster:GetAbsOrigin()
    local cursor = self:GetCursorPosition()
    local delta = cursor - origin
    delta.z = 0
    local dist = delta:Length2D()
    local forward = dist > 0.001 and delta:Normalized() or caster:GetForwardVector()
    local normalRange = readSpecial(nil, self, "blink_range", 1200)
    local penaltyRange = readSpecial(nil, self, "penalty_blink_range", 650)
    local maxRange = caster:HasModifier("modifier_evo_combat_blink_penalty") and penaltyRange or normalRange
    local blinkDist = math.min(dist, maxRange)
    local rawTarget = Vector(origin.x + forward.x * blinkDist, origin.y + forward.y * blinkDist, origin.z)
    local startPfx = ParticleManager:CreateParticle("particles/items_fx/blink_dagger_start.vpcf", 8, nil)
    ParticleManager:SetParticleControl(startPfx, 0, origin)
    ParticleManager:SetParticleControlForward(startPfx, 0, forward)
    ParticleManager:ReleaseParticleIndex(startPfx)
    ProjectileManager:ProjectileDodge(caster)
    caster:Stop()
    FindClearSpaceForUnit(caster, rawTarget, true)
    caster:SetForwardVector(forward)
    local arrived = caster:GetAbsOrigin()
    local endPfx = ParticleManager:CreateParticle("particles/items_fx/blink_dagger_end.vpcf", 0, caster)
    ParticleManager:SetParticleControl(endPfx, 0, arrived)
    ParticleManager:SetParticleControlForward(endPfx, 0, forward)
    ParticleManager:ReleaseParticleIndex(endPfx)
    caster:EmitSound(self:getBlinkSound())
    self:onAfterBlink(caster)
end
local EvoCombatBlinkPassiveBase = __TS__Class()
EvoCombatBlinkPassiveBase.name = "EvoCombatBlinkPassiveBase"
__TS__ClassExtends(EvoCombatBlinkPassiveBase, BaseModifier)
function EvoCombatBlinkPassiveBase.prototype.getDefaults(self)
    return {}
end
function EvoCombatBlinkPassiveBase.prototype.IsHidden(self)
    return true
end
function EvoCombatBlinkPassiveBase.prototype.IsDebuff(self)
    return false
end
function EvoCombatBlinkPassiveBase.prototype.IsPurgable(self)
    return false
end
function EvoCombatBlinkPassiveBase.prototype.RemoveOnDeath(self)
    return false
end
function EvoCombatBlinkPassiveBase.prototype.GetAttributes(self)
    return 2
end
function EvoCombatBlinkPassiveBase.prototype.OnCreated(self, _params)
    self.v = loadSpecs(
        nil,
        self:GetAbility(),
        self:getDefaults()
    )
end
function EvoCombatBlinkPassiveBase.prototype.OnRefresh(self, _params)
    self.v = loadSpecs(
        nil,
        self:GetAbility(),
        self:getDefaults()
    )
end
function EvoCombatBlinkPassiveBase.prototype.DeclareFunctions(self)
    return {dotaModifierFunction(nil, "MODIFIER_EVENT_ON_TAKEDAMAGE")}
end
function EvoCombatBlinkPassiveBase.prototype.OnTakeDamage(self, params)
    if not IsServer() then
        return
    end
    if bit.band(params.damage_flags, 32) ~= 0 then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not isValidUnit(nil, parent) or not ab or ab:IsNull() or not parent:IsAlive() or parent:IsIllusion() then
        return
    end
    if params.unit ~= parent or params.damage <= 0 then
        return
    end
    if not isValidUnit(nil, params.attacker) or params.attacker:GetTeamNumber() == parent:GetTeamNumber() then
        return
    end
    if not isHeroOrBoss(nil, params.attacker) then
        return
    end
    local duration = readSpecial(nil, ab, "penalty_duration", 3)
    parent:AddNewModifier(parent, ab, "modifier_evo_combat_blink_penalty", {duration = duration})
end
local EvoBlinkBarrierBase = __TS__Class()
EvoBlinkBarrierBase.name = "EvoBlinkBarrierBase"
__TS__ClassExtends(EvoBlinkBarrierBase, BaseModifier)
function EvoBlinkBarrierBase.prototype.getBarrierKind(self)
    return "universal"
end
function EvoBlinkBarrierBase.prototype.getBarrierKey(self)
    return "evo_blink_barrier"
end
function EvoBlinkBarrierBase.prototype.getDefaultBarrierAmount(self)
    return 350
end
function EvoBlinkBarrierBase.prototype.IsHidden(self)
    return false
end
function EvoBlinkBarrierBase.prototype.IsDebuff(self)
    return false
end
function EvoBlinkBarrierBase.prototype.IsPurgable(self)
    return true
end
function EvoBlinkBarrierBase.prototype.OnCreated(self, params)
    self.maxBarrier = self:getDefaultBarrierAmount()
    self.remaining = self.maxBarrier
    self:SetHasCustomTransmitterData(true)
    if IsServer() then
        self:applyShieldAmount(params and params.amount)
    end
end
function EvoBlinkBarrierBase.prototype.OnRefresh(self, params)
    if IsServer() then
        self:applyShieldAmount(params and params.amount)
    end
end
function EvoBlinkBarrierBase.prototype.applyShieldAmount(self, rawAmount)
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
            kind = self:getBarrierKind(),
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
function EvoBlinkBarrierBase.prototype.handleIncomingBarrierDamage(self, event, magicOnly)
    if IsClient() then
        return event.report_max and (self.maxBarrier or self:GetStackCount()) or self:GetStackCount()
    end
    if not IsServer() or self.remaining <= 0 or event.damage <= 0 or bit.band(event.damage_flags, 32) ~= 0 then
        return 0
    end
    if magicOnly and event.damage_type ~= 2 then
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
function EvoBlinkBarrierBase.prototype.AddCustomTransmitterData(self)
    return {maxBarrier = self.maxBarrier or self:getDefaultBarrierAmount()}
end
function EvoBlinkBarrierBase.prototype.HandleCustomTransmitterData(self, data)
    self.maxBarrier = data.maxBarrier or self:getDefaultBarrierAmount()
end
function EvoBlinkBarrierBase.prototype.OnDestroy(self)
    if IsServer() then
        unregisterBarrier(
            nil,
            self:GetParent(),
            self:getBarrierKey()
        )
    end
end
____exports.modifier_evo_combat_blink_penalty = __TS__Class()
local modifier_evo_combat_blink_penalty = ____exports.modifier_evo_combat_blink_penalty
modifier_evo_combat_blink_penalty.name = "modifier_evo_combat_blink_penalty"
__TS__ClassExtends(modifier_evo_combat_blink_penalty, BaseModifier)
function modifier_evo_combat_blink_penalty.prototype.IsHidden(self)
    return false
end
function modifier_evo_combat_blink_penalty.prototype.IsDebuff(self)
    return true
end
function modifier_evo_combat_blink_penalty.prototype.IsPurgable(self)
    return false
end
function modifier_evo_combat_blink_penalty.prototype.GetTexture(self)
    local ab = self:GetAbility()
    if ab and not ab:IsNull() then
        local name = ab:GetAbilityName()
        if name == "item_evo_ironclad_blink" then
            return "item_great_shield_str"
        end
        if name == "item_evo_phantom_blink" then
            return "item_great_shield_agi"
        end
        if name == "item_evo_aether_blink" then
            return "item_great_shield_int"
        end
    end
    return "item_blink"
end
function modifier_evo_combat_blink_penalty.prototype.OnCreated(self)
    self.penaltyRange = readSpecial(
        nil,
        self:GetAbility(),
        "penalty_blink_range",
        650
    )
end
function modifier_evo_combat_blink_penalty.prototype.OnRefresh(self)
    self.penaltyRange = readSpecial(
        nil,
        self:GetAbility(),
        "penalty_blink_range",
        650
    )
end
function modifier_evo_combat_blink_penalty.prototype.DeclareFunctions(self)
    return {dotaModifierFunction(nil, "MODIFIER_PROPERTY_TOOLTIP")}
end
function modifier_evo_combat_blink_penalty.prototype.OnTooltip(self)
    return self.penaltyRange or 650
end
modifier_evo_combat_blink_penalty = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_combat_blink_penalty")},
    modifier_evo_combat_blink_penalty
)
____exports.modifier_evo_combat_blink_penalty = modifier_evo_combat_blink_penalty
____exports.item_evo_ironclad_blink = __TS__Class()
local item_evo_ironclad_blink = ____exports.item_evo_ironclad_blink
item_evo_ironclad_blink.name = "item_evo_ironclad_blink"
__TS__ClassExtends(item_evo_ironclad_blink, EvoCombatBlinkItemBase)
function item_evo_ironclad_blink.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_ironclad_blink_passive"
end
function item_evo_ironclad_blink.prototype.getBlinkSound(self)
    return "DOTA_Item.Overwhelming_Blink.Activate"
end
function item_evo_ironclad_blink.prototype.onAfterBlink(self, caster)
    local amount = readSpecial(nil, self, "barrier_amount", 350) * getItemPotencyMultiplier(nil, caster)
    local duration = readSpecial(nil, self, "barrier_duration", 4)
    caster:AddNewModifier(caster, self, "modifier_evo_ironclad_blink_barrier", {duration = duration, amount = amount})
end
item_evo_ironclad_blink = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_ironclad_blink")},
    item_evo_ironclad_blink
)
____exports.item_evo_ironclad_blink = item_evo_ironclad_blink
____exports.modifier_evo_ironclad_blink_passive = __TS__Class()
local modifier_evo_ironclad_blink_passive = ____exports.modifier_evo_ironclad_blink_passive
modifier_evo_ironclad_blink_passive.name = "modifier_evo_ironclad_blink_passive"
__TS__ClassExtends(modifier_evo_ironclad_blink_passive, EvoCombatBlinkPassiveBase)
function modifier_evo_ironclad_blink_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_ironclad_blink_passive.prototype.getDefaults(self)
    return {bonus_strength = 14, bonus_armor = 12}
end
function modifier_evo_ironclad_blink_passive.prototype.DeclareFunctions(self)
    local ____array_4 = __TS__SparseArrayNew(unpack(EvoCombatBlinkPassiveBase.prototype.DeclareFunctions(self)))
    __TS__SparseArrayPush(
        ____array_4,
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS")
    )
    return {__TS__SparseArraySpread(____array_4)}
end
function modifier_evo_ironclad_blink_passive.prototype.GetModifierBonusStats_Strength(self)
    local ____opt_5 = self.v
    return ____opt_5 and ____opt_5.bonus_strength or 14
end
function modifier_evo_ironclad_blink_passive.prototype.GetModifierPhysicalArmorBonus(self)
    local ____opt_7 = self.v
    return ____opt_7 and ____opt_7.bonus_armor or 12
end
modifier_evo_ironclad_blink_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_ironclad_blink_passive")},
    modifier_evo_ironclad_blink_passive
)
____exports.modifier_evo_ironclad_blink_passive = modifier_evo_ironclad_blink_passive
____exports.modifier_evo_ironclad_blink_barrier = __TS__Class()
local modifier_evo_ironclad_blink_barrier = ____exports.modifier_evo_ironclad_blink_barrier
modifier_evo_ironclad_blink_barrier.name = "modifier_evo_ironclad_blink_barrier"
__TS__ClassExtends(modifier_evo_ironclad_blink_barrier, EvoBlinkBarrierBase)
function modifier_evo_ironclad_blink_barrier.prototype.getBarrierKind(self)
    return "universal"
end
function modifier_evo_ironclad_blink_barrier.prototype.getBarrierKey(self)
    return "evo_ironclad_blink"
end
function modifier_evo_ironclad_blink_barrier.prototype.getDefaultBarrierAmount(self)
    return 350
end
function modifier_evo_ironclad_blink_barrier.prototype.GetTexture(self)
    return "item_great_shield_str"
end
function modifier_evo_ironclad_blink_barrier.prototype.DeclareFunctions(self)
    return {dotaModifierFunction(nil, "MODIFIER_PROPERTY_INCOMING_DAMAGE_CONSTANT")}
end
function modifier_evo_ironclad_blink_barrier.prototype.GetModifierIncomingDamageConstant(self, event)
    return self:handleIncomingBarrierDamage(event, false)
end
modifier_evo_ironclad_blink_barrier = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_ironclad_blink_barrier")},
    modifier_evo_ironclad_blink_barrier
)
____exports.modifier_evo_ironclad_blink_barrier = modifier_evo_ironclad_blink_barrier
____exports.item_evo_phantom_blink = __TS__Class()
local item_evo_phantom_blink = ____exports.item_evo_phantom_blink
item_evo_phantom_blink.name = "item_evo_phantom_blink"
__TS__ClassExtends(item_evo_phantom_blink, EvoCombatBlinkItemBase)
function item_evo_phantom_blink.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_phantom_blink_passive"
end
function item_evo_phantom_blink.prototype.getBlinkSound(self)
    return "DOTA_Item.Swift_Blink.Activate"
end
function item_evo_phantom_blink.prototype.onAfterBlink(self, caster)
    local duration = readSpecial(nil, self, "active_duration", 3.5)
    caster:AddNewModifier(caster, self, "modifier_evo_phantom_blink_buff", {duration = duration})
end
item_evo_phantom_blink = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_phantom_blink")},
    item_evo_phantom_blink
)
____exports.item_evo_phantom_blink = item_evo_phantom_blink
____exports.modifier_evo_phantom_blink_passive = __TS__Class()
local modifier_evo_phantom_blink_passive = ____exports.modifier_evo_phantom_blink_passive
modifier_evo_phantom_blink_passive.name = "modifier_evo_phantom_blink_passive"
__TS__ClassExtends(modifier_evo_phantom_blink_passive, EvoCombatBlinkPassiveBase)
function modifier_evo_phantom_blink_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_phantom_blink_passive.prototype.getDefaults(self)
    return {bonus_agility = 14, bonus_evasion = 20}
end
function modifier_evo_phantom_blink_passive.prototype.DeclareFunctions(self)
    local ____array_9 = __TS__SparseArrayNew(unpack(EvoCombatBlinkPassiveBase.prototype.DeclareFunctions(self)))
    __TS__SparseArrayPush(
        ____array_9,
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_EVASION_CONSTANT")
    )
    return {__TS__SparseArraySpread(____array_9)}
end
function modifier_evo_phantom_blink_passive.prototype.GetModifierBonusStats_Agility(self)
    local ____opt_10 = self.v
    return ____opt_10 and ____opt_10.bonus_agility or 14
end
function modifier_evo_phantom_blink_passive.prototype.GetModifierEvasion_Constant(self)
    local ____opt_12 = self.v
    return ____opt_12 and ____opt_12.bonus_evasion or 20
end
modifier_evo_phantom_blink_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_phantom_blink_passive")},
    modifier_evo_phantom_blink_passive
)
____exports.modifier_evo_phantom_blink_passive = modifier_evo_phantom_blink_passive
____exports.modifier_evo_phantom_blink_buff = __TS__Class()
local modifier_evo_phantom_blink_buff = ____exports.modifier_evo_phantom_blink_buff
modifier_evo_phantom_blink_buff.name = "modifier_evo_phantom_blink_buff"
__TS__ClassExtends(modifier_evo_phantom_blink_buff, BaseModifier)
function modifier_evo_phantom_blink_buff.prototype.IsHidden(self)
    return false
end
function modifier_evo_phantom_blink_buff.prototype.IsDebuff(self)
    return false
end
function modifier_evo_phantom_blink_buff.prototype.IsPurgable(self)
    return true
end
function modifier_evo_phantom_blink_buff.prototype.GetTexture(self)
    return "item_great_shield_agi"
end
function modifier_evo_phantom_blink_buff.prototype.OnCreated(self)
    self.bonusMsPct = readSpecial(
        nil,
        self:GetAbility(),
        "active_movespeed_pct",
        20
    )
end
function modifier_evo_phantom_blink_buff.prototype.OnRefresh(self)
    self.bonusMsPct = readSpecial(
        nil,
        self:GetAbility(),
        "active_movespeed_pct",
        20
    )
end
function modifier_evo_phantom_blink_buff.prototype.CheckState(self)
    return {[dotaModifierState(nil, "MODIFIER_STATE_NO_UNIT_COLLISION")] = true}
end
function modifier_evo_phantom_blink_buff.prototype.DeclareFunctions(self)
    return {dotaModifierFunction(nil, "MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE")}
end
function modifier_evo_phantom_blink_buff.prototype.GetModifierMoveSpeedBonus_Percentage(self)
    return self.bonusMsPct or 20
end
modifier_evo_phantom_blink_buff = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_phantom_blink_buff")},
    modifier_evo_phantom_blink_buff
)
____exports.modifier_evo_phantom_blink_buff = modifier_evo_phantom_blink_buff
____exports.item_evo_aether_blink = __TS__Class()
local item_evo_aether_blink = ____exports.item_evo_aether_blink
item_evo_aether_blink.name = "item_evo_aether_blink"
__TS__ClassExtends(item_evo_aether_blink, EvoCombatBlinkItemBase)
function item_evo_aether_blink.prototype.GetIntrinsicModifierName(self)
    return "modifier_evo_aether_blink_passive"
end
function item_evo_aether_blink.prototype.getBlinkSound(self)
    return "DOTA_Item.Arcane_Blink.Activate"
end
function item_evo_aether_blink.prototype.onAfterBlink(self, caster)
    local amount = readSpecial(nil, self, "barrier_amount", 400) * getItemPotencyMultiplier(nil, caster)
    local duration = readSpecial(nil, self, "buff_duration", 4)
    caster:AddNewModifier(caster, self, "modifier_evo_aether_blink_barrier", {duration = duration, amount = amount})
    caster:AddNewModifier(caster, self, "modifier_evo_aether_blink_range", {duration = duration})
end
item_evo_aether_blink = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_aether_blink")},
    item_evo_aether_blink
)
____exports.item_evo_aether_blink = item_evo_aether_blink
____exports.modifier_evo_aether_blink_passive = __TS__Class()
local modifier_evo_aether_blink_passive = ____exports.modifier_evo_aether_blink_passive
modifier_evo_aether_blink_passive.name = "modifier_evo_aether_blink_passive"
__TS__ClassExtends(modifier_evo_aether_blink_passive, EvoCombatBlinkPassiveBase)
function modifier_evo_aether_blink_passive.prototype.IsHidden(self)
    return true
end
function modifier_evo_aether_blink_passive.prototype.getDefaults(self)
    return {bonus_intellect = 14, bonus_hp_regen = 6, bonus_mana_regen = 2.5}
end
function modifier_evo_aether_blink_passive.prototype.DeclareFunctions(self)
    local ____array_14 = __TS__SparseArrayNew(unpack(EvoCombatBlinkPassiveBase.prototype.DeclareFunctions(self)))
    __TS__SparseArrayPush(
        ____array_14,
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MANA_REGEN_CONSTANT")
    )
    return {__TS__SparseArraySpread(____array_14)}
end
function modifier_evo_aether_blink_passive.prototype.GetModifierBonusStats_Intellect(self)
    local ____opt_15 = self.v
    return ____opt_15 and ____opt_15.bonus_intellect or 14
end
function modifier_evo_aether_blink_passive.prototype.GetModifierConstantHealthRegen(self)
    local ____opt_17 = self.v
    return ____opt_17 and ____opt_17.bonus_hp_regen or 6
end
function modifier_evo_aether_blink_passive.prototype.GetModifierConstantManaRegen(self)
    local ____opt_19 = self.v
    return ____opt_19 and ____opt_19.bonus_mana_regen or 2.5
end
modifier_evo_aether_blink_passive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_aether_blink_passive")},
    modifier_evo_aether_blink_passive
)
____exports.modifier_evo_aether_blink_passive = modifier_evo_aether_blink_passive
____exports.modifier_evo_aether_blink_barrier = __TS__Class()
local modifier_evo_aether_blink_barrier = ____exports.modifier_evo_aether_blink_barrier
modifier_evo_aether_blink_barrier.name = "modifier_evo_aether_blink_barrier"
__TS__ClassExtends(modifier_evo_aether_blink_barrier, EvoBlinkBarrierBase)
function modifier_evo_aether_blink_barrier.prototype.getBarrierKind(self)
    return "magic"
end
function modifier_evo_aether_blink_barrier.prototype.getBarrierKey(self)
    return "evo_aether_blink"
end
function modifier_evo_aether_blink_barrier.prototype.getDefaultBarrierAmount(self)
    return 400
end
function modifier_evo_aether_blink_barrier.prototype.GetTexture(self)
    return "item_great_shield_int"
end
function modifier_evo_aether_blink_barrier.prototype.DeclareFunctions(self)
    return {dotaModifierFunction(nil, "MODIFIER_PROPERTY_INCOMING_SPELL_DAMAGE_CONSTANT")}
end
function modifier_evo_aether_blink_barrier.prototype.GetModifierIncomingSpellDamageConstant(self, event)
    return self:handleIncomingBarrierDamage(event, true)
end
modifier_evo_aether_blink_barrier = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_aether_blink_barrier")},
    modifier_evo_aether_blink_barrier
)
____exports.modifier_evo_aether_blink_barrier = modifier_evo_aether_blink_barrier
____exports.modifier_evo_aether_blink_range = __TS__Class()
local modifier_evo_aether_blink_range = ____exports.modifier_evo_aether_blink_range
modifier_evo_aether_blink_range.name = "modifier_evo_aether_blink_range"
__TS__ClassExtends(modifier_evo_aether_blink_range, BaseModifier)
function modifier_evo_aether_blink_range.prototype.IsHidden(self)
    return false
end
function modifier_evo_aether_blink_range.prototype.IsDebuff(self)
    return false
end
function modifier_evo_aether_blink_range.prototype.IsPurgable(self)
    return true
end
function modifier_evo_aether_blink_range.prototype.GetTexture(self)
    return "item_great_shield_int"
end
function modifier_evo_aether_blink_range.prototype.OnCreated(self)
    self.castRangeBonus = readSpecial(
        nil,
        self:GetAbility(),
        "cast_range_bonus",
        150
    )
end
function modifier_evo_aether_blink_range.prototype.OnRefresh(self)
    self.castRangeBonus = readSpecial(
        nil,
        self:GetAbility(),
        "cast_range_bonus",
        150
    )
end
function modifier_evo_aether_blink_range.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_CAST_RANGE_BONUS_STACKING"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_TOOLTIP")
    }
end
function modifier_evo_aether_blink_range.prototype.GetModifierCastRangeBonusStacking(self)
    return self.castRangeBonus or 150
end
function modifier_evo_aether_blink_range.prototype.OnTooltip(self)
    return self.castRangeBonus or 150
end
modifier_evo_aether_blink_range = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_aether_blink_range")},
    modifier_evo_aether_blink_range
)
____exports.modifier_evo_aether_blink_range = modifier_evo_aether_blink_range
return ____exports
