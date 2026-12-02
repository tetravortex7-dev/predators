local ____lualib = require("lualib_bundle")
local Set = ____lualib.Set
local __TS__New = ____lualib.__TS__New
local __TS__StringStartsWith = ____lualib.__TS__StringStartsWith
local __TS__StringEndsWith = ____lualib.__TS__StringEndsWith
local Map = ____lualib.Map
local __TS__Iterator = ____lualib.__TS__Iterator
local __TS__ArrayIncludes = ____lualib.__TS__ArrayIncludes
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["12"] = 2,["13"] = 2,["14"] = 5,["15"] = 6,["16"] = 6,["17"] = 6,["18"] = 6,["19"] = 6,["20"] = 6,["21"] = 6,["23"] = 14,["24"] = 14,["26"] = 15,["27"] = 16,["28"] = 16,["30"] = 17,["31"] = 18,["32"] = 18,["34"] = 19,["35"] = 19,["37"] = 20,["40"] = 14,["43"] = 5,["44"] = 24,["45"] = 25,["46"] = 26,["48"] = 28,["49"] = 24,["50"] = 31,["51"] = 32,["52"] = 32,["53"] = 32,["54"] = 32,["55"] = 31,["56"] = 35,["57"] = 39,["58"] = 40,["59"] = 41,["60"] = 42,["62"] = 44,["64"] = 45,["65"] = 45,["67"] = 46,["68"] = 47,["69"] = 47,["71"] = 48,["72"] = 49,["73"] = 50,["74"] = 50,["75"] = 50,["76"] = 50,["81"] = 53,["82"] = 35,["83"] = 56,["84"] = 60,["86"] = 61,["87"] = 61,["89"] = 62,["90"] = 63,["91"] = 63,["93"] = 64,["94"] = 66,["95"] = 71,["97"] = 73,["98"] = 73,["100"] = 74,["103"] = 61,["106"] = 76,["107"] = 56,["108"] = 79,["109"] = 83,["111"] = 84,["112"] = 84,["114"] = 85,["115"] = 86,["116"] = 86,["118"] = 87,["119"] = 88,["120"] = 88,["122"] = 89,["123"] = 89,["125"] = 90,["126"] = 90,["128"] = 91,["131"] = 84,["134"] = 93,["135"] = 79,["136"] = 96,["137"] = 97,["138"] = 98,["140"] = 99,["141"] = 99,["142"] = 100,["143"] = 101,["144"] = 102,["145"] = 102,["146"] = 102,["147"] = 102,["148"] = 102,["149"] = 102,["152"] = 99,["156"] = 107,["157"] = 96,["158"] = 110,["159"] = 115,["162"] = 116,["163"] = 117,["164"] = 118,["165"] = 119,["166"] = 120,["167"] = 121,["170"] = 110,["171"] = 126,["172"] = 132,["173"] = 133,["174"] = 135,["175"] = 136,["176"] = 137,["178"] = 139,["179"] = 141,["180"] = 147,["181"] = 149,["182"] = 149,["183"] = 149,["184"] = 149,["185"] = 150,["186"] = 151,["187"] = 152,["188"] = 154,["189"] = 155,["190"] = 156,["191"] = 157,["192"] = 159,["193"] = 160,["194"] = 161,["196"] = 164,["197"] = 165,["198"] = 166,["199"] = 167,["200"] = 168,["201"] = 169,["202"] = 170,["206"] = 174,["207"] = 175,["208"] = 176,["209"] = 176,["212"] = 178,["213"] = 179,["214"] = 180,["215"] = 180,["218"] = 183,["219"] = 184,["220"] = 185,["221"] = 186,["222"] = 187,["223"] = 188,["224"] = 189,["225"] = 190,["226"] = 191,["227"] = 192,["228"] = 193,["229"] = 194,["232"] = 197,["233"] = 198,["234"] = 199,["235"] = 199,["236"] = 199,["237"] = 200,["238"] = 201,["239"] = 202,["240"] = 203,["241"] = 204,["242"] = 205,["243"] = 206,["244"] = 206,["245"] = 206,["246"] = 206,["249"] = 209,["250"] = 210,["253"] = 213,["255"] = 215,["256"] = 216,["257"] = 217,["259"] = 219,["260"] = 220,["261"] = 221,["262"] = 222,["263"] = 222,["267"] = 225,["268"] = 227,["269"] = 228,["270"] = 229,["271"] = 230,["274"] = 233,["275"] = 234,["276"] = 235,["277"] = 236,["280"] = 240,["281"] = 242,["282"] = 243,["283"] = 244,["284"] = 245,["285"] = 246,["288"] = 250,["289"] = 251,["290"] = 252,["291"] = 253,["292"] = 254,["293"] = 255,["296"] = 259,["297"] = 260,["300"] = 263,["301"] = 264,["302"] = 265,["304"] = 268,["305"] = 126});
local ____exports = {}
local ____game_constants = require("data.game_constants")
local getTierConfig = ____game_constants.getTierConfig
function ____exports.stripDefaultHeroAbilities(self, hero)
    local keep = __TS__New(Set, {
        "abyssal_underlord_portal_warp",
        "twin_gate_portal_warp",
        "ability_pluck_famango",
        "ability_capture",
        "ability_lamp_use"
    })
    do
        local i = 0
        while i < hero:GetAbilityCount() do
            do
                local ability = hero:GetAbilityByIndex(i)
                if not ability or ability:IsNull() then
                    goto __continue3
                end
                local name = ability:GetAbilityName()
                if __TS__StringStartsWith(name, "special_bonus_") or __TS__StringStartsWith(name, "evo_empty_slot_") or keep:has(name) then
                    goto __continue3
                end
                if ability:IsHidden() then
                    goto __continue3
                end
                hero:RemoveAbilityByHandle(ability)
            end
            ::__continue3::
            i = i + 1
        end
    end
