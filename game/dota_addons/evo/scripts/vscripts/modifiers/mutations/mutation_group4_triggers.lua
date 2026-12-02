local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local __TS__ClassExtends = ____lualib.__TS__ClassExtends
local __TS__DecorateLegacy = ____lualib.__TS__DecorateLegacy
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["8"] = 1,["9"] = 1,["10"] = 1,["11"] = 1,["12"] = 3,["13"] = 5,["14"] = 5,["15"] = 5,["16"] = 5,["17"] = 5,["18"] = 5,["19"] = 5,["20"] = 5,["21"] = 5,["22"] = 15,["23"] = 16,["24"] = 17,["26"] = 15,["27"] = 21,["28"] = 21,["29"] = 21,["30"] = 22,["31"] = 23,["32"] = 22,["33"] = 26,["34"] = 27,["35"] = 26,["36"] = 30,["37"] = 31,["38"] = 30,["39"] = 34,["40"] = 35,["41"] = 34,["42"] = 38,["43"] = 39,["44"] = 38,["45"] = 43,["46"] = 44,["47"] = 43,["48"] = 44,["49"] = 48,["50"] = 49,["51"] = 48,["52"] = 52,["53"] = 53,["54"] = 54,["55"] = 55,["58"] = 56,["59"] = 52,["60"] = 59,["61"] = 60,["62"] = 59,["63"] = 63,["64"] = 64,["67"] = 65,["68"] = 66,["71"] = 68,["72"] = 69,["75"] = 71,["76"] = 71,["77"] = 71,["78"] = 71,["79"] = 71,["80"] = 71,["81"] = 71,["82"] = 71,["83"] = 71,["84"] = 71,["85"] = 71,["86"] = 83,["88"] = 84,["89"] = 84,["91"] = 85,["92"] = 86,["94"] = 88,["95"] = 89,["96"] = 90,["97"] = 91,["98"] = 92,["102"] = 96,["103"] = 97,["104"] = 98,["105"] = 98,["106"] = 98,["107"] = 98,["108"] = 99,["109"] = 103,["115"] = 63,["116"] = 44,["117"] = 43,["118"] = 44,["120"] = 44,["121"] = 110,["122"] = 111,["123"] = 110,["124"] = 111,["125"] = 115,["126"] = 116,["127"] = 115,["128"] = 119,["129"] = 120,["130"] = 119,["131"] = 123,["132"] = 124,["133"] = 123,["134"] = 127,["135"] = 128,["136"] = 127,["137"] = 131,["138"] = 132,["139"] = 132,["140"] = 132,["141"] = 132,["142"] = 133,["143"] = 134,["144"] = 135,["147"] = 136,["148"] = 131,["149"] = 139,["150"] = 140,["151"] = 140,["152"] = 140,["153"] = 140,["154"] = 141,["155"] = 142,["156"] = 143,["159"] = 144,["160"] = 139,["161"] = 147,["162"] = 148,["163"] = 147,["164"] = 151,["165"] = 152,["166"] = 153,["167"] = 154,["169"] = 156,["171"] = 158,["172"] = 159,["173"] = 159,["175"] = 160,["176"] = 161,["177"] = 162,["178"] = 162,["179"] = 162,["180"] = 162,["181"] = 163,["182"] = 164,["184"] = 166,["185"] = 151,["186"] = 111,["187"] = 110,["188"] = 111,["190"] = 111,["191"] = 170,["192"] = 171,["193"] = 170,["194"] = 171,["195"] = 176,["196"] = 177,["197"] = 176,["198"] = 180,["199"] = 181,["200"] = 182,["201"] = 183,["202"] = 180,["203"] = 186,["204"] = 187,["205"] = 188,["206"] = 186,["207"] = 191,["208"] = 192,["209"] = 191,["210"] = 195,["211"] = 196,["214"] = 197,["215"] = 198,["218"] = 199,["221"] = 201,["222"] = 202,["223"] = 203,["224"] = 204,["225"] = 205,["227"] = 208,["228"] = 209,["229"] = 210,["230"] = 211,["231"] = 212,["232"] = 213,["233"] = 214,["235"] = 216,["236"] = 217,["237"] = 218,["238"] = 219,["239"] = 220,["240"] = 221,["243"] = 195,["244"] = 171,["245"] = 170,["246"] = 171,["248"] = 171,["249"] = 227,["250"] = 228,["251"] = 227,["252"] = 228,["253"] = 229,["254"] = 230,["255"] = 229,["256"] = 233,["257"] = 234,["258"] = 233,["259"] = 237,["260"] = 238,["261"] = 237,["262"] = 241,["263"] = 242,["264"] = 241,["265"] = 245,["266"] = 246,["267"] = 245,["268"] = 249,["269"] = 250,["270"] = 249,["271"] = 228,["272"] = 227,["273"] = 228,["275"] = 228,["276"] = 254,["277"] = 255,["278"] = 254,["279"] = 255,["280"] = 256,["281"] = 257,["282"] = 256,["283"] = 260,["284"] = 261,["285"] = 260,["286"] = 264,["287"] = 265,["288"] = 264,["289"] = 268,["290"] = 269,["291"] = 268,["292"] = 272,["293"] = 273,["294"] = 272,["295"] = 276,["296"] = 277,["297"] = 276,["298"] = 255,["299"] = 254,["300"] = 255,["302"] = 255,["303"] = 281,["304"] = 282,["305"] = 281,["306"] = 282,["307"] = 286,["308"] = 287,["309"] = 286,["310"] = 290,["311"] = 291,["312"] = 292,["313"] = 290,["314"] = 295,["315"] = 296,["316"] = 295,["317"] = 299,["318"] = 300,["321"] = 301,["322"] = 302,["325"] = 303,["328"] = 305,["329"] = 306,["332"] = 307,["335"] = 309,["336"] = 310,["337"] = 311,["338"] = 312,["340"] = 314,["343"] = 315,["344"] = 317,["345"] = 318,["346"] = 318,["347"] = 318,["348"] = 318,["349"] = 319,["350"] = 319,["351"] = 319,["352"] = 319,["353"] = 319,["354"] = 319,["355"] = 319,["356"] = 319,["357"] = 319,["358"] = 319,["359"] = 319,["360"] = 331,["362"] = 332,["363"] = 332,["365"] = 333,["366"] = 333,["367"] = 333,["368"] = 333,["369"] = 333,["370"] = 333,["371"] = 333,["375"] = 342,["376"] = 347,["377"] = 348,["378"] = 348,["379"] = 348,["380"] = 348,["381"] = 348,["382"] = 349,["383"] = 350,["384"] = 299,["385"] = 282,["386"] = 281,["387"] = 282,["389"] = 282,["390"] = 354,["391"] = 355,["392"] = 354,["393"] = 355,["394"] = 356,["395"] = 357,["396"] = 356,["397"] = 360,["398"] = 361,["399"] = 360,["400"] = 364,["401"] = 365,["404"] = 366,["405"] = 367,["408"] = 368,["411"] = 370,["412"] = 371,["413"] = 373,["414"] = 373,["415"] = 375,["416"] = 376,["417"] = 376,["419"] = 377,["420"] = 377,["421"] = 377,["422"] = 377,["423"] = 377,["424"] = 377,["425"] = 377,["426"] = 377,["427"] = 377,["428"] = 377,["429"] = 377,["430"] = 388,["431"] = 389,["433"] = 390,["434"] = 390,["436"] = 391,["437"] = 392,["438"] = 392,["439"] = 392,["440"] = 392,["441"] = 393,["442"] = 393,["443"] = 393,["444"] = 393,["445"] = 393,["446"] = 393,["447"] = 393,["448"] = 400,["449"] = 401,["454"] = 404,["455"] = 405,["456"] = 406,["457"] = 407,["458"] = 408,["461"] = 411,["462"] = 416,["463"] = 417,["464"] = 417,["465"] = 417,["466"] = 417,["467"] = 417,["468"] = 418,["469"] = 419,["470"] = 420,["471"] = 373,["472"] = 373,["473"] = 373,["474"] = 364,["475"] = 355,["476"] = 354,["477"] = 355,["479"] = 355});
local ____exports = {}
local ____dota_ts_adapter = require("lib.dota_ts_adapter")
local BaseModifier = ____dota_ts_adapter.BaseModifier
local dotaModifierFunction = ____dota_ts_adapter.dotaModifierFunction
local registerModifier = ____dota_ts_adapter.registerModifier
local GROUP4_SCRIPT = "modifiers/mutations/mutation_group4_triggers"
____exports.GROUP4_MUTATION_MODIFIERS = {
    "modifier_evo_mut_colossus_shield",
    "modifier_evo_mut_colossus_barrier",
    "modifier_evo_mut_adaptive_carapace",
    "modifier_evo_mut_adaptive_phys",
    "modifier_evo_mut_adaptive_magic",
    "modifier_evo_mut_chain_detonation",
    "modifier_evo_mut_aftermath_burst"
}
function ____exports.linkGroup4MutationModifiers(self)
    for ____, modName in ipairs(____exports.GROUP4_MUTATION_MODIFIERS) do
        LinkLuaModifier(modName, GROUP4_SCRIPT, 0)
    end
