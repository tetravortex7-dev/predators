local ____lualib = require("lualib_bundle")
local Set = ____lualib.Set
local __TS__New = ____lualib.__TS__New
local __TS__Class = ____lualib.__TS__Class
local __TS__StringStartsWith = ____lualib.__TS__StringStartsWith
local Map = ____lualib.Map
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["10"] = 1,["11"] = 2,["12"] = 3,["13"] = 47,["14"] = 49,["15"] = 49,["16"] = 49,["17"] = 49,["18"] = 49,["19"] = 49,["20"] = 49,["21"] = 57,["22"] = 57,["23"] = 57,["25"] = 57,["26"] = 60,["27"] = 61,["30"] = 62,["31"] = 60,["32"] = 65,["33"] = 72,["36"] = 73,["37"] = 73,["38"] = 73,["39"] = 73,["40"] = 73,["41"] = 73,["42"] = 73,["43"] = 74,["44"] = 74,["45"] = 74,["46"] = 74,["47"] = 74,["48"] = 74,["49"] = 74,["50"] = 75,["51"] = 75,["52"] = 75,["53"] = 75,["54"] = 75,["55"] = 75,["56"] = 75,["57"] = 76,["58"] = 77,["59"] = 77,["60"] = 77,["61"] = 77,["62"] = 77,["63"] = 77,["64"] = 79,["65"] = 80,["66"] = 81,["67"] = 82,["69"] = 85,["70"] = 86,["71"] = 87,["73"] = 90,["74"] = 65,["75"] = 93,["76"] = 94,["77"] = 94,["78"] = 94,["79"] = 94,["80"] = 94,["81"] = 94,["82"] = 94,["83"] = 93,["84"] = 97,["85"] = 98,["88"] = 99,["89"] = 100,["90"] = 101,["91"] = 102,["93"] = 104,["95"] = 97,["96"] = 108,["97"] = 109,["100"] = 110,["101"] = 111,["102"] = 112,["103"] = 113,["105"] = 115,["107"] = 108,["108"] = 119,["109"] = 120,["112"] = 121,["113"] = 122,["116"] = 124,["117"] = 125,["118"] = 126,["120"] = 128,["121"] = 130,["122"] = 131,["123"] = 132,["126"] = 135,["127"] = 119,["128"] = 138,["129"] = 142,["130"] = 143,["131"] = 144,["133"] = 146,["134"] = 147,["135"] = 148,["136"] = 149,["141"] = 138,["142"] = 156,["143"] = 160,["144"] = 161,["146"] = 163,["147"] = 164,["149"] = 156,["150"] = 168,["151"] = 169,["154"] = 170,["155"] = 172,["156"] = 174,["158"] = 175,["159"] = 175,["161"] = 177,["162"] = 181,["163"] = 181,["165"] = 182,["166"] = 184,["167"] = 185,["168"] = 186,["170"] = 188,["171"] = 189,["173"] = 192,["174"] = 192,["175"] = 194,["176"] = 195,["178"] = 196,["179"] = 196,["181"] = 197,["182"] = 202,["183"] = 202,["191"] = 168,["192"] = 208,["193"] = 211,["194"] = 211,["196"] = 213,["199"] = 215,["200"] = 216,["202"] = 219,["203"] = 220,["204"] = 221,["205"] = 222,["206"] = 222,["207"] = 222,["209"] = 222,["210"] = 226,["211"] = 227,["213"] = 208,["214"] = 231,["215"] = 232,["218"] = 234,["219"] = 235,["220"] = 236,["222"] = 239,["223"] = 240,["224"] = 241,["225"] = 242,["227"] = 245,["228"] = 246,["230"] = 249,["231"] = 250,["232"] = 250,["233"] = 250,["234"] = 250,["235"] = 250,["236"] = 250,["237"] = 250,["238"] = 251,["239"] = 252,["240"] = 253,["241"] = 254,["242"] = 254,["243"] = 254,["244"] = 254,["245"] = 254,["246"] = 254,["247"] = 254,["249"] = 257,["250"] = 258,["252"] = 261,["253"] = 262,["255"] = 231,["256"] = 266,["257"] = 269,["258"] = 269,["260"] = 271,["261"] = 271,["263"] = 273,["264"] = 274,["265"] = 274,["267"] = 276,["268"] = 278,["269"] = 279,["270"] = 280,["272"] = 282,["274"] = 285,["275"] = 286,["276"] = 287,["278"] = 288,["279"] = 289,["280"] = 289,["282"] = 290,["283"] = 290,["284"] = 290,["285"] = 290,["286"] = 290,["291"] = 298,["292"] = 298,["293"] = 298,["294"] = 298,["295"] = 298,["296"] = 298,["297"] = 298,["298"] = 305,["299"] = 306,["300"] = 308,["301"] = 314,["302"] = 315,["303"] = 316,["305"] = 319,["306"] = 320,["307"] = 320,["308"] = 322,["309"] = 323,["310"] = 324,["312"] = 326,["313"] = 320,["314"] = 320,["315"] = 320,["317"] = 332,["318"] = 333,["319"] = 333,["320"] = 333,["321"] = 333,["322"] = 333,["323"] = 333,["324"] = 333,["326"] = 335,["327"] = 336,["329"] = 339,["331"] = 340,["332"] = 340,["334"] = 341,["335"] = 342,["336"] = 342,["338"] = 343,["339"] = 345,["340"] = 350,["342"] = 352,["345"] = 340,["349"] = 356,["351"] = 357,["352"] = 358,["353"] = 358,["355"] = 359,["356"] = 360,["357"] = 360,["358"] = 360,["359"] = 360,["361"] = 362,["362"] = 363,["367"] = 367,["368"] = 369,["369"] = 370,["371"] = 373,["372"] = 266,["373"] = 376,["374"] = 380,["375"] = 381,["378"] = 383,["379"] = 384,["380"] = 385,["381"] = 386,["382"] = 387,["383"] = 388,["384"] = 389,["385"] = 390,["388"] = 393,["390"] = 396,["392"] = 397,["393"] = 397,["395"] = 398,["396"] = 399,["397"] = 400,["398"] = 401,["403"] = 376,["404"] = 406,["405"] = 407,["406"] = 408,["407"] = 409,["408"] = 413,["410"] = 415,["411"] = 406,["412"] = 418,["413"] = 419,["414"] = 418,["415"] = 58});
local ____exports = {}
local ____hero_state_transfer = require("lib.hero_state_transfer")
local captureHeroTransferState = ____hero_state_transfer.captureHeroTransferState
local restoreHeroTransferState = ____hero_state_transfer.restoreHeroTransferState
local EF_NODRAW = 32
local KEEP_MAP_UTILITY_ABILITIES = __TS__New(Set, {
    "abyssal_underlord_portal_warp",
    "twin_gate_portal_warp",
    "ability_pluck_famango",
    "ability_capture",
    "ability_lamp_use"
})
____exports.HeroAppearance = __TS__Class()
local HeroAppearance = ____exports.HeroAppearance
HeroAppearance.name = "HeroAppearance"
function HeroAppearance.prototype.____constructor(self)
end
function HeroAppearance.setScale(self, hero, scale)
    if not self:isValidUnit(hero) then
        return
    end
    hero:SetModelScale(math.max(0.1, scale))