end
function ____exports.normalizeTieredAbilityKey(self, name)
    if __TS__StringEndsWith(name, "_t3") or __TS__StringEndsWith(name, "_t4") then
        return string.sub(name, 1, -4)
    end
    return name
end
function ____exports.isLearnableAbility(self, ability)
    return bit.band(
        ability:GetBehaviorInt(),
        64
    ) == 0
end
function ____exports.captureKitAbilityLevels(self, hero, state)
    local result = __TS__New(Map)
    local names = __TS__New(Set, state.kitAbilityNames)
    if state.signatureAbilityName then
        names:add(state.signatureAbilityName)
    end
    for ____, abName in __TS__Iterator(names) do
        do
            if abName == state.innateAbilityName then
                goto __continue12
            end
            local ab = hero:FindAbilityByName(abName)
            if not ab or ab:IsNull() then
                goto __continue12
            end
            local level = ab:GetLevel()
            if level > 0 then
                result:set(
                    ____exports.normalizeTieredAbilityKey(nil, abName),
                    level
                )
            end
        end
        ::__continue12::
    end
    return result
end
function ____exports.countSpentAbilityLevels(self, hero, innateAbilityName)
    local spent = 0
    do
        local i = 0
        while i < hero:GetAbilityCount() do
            do
                local ab = hero:GetAbilityByIndex(i)
                if not ab or ab:IsNull() or ab:IsHidden() then
                    goto __continue18
                end
                local name = ab:GetAbilityName()
                if __TS__StringStartsWith(name, "special_bonus_") or __TS__StringStartsWith(name, "evo_empty_slot_") or name == "generic_hidden" or name == innateAbilityName then
                    goto __continue18
                end
                if not ____exports.isLearnableAbility(nil, ab) then
                    goto __continue18
                end
                spent = spent + ab:GetLevel()
            end
            ::__continue18::
            i = i + 1
        end
    end
    return spent