end
local BaseGroup4PermanentModifier = __TS__Class()
BaseGroup4PermanentModifier.name = "BaseGroup4PermanentModifier"
__TS__ClassExtends(BaseGroup4PermanentModifier, BaseModifier)
function BaseGroup4PermanentModifier.prototype.IsHidden(self)
    return false
end
function BaseGroup4PermanentModifier.prototype.IsDebuff(self)
    return false
end
function BaseGroup4PermanentModifier.prototype.IsPurgable(self)
    return false
end
function BaseGroup4PermanentModifier.prototype.RemoveOnDeath(self)
    return false
end
function BaseGroup4PermanentModifier.prototype.GetAttributes(self)
    return 1
end
____exports.modifier_evo_mut_colossus_shield = __TS__Class()
local modifier_evo_mut_colossus_shield = ____exports.modifier_evo_mut_colossus_shield
modifier_evo_mut_colossus_shield.name = "modifier_evo_mut_colossus_shield"
__TS__ClassExtends(modifier_evo_mut_colossus_shield, BaseGroup4PermanentModifier)
function modifier_evo_mut_colossus_shield.prototype.GetTexture(self)
    return "abaddon_aphotic_shield"
end
function modifier_evo_mut_colossus_shield.prototype.OnCreated(self)
    self.nextReadyTime = 0
    self.cooldownSeconds = 5
    if not IsServer() then
        return
    end
    self:StartIntervalThink(0.2)