end
function HeroAppearance.setColor(self, hero, r, g, b, alpha)
    if not self:isValidUnit(hero) then
        return
    end
    local clampedR = math.max(
        0,
        math.min(
            255,
            math.floor(r + 0.5)
        )
    )
    local clampedG = math.max(
        0,
        math.min(
            255,
            math.floor(g + 0.5)
        )
    )
    local clampedB = math.max(
        0,
        math.min(
            255,
            math.floor(b + 0.5)
        )
    )
    local clampedAlpha = alpha ~= nil and math.max(
        0,
        math.min(
            255,
            math.floor(alpha + 0.5)
        )
    ) or nil
    local state = self:getOrCreateState(hero:entindex())
    state.color = {clampedR, clampedG, clampedB}
    if clampedAlpha ~= nil then
        state.alpha = clampedAlpha
    end
    hero:SetRenderColor(clampedR, clampedG, clampedB)
    if clampedAlpha ~= nil then
        hero:SetRenderAlpha(clampedAlpha)
    end
    self:applyColorToAttachedWearables(hero, state)
end
function HeroAppearance.resetColor(self, hero)
    self:setColor(
        hero,
        255,
        255,
        255,
        255
    )
end
function HeroAppearance.hideBaseWearables(self, hero)
    if not self:isValidUnit(hero) then
        return
    end
    local child = hero:FirstMoveChild()
    while child and not child:IsNull() and IsValidEntity(child) do
        if child:GetClassname() == "dota_item_wearable" then
            child:AddEffects(EF_NODRAW)
        end
        child = child:NextMovePeer()
    end
end
function HeroAppearance.restoreBaseWearables(self, hero)
    if not self:isValidUnit(hero) then
        return
    end
    local child = hero:FirstMoveChild()
    while child and not child:IsNull() and IsValidEntity(child) do
        if child:GetClassname() == "dota_item_wearable" then
            child:RemoveEffects(EF_NODRAW)
        end
        child = child:NextMovePeer()
    end
end
function HeroAppearance.clearCustomWearables(self, hero)
    if not self:isValidUnit(hero) then
        return
    end
    local state = self.stateByHero:get(hero:entindex())
    if not state then
        return
    end
    for ____, particleId in ipairs(state.customParticles) do
        ParticleManager:DestroyParticle(particleId, true)
        ParticleManager:ReleaseParticleIndex(particleId)
    end
    state.customParticles = {}
    for ____, wearable in ipairs(state.customWearables) do
        if wearable and not wearable:IsNull() and IsValidEntity(wearable) then
            UTIL_Remove(wearable)
        end
    end
    state.customWearables = {}