end
function ____exports.collectPurchasedAbilities(self, hero, state)
    local result = {}
    do
        local i = 0
        while i < hero:GetAbilityCount() do
            do
                local ability = hero:GetAbilityByIndex(i)
                if not ability or ability:IsNull() or ability:IsHidden() then
                    goto __continue23
                end
                local name = ability:GetAbilityName()
                if __TS__StringStartsWith(name, "special_bonus_") then
                    goto __continue23
                end
                if name == state.innateAbilityName or name == state.signatureAbilityName then
                    goto __continue23
                end
                if __TS__ArrayIncludes(state.kitAbilityNames, name) then
                    goto __continue23
                end
                result[#result + 1] = name
            end
            ::__continue23::
            i = i + 1
        end
    end
    return result
end
local function removeAbilityPreservingSlot(self, hero, ability)
    local idx = ability:GetAbilityIndex()
    if idx >= 0 and idx < 6 then
        do
            local s = 1
            while s <= 6 do
                local placeholder = hero:FindAbilityByName("evo_empty_slot_" .. tostring(s))
                if placeholder and not placeholder:IsNull() and placeholder:GetAbilityIndex() >= 6 then
                    hero:SwapAbilities(
                        ability:GetAbilityName(),
                        placeholder:GetAbilityName(),
                        false,
                        false
                    )
                    break
                end
                s = s + 1
            end
        end
    end
    hero:RemoveAbilityByHandle(ability)
end
local function placeAbilityInSlot(self, hero, ability, targetSlot)
    if ability:GetAbilityIndex() == targetSlot then
        return
    end
    local occupant = hero:GetAbilityByIndex(targetSlot)
    if occupant and not occupant:IsNull() then
        local occupantName = occupant:GetAbilityName()
        local abilityName = ability:GetAbilityName()
        if occupantName ~= abilityName then
            hero:SwapAbilities(occupantName, abilityName, false, true)
        end
    end
end
function ____exports.applyBodyToHero(self, hero, state, body, preservedKitLevels)
    local tierConfig = getTierConfig(nil, body.tierIndex)
    local mult = tierConfig.statMultiplier
    if not body.heroClass or #body.heroClass == 0 then
        hero:SetOriginalModel(body.model)
        hero:SetModel(body.model)
    end
    hero:SetModelScale(body.modelScale)
    local attrMap = {STR = 0, AGI = 1, INT = 2, ALL = 3}
    hero:SetPrimaryAttribute(attrMap[body.primaryAttribute])
    local levelOffset = math.max(
        0,
        hero:GetLevel() - 1
    )
    hero:SetBaseStrength(math.floor((body.baseStr + body.strGain * levelOffset) * mult))
    hero:SetBaseAgility(math.floor((body.baseAgi + body.agiGain * levelOffset) * mult))
    hero:SetBaseIntellect(math.floor((body.baseInt + body.intGain * levelOffset) * mult))
    hero:SetBaseMoveSpeed(body.baseMoveSpeed)
    hero:SetBaseDamageMin(math.floor(body.baseAttackDamageMin * mult))
    hero:SetBaseDamageMax(math.floor(body.baseAttackDamageMax * mult))
    hero:SetPhysicalArmorBaseValue(body.baseArmor)
    local tierMod = hero:AddNewModifier(hero, nil, "modifier_evo_hero_tier", {})
    if tierMod ~= nil then
        tierMod:SetStackCount(body.tierIndex)
    end
    if body.keepDefaultHeroAbilities ~= true then
        if body.kitAbilities and #body.kitAbilities > 0 then
            for ____, oldName in ipairs(state.kitAbilityNames) do
                if not __TS__ArrayIncludes(body.kitAbilities, oldName) then
                    local oldAb = hero:FindAbilityByName(oldName)
                    if oldAb then
                        removeAbilityPreservingSlot(nil, hero, oldAb)
                    end
                end
            end
            if state.innateAbilityName and not __TS__ArrayIncludes(body.kitAbilities, state.innateAbilityName) then
                local oldInnate = hero:FindAbilityByName(state.innateAbilityName)
                if oldInnate then
                    removeAbilityPreservingSlot(nil, hero, oldInnate)
                end
            end
            if state.signatureAbilityName and not __TS__ArrayIncludes(body.kitAbilities, state.signatureAbilityName) then
                local oldSig = hero:FindAbilityByName(state.signatureAbilityName)
                if oldSig then
                    removeAbilityPreservingSlot(nil, hero, oldSig)
                end
            end
            local granted = {}
            local activeSlot = 0
            for ____, abName in ipairs(body.kitAbilities) do
                local ab = hero:FindAbilityByName(abName) or hero:AddAbility(abName)
                if ab and not ab:IsNull() then
                    local isInnate = abName == body.innateAbility
                    if not isInnate then
                        local isUltimate = ab:GetAbilityType() == 1
                        local targetSlot = isUltimate and 5 or activeSlot
                        placeAbilityInSlot(nil, hero, ab, targetSlot)
                        if not isUltimate then
                            activeSlot = activeSlot + 1
                        end
                    end
                    ab:SetHidden(false)
                    local isNotLearnable = bit.band(
                        ab:GetBehaviorInt(),
                        64
                    ) ~= 0
                    local desiredLevel = 0
                    if isInnate or isNotLearnable then
                        desiredLevel = 1
                    elseif preservedKitLevels then
                        local saved = preservedKitLevels:get(____exports.normalizeTieredAbilityKey(nil, abName)) or 0
                        if saved > 0 then
                            desiredLevel = math.min(
                                ab:GetMaxLevel(),
                                saved
                            )
                        end
                    end
                    if ab:GetLevel() ~= desiredLevel then
                        ab:SetLevel(desiredLevel)
                    end
                end
                granted[#granted + 1] = abName
            end
            state.kitAbilityNames = granted
            state.innateAbilityName = nil
            state.signatureAbilityName = nil
        else
            for ____, oldName in ipairs(state.kitAbilityNames) do
                if oldName ~= body.innateAbility and oldName ~= body.signatureAbility then
                    local oldAb = hero:FindAbilityByName(oldName)
                    if oldAb then
                        removeAbilityPreservingSlot(nil, hero, oldAb)
                    end
                end
            end
            state.kitAbilityNames = {}
            if state.innateAbilityName and state.innateAbilityName ~= body.innateAbility then
                local oldInnate = hero:FindAbilityByName(state.innateAbilityName)
                if oldInnate then
                    removeAbilityPreservingSlot(nil, hero, oldInnate)
                end
            end
            if state.signatureAbilityName and state.signatureAbilityName ~= body.signatureAbility then
                local oldSig = hero:FindAbilityByName(state.signatureAbilityName)
                if oldSig then
                    removeAbilityPreservingSlot(nil, hero, oldSig)
                end
            end
            local signature = hero:FindAbilityByName(body.signatureAbility) or hero:AddAbility(body.signatureAbility)
            if signature and not signature:IsNull() then
                placeAbilityInSlot(nil, hero, signature, 0)
                signature:SetHidden(false)
                if signature:GetLevel() == 0 then
                    signature:SetLevel(1)
                end
            end
            local innate = hero:FindAbilityByName(body.innateAbility) or hero:AddAbility(body.innateAbility)
            if innate and not innate:IsNull() then
                placeAbilityInSlot(nil, hero, innate, 1)
                innate:SetHidden(false)
                if innate:GetLevel() == 0 then
                    innate:SetLevel(1)
                end
            end
            state.innateAbilityName = body.innateAbility
            state.signatureAbilityName = body.signatureAbility
        end
    else
        state.innateAbilityName = nil
        state.signatureAbilityName = nil
        state.kitAbilityNames = {}
    end
    hero:CalculateStatBonus(true)
end
return ____exports