end
function modifier_evo_mut_colossus_shield.prototype.OnRefresh(self)
    self.cooldownSeconds = 5
end
function modifier_evo_mut_colossus_shield.prototype.OnIntervalThink(self)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not parent or parent:IsNull() or not parent:IsAlive() or parent:IsIllusion() then
        return
    end
    local now = GameRules:GetDOTATime(false, false)
    if now < (self.nextReadyTime or 0) then
        return
    end
    local enemies = FindUnitsInRadius(
        parent:GetTeamNumber(),
        parent:GetAbsOrigin(),
        nil,
        1400,
        2,
        1,
        0,
        0,
        false
    )
    for ____, enemy in ipairs(enemies) do
        do
            if not enemy or enemy:IsNull() or not enemy:IsAlive() then
                goto __continue18
            end
            if not enemy:IsStunned() and not enemy:IsRooted() and not enemy:IsSilenced() and not enemy:IsTaunted() then
                goto __continue18
            end
            local mods = enemy:FindAllModifiers()
            local causedByParent = false
            for ____, m in ipairs(mods) do
                if m and not m:IsNull() and m:IsDebuff() and m:GetCaster() == parent then
                    causedByParent = true
                    break
                end
            end
            if causedByParent then
                self.nextReadyTime = now + (self.cooldownSeconds or 5)
                local shieldValue = math.max(
                    100,
                    math.floor(parent:GetMaxHealth() * 0.12 + 0.5)
                )
                parent:AddNewModifier(parent, nil, "modifier_evo_mut_colossus_barrier", {duration = 4, shield = shieldValue})
                EmitSoundOn("Hero_Abaddon.AphoticShield.Cast", parent)
                break
            end
        end
        ::__continue18::
    end
