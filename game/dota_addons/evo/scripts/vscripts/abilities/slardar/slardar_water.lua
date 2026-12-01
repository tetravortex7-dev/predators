local ____lualib = require("lualib_bundle")
local __TS__ArrayMap = ____lualib.__TS__ArrayMap
local __TS__ArraySplice = ____lualib.__TS__ArraySplice
local __TS__Class = ____lualib.__TS__Class
local __TS__ClassExtends = ____lualib.__TS__ClassExtends
local __TS__DecorateLegacy = ____lualib.__TS__DecorateLegacy
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["10"] = 1,["11"] = 2,["12"] = 3,["13"] = 4,["14"] = 5,["15"] = 8,["16"] = 10,["17"] = 11,["18"] = 13,["19"] = 14,["20"] = 14,["21"] = 13,["22"] = 16,["23"] = 17,["24"] = 18,["25"] = 19,["27"] = 21,["28"] = 16,["29"] = 24,["30"] = 25,["31"] = 25,["33"] = 26,["34"] = 26,["36"] = 27,["37"] = 24,["38"] = 30,["39"] = 34,["40"] = 34,["42"] = 35,["43"] = 35,["45"] = 36,["46"] = 36,["48"] = 37,["49"] = 30,["50"] = 47,["51"] = 49,["53"] = 50,["54"] = 50,["55"] = 51,["56"] = 52,["58"] = 50,["61"] = 49,["62"] = 57,["63"] = 58,["66"] = 59,["67"] = 60,["68"] = 61,["69"] = 57,["70"] = 69,["71"] = 70,["72"] = 70,["74"] = 72,["75"] = 76,["77"] = 78,["78"] = 79,["79"] = 79,["81"] = 80,["83"] = 81,["84"] = 81,["86"] = 82,["87"] = 83,["88"] = 84,["89"] = 85,["91"] = 87,["92"] = 88,["93"] = 89,["94"] = 90,["98"] = 81,["101"] = 93,["102"] = 69,["103"] = 96,["104"] = 97,["105"] = 97,["107"] = 98,["108"] = 99,["109"] = 99,["111"] = 100,["112"] = 101,["113"] = 101,["115"] = 102,["116"] = 103,["117"] = 96,["118"] = 114,["119"] = 120,["122"] = 121,["125"] = 122,["128"] = 123,["129"] = 114,["130"] = 141,["131"] = 147,["134"] = 148,["137"] = 149,["140"] = 150,["141"] = 151,["142"] = 153,["143"] = 158,["144"] = 159,["145"] = 159,["146"] = 159,["147"] = 159,["148"] = 159,["149"] = 160,["150"] = 160,["151"] = 160,["152"] = 160,["153"] = 160,["154"] = 162,["155"] = 163,["156"] = 164,["157"] = 164,["158"] = 166,["159"] = 167,["160"] = 168,["161"] = 169,["162"] = 170,["164"] = 172,["165"] = 173,["166"] = 174,["167"] = 175,["168"] = 176,["170"] = 178,["171"] = 178,["172"] = 178,["173"] = 178,["174"] = 178,["175"] = 178,["176"] = 178,["177"] = 178,["178"] = 178,["179"] = 178,["180"] = 178,["181"] = 189,["182"] = 193,["184"] = 194,["185"] = 194,["187"] = 195,["188"] = 196,["190"] = 202,["191"] = 203,["192"] = 204,["193"] = 205,["194"] = 206,["195"] = 207,["196"] = 208,["197"] = 209,["198"] = 210,["199"] = 211,["200"] = 212,["207"] = 217,["208"] = 164,["209"] = 164,["210"] = 164,["211"] = 141,["212"] = 223,["213"] = 224,["214"] = 223,["215"] = 224,["217"] = 224,["218"] = 225,["219"] = 226,["220"] = 227,["221"] = 228,["222"] = 223,["223"] = 230,["224"] = 231,["225"] = 230,["226"] = 233,["227"] = 234,["228"] = 233,["229"] = 236,["230"] = 237,["231"] = 236,["232"] = 239,["233"] = 240,["234"] = 239,["235"] = 242,["236"] = 243,["237"] = 242,["238"] = 245,["239"] = 246,["240"] = 245,["241"] = 248,["242"] = 253,["243"] = 254,["244"] = 255,["245"] = 256,["246"] = 258,["247"] = 259,["248"] = 260,["249"] = 261,["250"] = 262,["252"] = 264,["253"] = 265,["254"] = 266,["255"] = 267,["257"] = 269,["258"] = 270,["259"] = 271,["260"] = 272,["261"] = 272,["262"] = 272,["263"] = 272,["264"] = 272,["265"] = 272,["267"] = 275,["270"] = 276,["271"] = 277,["272"] = 248,["273"] = 279,["274"] = 284,["275"] = 279,["276"] = 286,["277"] = 287,["280"] = 288,["281"] = 289,["282"] = 290,["283"] = 291,["286"] = 292,["289"] = 293,["290"] = 294,["291"] = 294,["292"] = 294,["293"] = 294,["294"] = 294,["295"] = 294,["296"] = 294,["297"] = 295,["298"] = 296,["300"] = 298,["301"] = 299,["302"] = 300,["304"] = 286,["305"] = 303,["306"] = 304,["309"] = 305,["310"] = 306,["311"] = 307,["314"] = 308,["315"] = 309,["316"] = 310,["318"] = 303,["319"] = 313,["320"] = 314,["321"] = 313,["322"] = 320,["323"] = 321,["324"] = 320,["325"] = 323,["326"] = 324,["327"] = 323,["328"] = 326,["329"] = 327,["330"] = 326,["331"] = 224,["332"] = 223,["333"] = 224,["335"] = 224,["336"] = 331,["337"] = 332,["338"] = 331,["339"] = 332,["341"] = 332,["342"] = 333,["343"] = 334,["344"] = 331,["345"] = 336,["346"] = 337,["347"] = 336,["348"] = 339,["349"] = 340,["350"] = 339,["351"] = 342,["352"] = 343,["353"] = 342,["354"] = 345,["355"] = 346,["356"] = 345,["357"] = 348,["358"] = 349,["359"] = 350,["360"] = 351,["361"] = 352,["362"] = 353,["363"] = 354,["364"] = 355,["365"] = 356,["366"] = 356,["369"] = 358,["370"] = 359,["371"] = 360,["372"] = 361,["373"] = 361,["374"] = 361,["375"] = 361,["376"] = 361,["377"] = 361,["379"] = 348,["380"] = 364,["381"] = 365,["382"] = 364,["383"] = 367,["384"] = 368,["385"] = 367,["386"] = 370,["387"] = 371,["388"] = 370,["389"] = 332,["390"] = 331,["391"] = 332,["393"] = 332});
local ____exports = {}
local ____dota_ts_adapter = require("lib.dota_ts_adapter")
local BaseModifier = ____dota_ts_adapter.BaseModifier
local dotaModifierFunction = ____dota_ts_adapter.dotaModifierFunction
local dotaModifierState = ____dota_ts_adapter.dotaModifierState
local registerModifier = ____dota_ts_adapter.registerModifier
local SCRIPT_PATH = "abilities/slardar/slardar_water"
LinkLuaModifier("modifier_evo_slardar_mark", SCRIPT_PATH, 0)
LinkLuaModifier("modifier_evo_slardar_puddle_slow", SCRIPT_PATH, 0)
____exports.df = function(____, names) return __TS__ArrayMap(
    names,
    function(____, n) return dotaModifierFunction(nil, n) end
) end
____exports.ds = function(____, names)
    local out = {}
    for ____, n in ipairs(names) do
        out[dotaModifierState(nil, n)] = true
    end
    return out