end
function HeroAppearance.precacheWearables(self, wearables, context)
    for ____, spec in ipairs(wearables) do
        if spec.model and #spec.model > 0 then
            PrecacheModel(spec.model, context)
        end
        if spec.particles then
            for ____, vpcf in ipairs(spec.particles) do
                if vpcf and #vpcf > 0 then
                    PrecacheResource("particle", vpcf, context)
                end
            end
        end
    end
end
function HeroAppearance.precachePreset(self, preset, context)
    if preset.model and #preset.model > 0 then
        PrecacheModel(preset.model, context)
    end
    if preset.wearables then
        self:precacheWearables(preset.wearables, context)
    end
end
function HeroAppearance.equipWearables(self, hero, wearables)
    if not self:isValidUnit(hero) then
        return
    end
    self:clearCustomWearables(hero)
    local state = self:getOrCreateState(hero:entindex())
    for ____, spec in ipairs(wearables) do
        do
            if not spec.model or #spec.model == 0 then
                goto __continue39
            end
            local prop = SpawnEntityFromTableSynchronous("prop_dynamic", {model = spec.model})
            if not prop or prop:IsNull() or not IsValidEntity(prop) then
                goto __continue39
            end
            prop:FollowEntity(hero, true)
            local targetColor = spec.color or state.color
            if targetColor then
                prop:SetRenderColor(targetColor[1], targetColor[2], targetColor[3])
            end
            if state.alpha ~= nil then
                prop:SetRenderAlpha(state.alpha)
            end
            local ____state_customWearables_0 = state.customWearables
            ____state_customWearables_0[#____state_customWearables_0 + 1] = prop
            if spec.particles then
                for ____, vpcf in ipairs(spec.particles) do
                    do
                        if not vpcf or #vpcf == 0 then
                            goto __continue45
                        end
                        local pid = ParticleManager:CreateParticle(vpcf, 1, prop)
                        local ____state_customParticles_1 = state.customParticles
                        ____state_customParticles_1[#____state_customParticles_1 + 1] = pid
                    end
                    ::__continue45::
                end
            end
        end
        ::__continue39::
    end
end
function HeroAppearance.setDisplayName(self, hero, displayName, labelColor)
    if labelColor == nil then
        labelColor = {212, 184, 118}
    end
    if not self:isValidUnit(hero) then
        return
    end
    if not hero:IsRealHero() then
        hero:SetCustomHealthLabel(displayName, labelColor[1], labelColor[2], labelColor[3])
    end
    local playerId = hero:GetPlayerOwnerID()
    if PlayerResource:IsValidPlayerID(playerId) then
        local key = tostring(playerId)
        local ____temp_2 = CustomNetTables:GetTableValue("player_evo", key)
        if ____temp_2 == nil then
            ____temp_2 = {}
        end
        local existing = ____temp_2
        existing.display_name = displayName
        CustomNetTables:SetTableValue("player_evo", key, existing)
    end
end
function HeroAppearance.applyPreset(self, hero, preset)
    if not self:isValidUnit(hero) then
        return
    end
    if preset.model and #preset.model > 0 then
        hero:SetOriginalModel(preset.model)
        hero:SetModel(preset.model)
    end
    if preset.hideBaseWearables == true then
        self:hideBaseWearables(hero)
    elseif preset.hideBaseWearables == false then
        self:restoreBaseWearables(hero)
    end
    if preset.scale ~= nil then
        self:setScale(hero, preset.scale)
    end
    if preset.color ~= nil then
        self:setColor(
            hero,
            preset.color[1],
            preset.color[2],
            preset.color[3],
            preset.alpha
        )
    elseif preset.alpha ~= nil then
        local state = self:getOrCreateState(hero:entindex())
        local c = state.color or ({255, 255, 255})
        self:setColor(
            hero,
            c[1],
            c[2],
            c[3],
            preset.alpha
        )
    end
    if preset.wearables ~= nil then
        self:equipWearables(hero, preset.wearables)
    end
    if preset.displayName ~= nil then
        self:setDisplayName(hero, preset.displayName, preset.labelColor)
    end
end
function HeroAppearance.replaceHeroPreservingState(self, playerId, newHeroClass, options)
    if options == nil then
        options = {}
    end
    if not PlayerResource:IsValidPlayerID(playerId) then
        return nil
    end
    local oldHero = PlayerResource:GetSelectedHeroEntity(playerId)
    if not oldHero or oldHero:IsNull() or not IsValidEntity(oldHero) then
        return nil
    end
    local forceReplace = options.forceReplace == true
    if oldHero:GetUnitName() == newHeroClass and not forceReplace then
        if options.appearance then
            self:applyPreset(oldHero, options.appearance)
        end
        return oldHero
    end
    local savedAbilities = {}
    if options.preserveAbilities then
        for ____, abilityName in ipairs(options.preserveAbilities) do
            do
                local ability = oldHero:FindAbilityByName(abilityName)
                if not ability or ability:IsNull() then
                    goto __continue69
                end
                savedAbilities[#savedAbilities + 1] = {
                    name = abilityName,
                    level = ability:GetLevel(),
                    cooldown = ability:GetCooldownTimeRemaining()
                }
            end
            ::__continue69::
        end
    end
    local transferSnapshot = captureHeroTransferState(
        nil,
        playerId,
        oldHero,
        options.targetLevel,
        options.targetXp
    )
    self:clearCustomWearables(oldHero)
    self.stateByHero:delete(oldHero:entindex())
    PlayerResource:ReplaceHeroWithNoTransfer(playerId, newHeroClass, transferSnapshot.totalGold, 0)
    local newHero = PlayerResource:GetSelectedHeroEntity(playerId)
    if not newHero or newHero:IsNull() or not IsValidEntity(newHero) then
        return nil
    end
    if oldHero ~= newHero and not oldHero:IsNull() and IsValidEntity(oldHero) then
        GameRules:GetGameModeEntity():SetContextThink(
            DoUniqueString("EvoRemoveOldHero"),
            function()
                if not oldHero:IsNull() and IsValidEntity(oldHero) then
                    UTIL_Remove(oldHero)
                end
                return nil
            end,
            0.05
        )
    end
    if transferSnapshot.xp > 0 then
        newHero:AddExperience(
            transferSnapshot.xp,
            0,
            false,
            false,
            0
        )
    end
    while newHero:GetLevel() < transferSnapshot.level do
        newHero:HeroLevelUp(false)
    end
    if options.stripDefaultAbilities == true then
        do
            local i = 0
            while i < newHero:GetAbilityCount() do
                do
                    local ability = newHero:GetAbilityByIndex(i)
                    if not ability or ability:IsNull() then
                        goto __continue79
                    end
                    local name = ability:GetAbilityName()
                    if __TS__StringStartsWith(name, "special_bonus_") or __TS__StringStartsWith(name, "evo_empty_slot_") or name == "generic_hidden" or KEEP_MAP_UTILITY_ABILITIES:has(name) then
                        goto __continue79
                    end
                    newHero:RemoveAbilityByHandle(ability)
                end
                ::__continue79::
                i = i + 1
            end
        end
    end
    for ____, saved in ipairs(savedAbilities) do
        do
            local ability = newHero:FindAbilityByName(saved.name) or newHero:AddAbility(saved.name)
            if not ability or ability:IsNull() then
                goto __continue82
            end
            if saved.level > 0 then
                ability:SetLevel(math.min(
                    ability:GetMaxLevel(),
                    saved.level
                ))
            end
            if saved.cooldown > 0 then
                ability:StartCooldown(saved.cooldown)
            end
        end
        ::__continue82::
    end
    restoreHeroTransferState(nil, playerId, newHero, transferSnapshot)
    if options.appearance then
        self:applyPreset(newHero, options.appearance)
    end
    return newHero
end
function HeroAppearance.applyColorToAttachedWearables(self, hero, state)
    local color = state.color
    if not color then
        return
    end
    local child = hero:FirstMoveChild()
    while child and not child:IsNull() and IsValidEntity(child) do
        local cls = child:GetClassname()
        if cls == "dota_item_wearable" or cls == "prop_dynamic" then
            local modelEnt = child
            modelEnt:SetRenderColor(color[1], color[2], color[3])
            if state.alpha ~= nil then
                modelEnt:SetRenderAlpha(state.alpha)
            end
        end
        child = child:NextMovePeer()
    end
    for ____, wearable in ipairs(state.customWearables) do
        do
            if not wearable or wearable:IsNull() or not IsValidEntity(wearable) then
                goto __continue93
            end
            local modelEnt = wearable
            modelEnt:SetRenderColor(color[1], color[2], color[3])
            if state.alpha ~= nil then
                modelEnt:SetRenderAlpha(state.alpha)
            end
        end
        ::__continue93::
    end
end
function HeroAppearance.getOrCreateState(self, entIndex)
    local state = self.stateByHero:get(entIndex)
    if not state then
        state = {customWearables = {}, customParticles = {}}
        self.stateByHero:set(entIndex, state)
    end
    return state
end
function HeroAppearance.isValidUnit(self, unit)
    return unit ~= nil and not unit:IsNull() and IsValidEntity(unit)
end
HeroAppearance.stateByHero = __TS__New(Map)
return ____exports