end
modifier_evo_mut_colossus_shield = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_mut_colossus_shield")},
    modifier_evo_mut_colossus_shield
)
____exports.modifier_evo_mut_colossus_shield = modifier_evo_mut_colossus_shield
____exports.modifier_evo_mut_colossus_barrier = __TS__Class()
local modifier_evo_mut_colossus_barrier = ____exports.modifier_evo_mut_colossus_barrier
modifier_evo_mut_colossus_barrier.name = "modifier_evo_mut_colossus_barrier"
__TS__ClassExtends(modifier_evo_mut_colossus_barrier, BaseModifier)
function modifier_evo_mut_colossus_barrier.prototype.IsHidden(self)
    return false
end
function modifier_evo_mut_colossus_barrier.prototype.IsDebuff(self)
    return false
end
function modifier_evo_mut_colossus_barrier.prototype.IsPurgable(self)
    return true
end
function modifier_evo_mut_colossus_barrier.prototype.GetTexture(self)
    return "abaddon_aphotic_shield"
end
function modifier_evo_mut_colossus_barrier.prototype.OnCreated(self, params)
    local val = math.max(
        100,
        math.floor((params and params.shield or 200) + 0.5)
    )
    self.maxBarrier = val
    self.remainingBarrier = val
    if not IsServer() then
        return
    end
    self:SetStackCount(val)
end
function modifier_evo_mut_colossus_barrier.prototype.OnRefresh(self, params)
    local val = math.max(
        100,
        math.floor((params and params.shield or 200) + 0.5)
    )
    self.maxBarrier = math.max(self.maxBarrier or val, val)
    self.remainingBarrier = math.max(self.remainingBarrier or 0, val)
    if not IsServer() then
        return
    end
    self:SetStackCount(math.floor(self.remainingBarrier + 0.5))
end
function modifier_evo_mut_colossus_barrier.prototype.DeclareFunctions(self)
    return {dotaModifierFunction(nil, "MODIFIER_PROPERTY_INCOMING_DAMAGE_CONSTANT")}
end
function modifier_evo_mut_colossus_barrier.prototype.GetModifierIncomingDamageConstant(self, event)
    if IsClient() then
        if event.report_max then
            return self.maxBarrier or self:GetStackCount()
        end
        return self:GetStackCount()
    end
    local rem = self.remainingBarrier or 0
    if rem <= 0 or event.damage <= 0 then
        return 0
    end
    local absorbed = math.min(rem, event.damage)
    self.remainingBarrier = rem - absorbed
    self:SetStackCount(math.max(
        0,
        math.floor(self.remainingBarrier + 0.5)
    ))
    if self.remainingBarrier <= 0 then
        self:Destroy()
    end
    return -absorbed