end
function ____exports.isValidSlardarUnit(self, entity)
    if not entity or entity:IsNull() or not IsValidEntity(entity) then
        return false
    end
    if not entity:IsBaseNPC() then
        return false
    end
    return entity:IsAlive()
end
function ____exports.isValidSlardarEnemy(self, caster, target)
    if not ____exports.isValidSlardarUnit(nil, caster) or not ____exports.isValidSlardarUnit(nil, target) then
        return false
    end
    if target:GetTeamNumber() == caster:GetTeamNumber() then
        return false
    end
    if target:IsBuilding() or target:IsOther() or target:IsOutOfGame() then
        return false
    end
    return true
end
local waterZones = {}
local function pruneExpiredWaterZones(self, now)
    do
        local i = #waterZones - 1
        while i >= 0 do
            if waterZones[i + 1].expiresAt <= now then
                __TS__ArraySplice(waterZones, i, 1)
            end
            i = i - 1
        end
    end
end
function ____exports.registerWaterZone(self, pos, radius, duration)
    if radius <= 0 or duration <= 0 then
        return
    end
    local now = GameRules:GetGameTime()
    pruneExpiredWaterZones(nil, now)
    waterZones[#waterZones + 1] = {x = pos.x, y = pos.y, radiusSq = radius * radius, expiresAt = now + duration}
end
function ____exports.isUnitInWater(self, unit)
    if not ____exports.isValidSlardarUnit(nil, unit) then
        return false
    end
    if unit:HasModifier("modifier_evo_slardar_tide_r_buff") or unit:HasModifier("modifier_evo_slardar_exec_r_buff") or unit:HasModifier("modifier_evo_slardar_paragon_r_buff") then
        return true
    end
    local pos = unit:GetAbsOrigin()
    if pos.z <= 20 then
        return true
    end
    local now = GameRules:GetGameTime()
    do
        local i = #waterZones - 1
        while i >= 0 do
            do
                local z = waterZones[i + 1]
                if z.expiresAt <= now then
                    __TS__ArraySplice(waterZones, i, 1)
                    goto __continue23
                end
                local dx = pos.x - z.x
                local dy = pos.y - z.y
                if dx * dx + dy * dy <= z.radiusSq then
                    return true
                end
            end
            ::__continue23::
            i = i - 1
        end
    end
    return false
end
function ____exports.getSlardarPhysAbilityAmp(self, caster)
    if not ____exports.isValidSlardarUnit(nil, caster) then
        return 1
    end
    local rMod = caster:FindModifierByName("modifier_evo_slardar_slug_r_passive")
    if not rMod or rMod:IsNull() then
        return 1
    end
    local rAb = rMod:GetAbility()
    if not rAb or rAb:IsNull() or rAb:GetLevel() < 1 then
        return 1
    end
    local ampPct = rAb:GetSpecialValueFor("phys_ability_amp_pct")
    return ampPct > 0 and 1 + ampPct / 100 or 1
end
function ____exports.applySlardarMark(self, caster, target, ability, opts)
    if not IsServer() then
        return
    end
    if not ____exports.isValidSlardarEnemy(nil, caster, target) then
        return
    end
    if not ability or ability:IsNull() then
        return
    end
    target:AddNewModifier(caster, ability, "modifier_evo_slardar_mark", {duration = opts.duration, armor_reduction = opts.armorReduction, dmg_amp_pct = opts.dmgAmpPct, is_slime = opts.isSlime and 1 or 0})
end
function ____exports.spawnSlardarPuddle(self, caster, ability, pos, opts)
    if not IsServer() then
        return
    end
    if not caster or caster:IsNull() or not IsValidEntity(caster) then
        return
    end
    if not ability or ability:IsNull() then
        return
    end
    local groundPos = GetGroundPosition(pos, caster)
    ____exports.registerWaterZone(nil, groundPos, opts.radius, opts.duration)
    local pfx = ParticleManager:CreateParticle("particles/units/heroes/hero_slardar/slardar_water_puddle.vpcf", 8, caster)
    ParticleManager:SetParticleControl(pfx, 0, groundPos)
    ParticleManager:SetParticleControl(
        pfx,
        1,
        Vector(opts.radius, opts.duration, 1)
    )
    ParticleManager:SetParticleControl(
        pfx,
        2,
        Vector(opts.duration, 0, 0)
    )
    local startTime = GameRules:GetGameTime()
    local dt = 0.05
    GameRules:GetGameModeEntity():SetContextThink(
        DoUniqueString("evo_slardar_puddle"),
        function()
            if not caster or caster:IsNull() or not IsValidEntity(caster) then
                ParticleManager:DestroyParticle(pfx, false)
                ParticleManager:ReleaseParticleIndex(pfx)
                return nil
            end
            local elapsed = GameRules:GetGameTime() - startTime
            if elapsed >= opts.duration then
                ParticleManager:DestroyParticle(pfx, false)
                ParticleManager:ReleaseParticleIndex(pfx)
                return nil
            end
            local units = FindUnitsInRadius(
                caster:GetTeamNumber(),
                groundPos,
                nil,
                opts.radius,
                2,
                1 + 18,
                0,
                0,
                false
            )
            local inPullWindow = opts.pullSpeed > 0 and elapsed >= opts.pullDelay and elapsed <= opts.pullDelay + opts.pullDuration
            for ____, enemy in ipairs(units) do
                do
                    if not ____exports.isValidSlardarEnemy(nil, caster, enemy) then
                        goto __continue41
                    end
                    if ability and not ability:IsNull() then
                        enemy:AddNewModifier(caster, ability, "modifier_evo_slardar_puddle_slow", {duration = 0.2, slow_pct = opts.slowPct, is_slime = opts.isSlime and 1 or 0})
                    end
                    if inPullWindow then
                        local ePos = enemy:GetAbsOrigin()
                        local diff = groundPos:__sub(ePos)
                        diff.z = 0
                        local dist = diff:Length2D()
                        if dist > 40 and dist <= opts.radius then
                            local step = math.min(opts.pullSpeed * dt, dist - 32)
                            local nextRaw = ePos:__add(diff:Normalized():__mul(step))
                            local nextGround = GetGroundPosition(nextRaw, enemy)
                            if GridNav:IsTraversable(nextGround) and not GridNav:IsBlocked(nextGround) then
                                enemy:SetAbsOrigin(nextGround)
                            end
                        end
                    end
                end
                ::__continue41::
            end
            return dt
        end,
        0
    )
end
____exports.modifier_evo_slardar_mark = __TS__Class()
local modifier_evo_slardar_mark = ____exports.modifier_evo_slardar_mark
modifier_evo_slardar_mark.name = "modifier_evo_slardar_mark"
__TS__ClassExtends(modifier_evo_slardar_mark, BaseModifier)
function modifier_evo_slardar_mark.prototype.____constructor(self, ...)
    BaseModifier.prototype.____constructor(self, ...)
    self.armorReduction = 0
    self.dmgAmpPct = 0
    self.isSlime = false
    self.lastDropPos = nil
end
function modifier_evo_slardar_mark.prototype.IsHidden(self)
    return false
end
function modifier_evo_slardar_mark.prototype.IsDebuff(self)
    return true
end
function modifier_evo_slardar_mark.prototype.IsPurgable(self)
    return true
end
function modifier_evo_slardar_mark.prototype.GetTexture(self)
    return self.isSlime and "tidehunter_gush" or "slardar_amplify_damage"
end
function modifier_evo_slardar_mark.prototype.GetEffectName(self)
    return "particles/units/heroes/hero_slardar/slardar_amp_damage.vpcf"
end
function modifier_evo_slardar_mark.prototype.GetEffectAttachType(self)
    return 7
end
function modifier_evo_slardar_mark.prototype.OnCreated(self, params)
    self.armorReduction = 0
    self.dmgAmpPct = 0
    self.isSlime = false
    self.lastDropPos = nil
    local ab = self:GetAbility()
    if params and params.armor_reduction ~= nil then
        self.armorReduction = params.armor_reduction
    elseif ab and not ab:IsNull() then
        self.armorReduction = ab:GetSpecialValueFor("armor_reduction")
    end
    if params and params.dmg_amp_pct ~= nil then
        self.dmgAmpPct = params.dmg_amp_pct
    elseif ab and not ab:IsNull() then
        self.dmgAmpPct = ab:GetSpecialValueFor("dmg_amp_pct")
    end
    if params and params.is_slime ~= nil then
        self.isSlime = params.is_slime == 1
    elseif ab and not ab:IsNull() then
        self.isSlime = (string.find(
            ab:GetAbilityName(),
            "slug",
            nil,
            true
        ) or 0) - 1 >= 0
    end
    if not IsServer() then
        return
    end
    self:StartIntervalThink(0.25)
    self:OnIntervalThink()
end
function modifier_evo_slardar_mark.prototype.OnRefresh(self, params)
    self:OnCreated(params)
end
function modifier_evo_slardar_mark.prototype.OnIntervalThink(self)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local caster = self:GetCaster()
    local ab = self:GetAbility()
    if not ____exports.isValidSlardarUnit(nil, parent) then
        return
    end
    if not caster or caster:IsNull() or not IsValidEntity(caster) then
        return
    end
    local pos = parent:GetAbsOrigin()
    AddFOWViewer(
        caster:GetTeamNumber(),
        pos,
        260,
        0.35,
        false
    )
    if ab and not ab:IsNull() then
        parent:AddNewModifier(caster, ab, "modifier_truesight", {duration = 0.35})
    end
    if not self.lastDropPos or pos:__sub(self.lastDropPos):Length2D() >= 85 then
        ____exports.registerWaterZone(nil, pos, 220, 3.5)
        self.lastDropPos = pos
    end
end
function modifier_evo_slardar_mark.prototype.OnDestroy(self)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    local ab = self:GetAbility()
    if not parent or parent:IsNull() or not IsValidEntity(parent) then
        return
    end
    local ts = parent:FindModifierByName("modifier_truesight")
    if ts and not ts:IsNull() and ab and not ab:IsNull() and ts:GetAbility() == ab then
        ts:Destroy()
    end
end
function modifier_evo_slardar_mark.prototype.DeclareFunctions(self)
    return ____exports.df(nil, {"MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS", "MODIFIER_PROPERTY_INCOMING_DAMAGE_PERCENTAGE", "MODIFIER_PROPERTY_PROVIDES_FOW_POSITION"})
end
function modifier_evo_slardar_mark.prototype.GetModifierPhysicalArmorBonus(self)
    return -(self.armorReduction or 0)
end
function modifier_evo_slardar_mark.prototype.GetModifierIncomingDamage_Percentage(self)
    return self.dmgAmpPct or 0
end
function modifier_evo_slardar_mark.prototype.GetModifierProvidesFOWVision(self)
    return 1
end
modifier_evo_slardar_mark = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_slardar_mark")},
    modifier_evo_slardar_mark
)
____exports.modifier_evo_slardar_mark = modifier_evo_slardar_mark
____exports.modifier_evo_slardar_puddle_slow = __TS__Class()
local modifier_evo_slardar_puddle_slow = ____exports.modifier_evo_slardar_puddle_slow
modifier_evo_slardar_puddle_slow.name = "modifier_evo_slardar_puddle_slow"
__TS__ClassExtends(modifier_evo_slardar_puddle_slow, BaseModifier)
function modifier_evo_slardar_puddle_slow.prototype.____constructor(self, ...)
    BaseModifier.prototype.____constructor(self, ...)
    self.slowPct = 12
    self.isSlime = false