end
modifier_evo_mut_colossus_barrier = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_mut_colossus_barrier")},
    modifier_evo_mut_colossus_barrier
)
____exports.modifier_evo_mut_colossus_barrier = modifier_evo_mut_colossus_barrier
____exports.modifier_evo_mut_adaptive_carapace = __TS__Class()
local modifier_evo_mut_adaptive_carapace = ____exports.modifier_evo_mut_adaptive_carapace
modifier_evo_mut_adaptive_carapace.name = "modifier_evo_mut_adaptive_carapace"
__TS__ClassExtends(modifier_evo_mut_adaptive_carapace, BaseGroup4PermanentModifier)
function modifier_evo_mut_adaptive_carapace.prototype.GetTexture(self)
    return "morphling_morph_str"
end
function modifier_evo_mut_adaptive_carapace.prototype.OnCreated(self)
    self.physAccum = 0
    self.magicAccum = 0
    self.windowResetTime = 0
end
function modifier_evo_mut_adaptive_carapace.prototype.OnRefresh(self)
    self.physAccum = self.physAccum or 0
    self.magicAccum = self.magicAccum or 0
end
function modifier_evo_mut_adaptive_carapace.prototype.DeclareFunctions(self)
    return {dotaModifierFunction(nil, "MODIFIER_EVENT_ON_TAKEDAMAGE")}
end
function modifier_evo_mut_adaptive_carapace.prototype.OnTakeDamage(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not parent or parent:IsNull() or not parent:IsAlive() or parent:IsIllusion() then
        return
    end
    if event.unit ~= parent or event.attacker == parent or event.damage <= 0 then
        return
    end
    local now = GameRules:GetDOTATime(false, false)
    if now >= (self.windowResetTime or 0) then
        self.physAccum = 0
        self.magicAccum = 0
        self.windowResetTime = now + 3
    end
    local threshold = parent:GetMaxHealth() * 0.25
    if event.damage_type == 1 then
        self.physAccum = (self.physAccum or 0) + event.damage
        if self.physAccum >= threshold then
            self.physAccum = 0
            parent:AddNewModifier(parent, nil, "modifier_evo_mut_adaptive_phys", {duration = 5})
            EmitSoundOn("Item.CrimsonGuard.Cast", parent)
        end
    elseif event.damage_type == 2 then
        self.magicAccum = (self.magicAccum or 0) + event.damage
        if self.magicAccum >= threshold then
            self.magicAccum = 0
            parent:AddNewModifier(parent, nil, "modifier_evo_mut_adaptive_magic", {duration = 5})
            EmitSoundOn("DOTA_Item.Pipe.Activate", parent)
        end
    end
end
modifier_evo_mut_adaptive_carapace = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_mut_adaptive_carapace")},
    modifier_evo_mut_adaptive_carapace
)
____exports.modifier_evo_mut_adaptive_carapace = modifier_evo_mut_adaptive_carapace
____exports.modifier_evo_mut_adaptive_phys = __TS__Class()
local modifier_evo_mut_adaptive_phys = ____exports.modifier_evo_mut_adaptive_phys
modifier_evo_mut_adaptive_phys.name = "modifier_evo_mut_adaptive_phys"
__TS__ClassExtends(modifier_evo_mut_adaptive_phys, BaseModifier)
function modifier_evo_mut_adaptive_phys.prototype.IsHidden(self)
    return false
end
function modifier_evo_mut_adaptive_phys.prototype.IsDebuff(self)
    return false
end
function modifier_evo_mut_adaptive_phys.prototype.IsPurgable(self)
    return true
end
function modifier_evo_mut_adaptive_phys.prototype.GetTexture(self)
    return "sven_warcry"
end
function modifier_evo_mut_adaptive_phys.prototype.DeclareFunctions(self)
    return {dotaModifierFunction(nil, "MODIFIER_PROPERTY_INCOMING_PHYSICAL_DAMAGE_PERCENTAGE")}
end
function modifier_evo_mut_adaptive_phys.prototype.GetModifierIncomingPhysicalDamage_Percentage(self)
    return -35
end
modifier_evo_mut_adaptive_phys = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_mut_adaptive_phys")},
    modifier_evo_mut_adaptive_phys
)
____exports.modifier_evo_mut_adaptive_phys = modifier_evo_mut_adaptive_phys
____exports.modifier_evo_mut_adaptive_magic = __TS__Class()
local modifier_evo_mut_adaptive_magic = ____exports.modifier_evo_mut_adaptive_magic
modifier_evo_mut_adaptive_magic.name = "modifier_evo_mut_adaptive_magic"
__TS__ClassExtends(modifier_evo_mut_adaptive_magic, BaseModifier)
function modifier_evo_mut_adaptive_magic.prototype.IsHidden(self)
    return false
end
function modifier_evo_mut_adaptive_magic.prototype.IsDebuff(self)
    return false
end
function modifier_evo_mut_adaptive_magic.prototype.IsPurgable(self)
    return true
end
function modifier_evo_mut_adaptive_magic.prototype.GetTexture(self)
    return "antimage_counterspell"
end
function modifier_evo_mut_adaptive_magic.prototype.DeclareFunctions(self)
    return {dotaModifierFunction(nil, "MODIFIER_PROPERTY_MAGICAL_RESISTANCE_BONUS")}
end
function modifier_evo_mut_adaptive_magic.prototype.GetModifierMagicalResistanceBonus(self)
    return 35
end
modifier_evo_mut_adaptive_magic = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_mut_adaptive_magic")},
    modifier_evo_mut_adaptive_magic
)
____exports.modifier_evo_mut_adaptive_magic = modifier_evo_mut_adaptive_magic
____exports.modifier_evo_mut_chain_detonation = __TS__Class()
local modifier_evo_mut_chain_detonation = ____exports.modifier_evo_mut_chain_detonation
modifier_evo_mut_chain_detonation.name = "modifier_evo_mut_chain_detonation"
__TS__ClassExtends(modifier_evo_mut_chain_detonation, BaseGroup4PermanentModifier)
function modifier_evo_mut_chain_detonation.prototype.GetTexture(self)
    return "sandking_caustic_finale"
end
function modifier_evo_mut_chain_detonation.prototype.OnCreated(self)
    self.lastBurstTime = 0
    self.burstCountInTick = 0
end
function modifier_evo_mut_chain_detonation.prototype.DeclareFunctions(self)
    return {dotaModifierFunction(nil, "MODIFIER_EVENT_ON_DEATH")}
end
function modifier_evo_mut_chain_detonation.prototype.OnDeath(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not parent or parent:IsNull() or event.attacker ~= parent or event.unit == parent then
        return
    end
    if parent:IsIllusion() then
        return
    end
    local victim = event.unit
    if not victim or victim:IsNull() or victim:IsBuilding() or victim:IsIllusion() then
        return
    end
    if victim:GetTeamNumber() == parent:GetTeamNumber() then
        return
    end
    local now = GameRules:GetDOTATime(false, false)
    if now - (self.lastBurstTime or 0) > 0.1 then
        self.lastBurstTime = now
        self.burstCountInTick = 0
    end
    if (self.burstCountInTick or 0) >= 8 then
        return
    end
    self.burstCountInTick = (self.burstCountInTick or 0) + 1
    local pos = victim:GetAbsOrigin()
    local blastDmg = math.min(
        900,
        victim:GetMaxHealth() * 0.18
    )
    local enemies = FindUnitsInRadius(
        parent:GetTeamNumber(),
        pos,
        nil,
        350,
        2,
        bit.bor(1, 18),
        0,
        0,
        false
    )
    for ____, enemy in ipairs(enemies) do
        do
            if not enemy or enemy:IsNull() or not enemy:IsAlive() or enemy == victim then
                goto __continue76
            end
            ApplyDamage({
                victim = enemy,
                attacker = parent,
                damage = blastDmg,
                damage_type = 2,
                damage_flags = 1024
            })
        end
        ::__continue76::
    end
    local pfx = ParticleManager:CreateParticle("particles/units/heroes/hero_lina/lina_spell_light_strike_array.vpcf", 8, nil)
    ParticleManager:SetParticleControl(pfx, 0, pos)
    ParticleManager:SetParticleControl(
        pfx,
        1,
        Vector(350, 1, 1)
    )
    ParticleManager:ReleaseParticleIndex(pfx)
    EmitSoundOnLocationWithCaster(pos, "Ability.LightStrikeArray", parent)
end
modifier_evo_mut_chain_detonation = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_mut_chain_detonation")},
    modifier_evo_mut_chain_detonation
)
____exports.modifier_evo_mut_chain_detonation = modifier_evo_mut_chain_detonation
____exports.modifier_evo_mut_aftermath_burst = __TS__Class()
local modifier_evo_mut_aftermath_burst = ____exports.modifier_evo_mut_aftermath_burst
modifier_evo_mut_aftermath_burst.name = "modifier_evo_mut_aftermath_burst"
__TS__ClassExtends(modifier_evo_mut_aftermath_burst, BaseGroup4PermanentModifier)
function modifier_evo_mut_aftermath_burst.prototype.GetTexture(self)
    return "techies_suicide"