end
function modifier_evo_slardar_puddle_slow.prototype.IsHidden(self)
    return false
end
function modifier_evo_slardar_puddle_slow.prototype.IsDebuff(self)
    return true
end
function modifier_evo_slardar_puddle_slow.prototype.IsPurgable(self)
    return true
end
function modifier_evo_slardar_puddle_slow.prototype.GetTexture(self)
    return self.isSlime and "venomancer_venomous_gale" or "slardar_slithereen_crush"
end
function modifier_evo_slardar_puddle_slow.prototype.OnCreated(self, params)
    self.slowPct = 12
    self.isSlime = false
    local ab = self:GetAbility()
    if params and params.slow_pct ~= nil then
        self.slowPct = params.slow_pct
    elseif ab and not ab:IsNull() then
        local v = ab:GetSpecialValueFor("puddle_slow_pct")
        if v > 0 then
            self.slowPct = v
        end
    end
    if params and params.is_slime ~= nil then
        self.isSlime = params.is_slime == 1
    elseif ab and not ab:IsNull() then
        self.isSlime = (string.find(
            ab:GetAbilityName(),
            "slug",
            nil,
            true
        ) or 0) - 1 >= 0
    end
end
function modifier_evo_slardar_puddle_slow.prototype.OnRefresh(self, params)
    self:OnCreated(params)
end
function modifier_evo_slardar_puddle_slow.prototype.DeclareFunctions(self)
    return ____exports.df(nil, {"MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE"})
end
function modifier_evo_slardar_puddle_slow.prototype.GetModifierMoveSpeedBonus_Percentage(self)
    return -(self.slowPct or 12)
end
modifier_evo_slardar_puddle_slow = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_slardar_puddle_slow")},
    modifier_evo_slardar_puddle_slow
)
____exports.modifier_evo_slardar_puddle_slow = modifier_evo_slardar_puddle_slow
return ____exports