end
function modifier_evo_mut_aftermath_burst.prototype.DeclareFunctions(self)
    return {dotaModifierFunction(nil, "MODIFIER_EVENT_ON_DEATH")}
end
function modifier_evo_mut_aftermath_burst.prototype.OnDeath(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not parent or parent:IsNull() or event.unit ~= parent then
        return
    end
    if parent:IsIllusion() or parent:IsReincarnating() then
        return
    end
    local deathPos = parent:GetAbsOrigin()
    local team = parent:GetTeamNumber()
    GameRules:GetGameModeEntity():SetContextThink(
        DoUniqueString("EvoAftermathBurst"),
        function()
            if not parent or parent:IsNull() then
                return nil
            end
            local enemies = FindUnitsInRadius(
                team,
                deathPos,
                nil,
                425,
                2,
                bit.bor(1, 18),
                0,
                0,
                false
            )
            local killedHero = false
            for ____, enemy in ipairs(enemies) do
                do
                    if not enemy or enemy:IsNull() or not enemy:IsAlive() then
                        goto __continue87
                    end
                    local wasHero = enemy:IsRealHero()
                    local dmg = math.min(
                        1200,
                        enemy:GetMaxHealth() * 0.2
                    )
                    ApplyDamage({
                        victim = enemy,
                        attacker = parent,
                        damage = dmg,
                        damage_type = 4,
                        damage_flags = 1024
                    })
                    if wasHero and not enemy:IsAlive() then
                        killedHero = true
                    end
                end
                ::__continue87::
            end
            if killedHero and parent:IsHero() and not parent:IsAlive() then
                local hero = parent
                local rem = hero:GetTimeUntilRespawn()
                if rem > 2 then
                    hero:SetTimeUntilRespawn(math.max(1, rem * 0.5))
                end
            end
            local pfx = ParticleManager:CreateParticle("particles/units/heroes/hero_lina/lina_spell_light_strike_array.vpcf", 8, nil)
            ParticleManager:SetParticleControl(pfx, 0, deathPos)
            ParticleManager:SetParticleControl(
                pfx,
                1,
                Vector(425, 1, 1)
            )
            ParticleManager:ReleaseParticleIndex(pfx)
            EmitSoundOnLocationWithCaster(deathPos, "Hero_Nevermore.RequiemOfSouls", parent)
            return nil
        end,
        1
    )
end
modifier_evo_mut_aftermath_burst = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_mut_aftermath_burst")},
    modifier_evo_mut_aftermath_burst
)
____exports.modifier_evo_mut_aftermath_burst = modifier_evo_mut_aftermath_burst
return ____exports
