local ____lualib = require("lualib_bundle")
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local __TS__ArrayIncludes = ____lualib.__TS__ArrayIncludes
local __TS__ArraySort = ____lualib.__TS__ArraySort
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter
local __TS__StringStartsWith = ____lualib.__TS__StringStartsWith
local Set = ____lualib.Set
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["12"] = 126,["13"] = 2,["14"] = 2,["15"] = 2,["16"] = 3,["17"] = 3,["18"] = 4,["19"] = 4,["20"] = 5,["21"] = 6,["22"] = 6,["23"] = 7,["24"] = 7,["25"] = 7,["26"] = 8,["27"] = 8,["28"] = 129,["29"] = 132,["31"] = 133,["32"] = 133,["34"] = 134,["35"] = 135,["36"] = 135,["38"] = 136,["39"] = 137,["40"] = 137,["44"] = 133,["47"] = 139,["48"] = 140,["49"] = 140,["50"] = 140,["51"] = 140,["52"] = 141,["54"] = 143,["55"] = 143,["57"] = 144,["58"] = 144,["60"] = 145,["61"] = 146,["62"] = 147,["63"] = 147,["65"] = 148,["66"] = 148,["67"] = 148,["68"] = 148,["69"] = 148,["70"] = 148,["71"] = 148,["72"] = 148,["73"] = 148,["74"] = 149,["75"] = 149,["77"] = 150,["78"] = 150,["79"] = 150,["80"] = 150,["81"] = 151,["82"] = 151,["86"] = 143,["90"] = 154,["91"] = 154,["93"] = 155,["94"] = 155,["96"] = 156,["97"] = 157,["98"] = 158,["99"] = 158,["101"] = 159,["102"] = 159,["106"] = 154,["109"] = 162,["111"] = 165,["112"] = 170,["113"] = 170,["115"] = 171,["116"] = 172,["117"] = 172,["119"] = 173,["120"] = 173,["122"] = 174,["123"] = 174,["125"] = 175,["126"] = 175,["128"] = 176,["129"] = 177,["130"] = 178,["132"] = 180,["134"] = 183,["135"] = 186,["137"] = 188,["138"] = 188,["140"] = 189,["141"] = 190,["142"] = 190,["144"] = 191,["145"] = 192,["149"] = 188,["152"] = 196,["153"] = 196,["154"] = 196,["155"] = 196,["156"] = 196,["157"] = 196,["158"] = 196,["159"] = 197,["160"] = 197,["162"] = 199,["163"] = 200,["164"] = 201,["165"] = 201,["168"] = 204,["169"] = 205,["170"] = 206,["171"] = 206,["175"] = 209,["176"] = 209,["178"] = 210,["179"] = 211,["180"] = 211,["182"] = 212,["183"] = 213,["184"] = 213,["186"] = 214,["189"] = 209,["192"] = 217,["194"] = 220,["195"] = 223,["196"] = 224,["197"] = 225,["198"] = 226,["199"] = 227,["200"] = 228,["201"] = 228,["202"] = 228,["203"] = 228,["204"] = 228,["205"] = 228,["206"] = 228,["207"] = 229,["210"] = 231,["211"] = 232,["212"] = 232,["213"] = 232,["214"] = 232,["215"] = 233,["216"] = 234,["218"] = 236,["219"] = 237,["222"] = 220,["223"] = 242,["224"] = 243,["225"] = 243,["226"] = 243,["227"] = 243,["228"] = 243,["229"] = 243,["230"] = 243,["232"] = 244,["233"] = 244,["235"] = 245,["236"] = 246,["237"] = 246,["239"] = 247,["240"] = 247,["241"] = 247,["242"] = 247,["243"] = 248,["244"] = 249,["248"] = 244,["251"] = 242,["252"] = 269,["253"] = 273,["254"] = 273,["256"] = 275,["257"] = 276,["258"] = 277,["261"] = 279,["262"] = 280,["263"] = 282,["264"] = 283,["265"] = 284,["266"] = 285,["269"] = 289,["270"] = 290,["271"] = 291,["272"] = 292,["273"] = 293,["276"] = 295,["277"] = 296,["278"] = 297,["279"] = 298,["280"] = 299,["281"] = 300,["283"] = 302,["284"] = 303,["288"] = 308,["291"] = 310,["292"] = 311,["294"] = 314,["295"] = 315,["296"] = 316,["299"] = 319,["301"] = 322,["302"] = 322,["303"] = 322,["304"] = 322,["305"] = 322,["306"] = 322,["307"] = 269,["308"] = 11,["309"] = 13,["310"] = 13,["311"] = 13,["312"] = 13,["313"] = 13,["314"] = 13,["315"] = 13,["316"] = 13,["317"] = 28,["318"] = 29,["320"] = 31,["321"] = 31,["323"] = 32,["324"] = 33,["325"] = 33,["327"] = 34,["328"] = 34,["329"] = 34,["330"] = 34,["331"] = 34,["333"] = 35,["334"] = 36,["335"] = 36,["337"] = 38,["338"] = 39,["339"] = 39,["340"] = 39,["341"] = 39,["342"] = 40,["343"] = 40,["344"] = 40,["345"] = 40,["346"] = 42,["348"] = 43,["349"] = 43,["350"] = 44,["351"] = 45,["352"] = 46,["354"] = 43,["357"] = 49,["358"] = 50,["361"] = 31,["364"] = 53,["365"] = 54,["367"] = 57,["368"] = 57,["369"] = 57,["370"] = 57,["371"] = 58,["372"] = 58,["373"] = 58,["374"] = 58,["375"] = 60,["376"] = 61,["377"] = 62,["379"] = 63,["380"] = 63,["381"] = 64,["382"] = 65,["383"] = 66,["384"] = 63,["387"] = 69,["388"] = 70,["389"] = 71,["390"] = 72,["391"] = 74,["392"] = 75,["393"] = 75,["394"] = 75,["395"] = 74,["396"] = 76,["397"] = 76,["398"] = 78,["399"] = 78,["400"] = 78,["401"] = 76,["402"] = 74,["403"] = 74,["404"] = 74,["405"] = 28,["406"] = 84,["407"] = 85,["408"] = 87,["409"] = 88,["410"] = 88,["411"] = 88,["412"] = 88,["413"] = 89,["416"] = 90,["417"] = 91,["418"] = 91,["419"] = 92,["420"] = 93,["423"] = 97,["424"] = 98,["425"] = 99,["428"] = 84,["429"] = 104,["430"] = 105,["433"] = 106,["436"] = 107,["437"] = 109,["438"] = 110,["439"] = 111,["440"] = 113,["441"] = 114,["442"] = 115,["443"] = 116,["444"] = 117,["446"] = 120,["447"] = 121,["448"] = 122,["450"] = 104,["451"] = 126,["452"] = 127,["453"] = 254,["454"] = 255,["455"] = 256,["457"] = 254,["458"] = 260,["459"] = 261,["460"] = 262,["461"] = 263,["462"] = 264,["463"] = 265,["465"] = 260,["466"] = 325,["467"] = 326,["468"] = 327,["469"] = 328,["470"] = 329,["471"] = 330,["472"] = 330,["473"] = 330,["474"] = 330,["475"] = 330,["476"] = 335,["477"] = 335,["478"] = 335,["479"] = 335,["480"] = 335,["481"] = 335,["482"] = 335,["483"] = 336,["484"] = 337,["485"] = 337,["486"] = 337,["487"] = 337,["490"] = 341,["491"] = 342,["492"] = 343,["493"] = 344,["494"] = 345,["495"] = 345,["496"] = 345,["497"] = 345,["498"] = 345,["499"] = 350,["500"] = 350,["501"] = 350,["502"] = 350,["503"] = 350,["504"] = 350,["505"] = 350,["507"] = 325,["508"] = 354,["509"] = 355,["510"] = 355,["512"] = 357,["513"] = 358,["514"] = 359,["515"] = 361,["516"] = 366,["517"] = 367,["518"] = 368,["519"] = 369,["520"] = 370,["521"] = 371,["524"] = 374,["528"] = 379,["529"] = 354,["530"] = 382,["532"] = 383,["533"] = 383,["534"] = 384,["535"] = 385,["536"] = 385,["538"] = 383,["541"] = 387,["542"] = 382,["543"] = 390,["544"] = 396,["547"] = 397,["550"] = 399,["553"] = 406,["554"] = 411,["555"] = 412,["556"] = 412,["557"] = 412,["558"] = 412,["559"] = 412,["560"] = 412,["561"] = 412,["564"] = 422,["567"] = 423,["570"] = 425,["571"] = 426,["572"] = 427,["573"] = 428,["574"] = 430,["575"] = 431,["576"] = 432,["577"] = 433,["578"] = 434,["579"] = 435,["581"] = 438,["584"] = 440,["585"] = 441,["586"] = 442,["587"] = 443,["588"] = 444,["589"] = 444,["590"] = 444,["591"] = 444,["592"] = 444,["593"] = 444,["594"] = 444,["596"] = 390,["597"] = 454,["598"] = 459,["601"] = 460,["602"] = 461,["603"] = 463,["604"] = 464,["605"] = 465,["606"] = 466,["607"] = 467,["608"] = 468,["609"] = 469,["610"] = 470,["611"] = 471,["612"] = 472,["613"] = 473,["614"] = 474,["616"] = 476,["617"] = 477,["619"] = 480,["620"] = 481,["621"] = 454});
local ____exports = {}
local pickNextBossTalent, canUpgradeBossAbility, pickNextAbilityToUpgrade, TALENT_FIRST_UNLOCK_LEVELS, TALENT_SECOND_UNLOCK_LEVELS
local ____game_constants = require("data.game_constants")
local EVO_CONSTANTS = ____game_constants.EVO_CONSTANTS
local EVO_PLAYABLE_TEAMS = ____game_constants.EVO_PLAYABLE_TEAMS
local ____boss_itemizer = require("systems.boss.boss_itemizer")
local tickBossAdaptiveItemizer = ____boss_itemizer.tickBossAdaptiveItemizer
local ____boss_brain_registry = require("systems.boss.brains.boss_brain_registry")
local getBossBrain = ____boss_brain_registry.getBossBrain
local ____boss_types = require("systems.boss.boss_types")
local COMBINED_POTION_COST = ____boss_types.COMBINED_POTION_COST
local HEAL_POTION_BUY_COOLDOWN = ____boss_types.HEAL_POTION_BUY_COOLDOWN
local HEAL_POTION_COST = ____boss_types.HEAL_POTION_COST
local HEAL_POTION_HP_THRESHOLD = ____boss_types.HEAL_POTION_HP_THRESHOLD
local IGNORED_BOSS_ABILITIES = ____boss_types.IGNORED_BOSS_ABILITIES
local computeBossScale = ____boss_types.computeBossScale
local getBossRequiredXp = ____boss_types.getBossRequiredXp
function pickNextBossTalent(self, hero, definition, skipped, runtime)
    local talents = {}
    do
        local i = 0
        while i < hero:GetAbilityCount() do
            do
                local ab = hero:GetAbilityByIndex(i)
                if not ab or ab:IsNull() then
                    goto __continue26
                end
                local name = ab:GetAbilityName()
                if __TS__StringStartsWith(name, "special_bonus_") and not __TS__StringStartsWith(name, "special_bonus_evo_") then
                    talents[#talents + 1] = ab
                end
            end
            ::__continue26::
            i = i + 1
        end
    end
    local heroLevel = hero:GetLevel()
    local ____pairs = math.min(
        4,
        math.floor(#talents / 2)
    )
    local brain = getBossBrain(nil, definition.id)
    do
        local tier = 0
        while tier < ____pairs do
            do
                if heroLevel < TALENT_FIRST_UNLOCK_LEVELS[tier + 1] then
                    goto __continue29
                end
                local left = talents[tier * 2 + 1]
                local right = talents[tier * 2 + 1 + 1]
                if left:GetLevel() > 0 or right:GetLevel() > 0 then
                    goto __continue29
                end
                local ____opt_1 = brain and brain.chooseTalent
                local preferred = ____opt_1 and ____opt_1(
                    brain,
                    runtime,
                    hero,
                    tier,
                    left,
                    right
                )
                if preferred and not skipped:has(preferred:GetAbilityName()) then
                    return preferred
                end
                local opts = __TS__ArrayFilter(
                    {left, right},
                    function(____, t) return not skipped:has(t:GetAbilityName()) end
                )
                if #opts > 0 then
                    return opts[RandomInt(0, #opts - 1) + 1]
                end
            end
            ::__continue29::
            tier = tier + 1
        end
    end
    do
        local tier = 0
        while tier < ____pairs do
            do
                if heroLevel < TALENT_SECOND_UNLOCK_LEVELS[tier + 1] then
                    goto __continue35
                end
                local left = talents[tier * 2 + 1]
                local right = talents[tier * 2 + 1 + 1]
                if left:GetLevel() == 0 and not skipped:has(left:GetAbilityName()) then
                    return left
                end
                if right:GetLevel() == 0 and not skipped:has(right:GetAbilityName()) then
                    return right
                end
            end
            ::__continue35::
            tier = tier + 1
        end
    end
    return nil
end
function canUpgradeBossAbility(self, hero, ability, skipped)
    if not ability or ability:IsNull() then
        return false
    end
    local name = ability:GetAbilityName()
    if skipped:has(name) or IGNORED_BOSS_ABILITIES:has(name) then
        return false
    end
    if ability:IsHidden() then
        return false
    end
    if ability:GetLevel() >= ability:GetMaxLevel() then
        return false
    end
    if hero:GetLevel() < ability:GetHeroLevelRequiredToUpgrade() then
        return false
    end
    local learnResult = ability:CanAbilityBeUpgraded()
    if learnResult == false or type(learnResult) == "number" and learnResult ~= 0 then
        return false
    end
    return true
end
function pickNextAbilityToUpgrade(self, hero, definition, skipped, runtime)
    local abilityCount = hero:GetAbilityCount()
    do
        local i = 0
        while i < abilityCount do
            do
                local ability = hero:GetAbilityByIndex(i)
                if not canUpgradeBossAbility(nil, hero, ability, skipped) then
                    goto __continue47
                end
                if ability:GetAbilityType() == 1 then
                    return ability
                end
            end
            ::__continue47::
            i = i + 1
        end
    end
    local talent = pickNextBossTalent(
        nil,
        hero,
        definition,
        skipped,
        runtime
    )
    if talent then
        return talent
    end
    for ____, preferredName in ipairs(definition.abilityUpgradeOrder) do
        local ability = hero:FindAbilityByName(preferredName)
        if canUpgradeBossAbility(nil, hero, ability, skipped) and ability:GetLevel() == 0 then
            return ability
        end
    end
    for ____, preferredName in ipairs(definition.abilityUpgradeOrder) do
        local ability = hero:FindAbilityByName(preferredName)
        if canUpgradeBossAbility(nil, hero, ability, skipped) then
            return ability
        end
    end
    do
        local i = 0
        while i < abilityCount do
            do
                local ability = hero:GetAbilityByIndex(i)
                if not canUpgradeBossAbility(nil, hero, ability, skipped) then
                    goto __continue57
                end
                local name = ability:GetAbilityName()
                if __TS__StringStartsWith(name, "special_bonus_") or ability:IsAttributeBonus() then
                    goto __continue57
                end
                return ability
            end
            ::__continue57::
            i = i + 1
        end
    end
    return nil
end
function ____exports.upgradeBossHeroAbilities(self, hero, definition, runtime)
    local skipped = __TS__New(Set)
    local safety = 40
    while hero:GetAbilityPoints() > 0 and safety > 0 do
        safety = safety - 1
        local pointsBefore = hero:GetAbilityPoints()
        local chosen = pickNextAbilityToUpgrade(
            nil,
            hero,
            definition,
            skipped,
            runtime
        )
        if not chosen then
            break
        end
        hero:UpgradeAbility(chosen)
        if __TS__StringStartsWith(
            chosen:GetAbilityName(),
            "special_bonus_"
        ) and chosen:GetLevel() == 0 then
            chosen:SetLevel(1)
            hero:SetAbilityPoints(math.max(0, pointsBefore - 1))
        end
        if hero:GetAbilityPoints() >= pointsBefore then
            skipped:add(chosen:GetAbilityName())
        end
    end
end
function ____exports.syncBossAbilitiesLevel(self, unit, bossLevel)
    local targetAbilityLevel = math.min(
        15,
        math.max(
            1,
            math.floor((bossLevel - 1) / 8) + 1
        )
    )
    do
        local i = 0
        while i < unit:GetAbilityCount() do
            do
                local ability = unit:GetAbilityByIndex(i)
                if not ability or ability:IsNull() then
                    goto __continue66
                end
                local capped = math.min(
                    ability:GetMaxLevel(),
                    targetAbilityLevel
                )
                if ability:GetLevel() < capped then
                    ability:SetLevel(capped)
                end
            end
            ::__continue66::
            i = i + 1
        end
    end
end
function ____exports.grantBossProgress(self, runtime, xpDelta, goldDelta, allowWhileDead)
    if allowWhileDead == nil then
        allowWhileDead = false
    end
    local unit = runtime.unit
    local isAliveUnit = unit ~= nil and not unit:IsNull() and IsValidEntity(unit) and unit:IsAlive()
    if not isAliveUnit and not allowWhileDead then
        return
    end
    runtime.xp = runtime.xp + xpDelta
    runtime.gold = runtime.gold + goldDelta
    if isAliveUnit and unit:IsHero() then
        local nativeLevel = unit:GetLevel()
        if nativeLevel > runtime.level then
            runtime.level = nativeLevel
        end
    end
    local leveledUp = false
    while runtime.level < EVO_CONSTANTS.BOSS_MAX_LEVEL do
        local nextLevel = runtime.level + 1
        local requiredXp = getBossRequiredXp(nil, nextLevel)
        if runtime.xp < requiredXp then
            break
        end
        runtime.level = nextLevel
        leveledUp = true
        if isAliveUnit then
            if unit:IsHero() then
                while unit:GetLevel() < runtime.level do
                    unit:HeroLevelUp(false)
                end
            elseif unit:IsCreature() then
                unit:CreatureLevelUp(1)
            end
        end
    end
    if not isAliveUnit then
        return
    end
    if leveledUp then
        unit:SetModelScale(computeBossScale(nil, runtime.definition, runtime.level))
    end
    if unit:IsHero() then
        if unit:GetAbilityPoints() > 0 then
            ____exports.upgradeBossHeroAbilities(nil, unit, runtime.definition, runtime)
        end
    else
        ____exports.syncBossAbilitiesLevel(nil, unit, runtime.level)
    end
    tickBossAdaptiveItemizer(
        nil,
        runtime,
        unit,
        GameRules:GetDOTATime(false, false)
    )
end
local bossShardKillers = __TS__New(Map)
local BOSS_MUTATION_POOL = {
    "modifier_evo_mut_colossus",
    "modifier_evo_mut_adaptive_carapace",
    "modifier_evo_mut_colossus_shield",
    "modifier_evo_mut_phase_shift",
    "modifier_evo_mut_mystic_pulse",
    "modifier_evo_mut_blade_resonance"
}
function ____exports.computeLobbyPowerIndex(self)
    local samples = {}
    do
        local i = 0
        while i < DOTA_MAX_TEAM_PLAYERS do
            do
                local pid = i
                if not PlayerResource:IsValidPlayerID(pid) then
                    goto __continue3
                end
                if not __TS__ArrayIncludes(
                    EVO_PLAYABLE_TEAMS,
                    PlayerResource:GetTeam(pid)
                ) then
                    goto __continue3
                end
                local hero = PlayerResource:GetSelectedHeroEntity(pid)
                if not hero or hero:IsNull() or not IsValidEntity(hero) then
                    goto __continue3
                end
                local tierMod = hero:FindModifierByName("modifier_evo_hero_tier")
                local tier = math.max(
                    1,
                    tierMod and tierMod:GetStackCount() or 1
                )
                local effLevel = math.min(
                    EVO_CONSTANTS.BOSS_MAX_LEVEL,
                    (tier - 1) * 4 + hero:GetLevel() + 1
                )
                local itemValue = 0
                do
                    local slot = 0
                    while slot <= 8 do
                        local item = hero:GetItemInSlot(slot)
                        if item and not item:IsNull() then
                            itemValue = itemValue + item:GetCost()
                        end
                        slot = slot + 1
                    end
                end
                local networth = itemValue + PlayerResource:GetGold(pid)
                samples[#samples + 1] = {tier = tier, effLevel = effLevel, networth = networth}
            end
            ::__continue3::
            i = i + 1
        end
    end
    if #samples == 0 then
        return {targetTier = 1, targetLevel = 1, targetNetworth = 0}
    end
    __TS__ArraySort(
        samples,
        function(____, a, b) return b.effLevel * 1000 + b.networth - (a.effLevel * 1000 + a.networth) end
    )
    local topCount = math.max(
        1,
        math.ceil(#samples / 2)
    )
    local sumTier = 0
    local sumLevel = 0
    local sumNetworth = 0
    do
        local i = 0
        while i < topCount do
            sumTier = sumTier + samples[i + 1].tier
            sumLevel = sumLevel + samples[i + 1].effLevel
            sumNetworth = sumNetworth + samples[i + 1].networth
            i = i + 1
        end
    end
    local avgTier = sumTier / topCount
    local avgLevel = sumLevel / topCount
    local avgNetworth = sumNetworth / topCount
    local leader = samples[1]
    return {
        targetTier = math.max(
            1,
            math.floor(avgTier * 0.6 + leader.tier * 0.4 + 0.5)
        ),
        targetLevel = math.min(
            EVO_CONSTANTS.BOSS_MAX_LEVEL,
            math.max(
                1,
                math.floor(avgLevel * 0.6 + leader.effLevel * 0.4 + 0.5)
            )
        ),
        targetNetworth = math.floor(avgNetworth * 0.6 + leader.networth * 0.4)
    }
end
function ____exports.applyBossMutations(self, runtime, unit, targetTier)
    local desiredCount = targetTier >= 4 and 2 or (targetTier >= 3 and 1 or 0)
    while #runtime.grantedMutations < desiredCount do
        local available = __TS__ArrayFilter(
            BOSS_MUTATION_POOL,
            function(____, m) return not __TS__ArrayIncludes(runtime.grantedMutations, m) end
        )
        if #available == 0 then
            break
        end
        local chosen = available[RandomInt(0, #available - 1) + 1]
        local ____runtime_grantedMutations_0 = runtime.grantedMutations
        ____runtime_grantedMutations_0[#____runtime_grantedMutations_0 + 1] = chosen
        if IsInToolsMode() then
            GameRules:SendCustomMessage((("[Evo] " .. runtime.definition.id) .. " mutated: ") .. chosen, 0, 0)
        end
    end
    for ____, modName in ipairs(runtime.grantedMutations) do
        if not unit:HasModifier(modName) then
            unit:AddNewModifier(unit, nil, modName, {})
        end
    end
end
function ____exports.tickBossLiveCatchup(self, runtime, unit, now)
    if now - runtime.lastCatchupTime < 5 then
        return
    end
    if now - runtime.lastHeroDamageTime < 4 then
        return
    end
    runtime.lastCatchupTime = now
    local index = ____exports.computeLobbyPowerIndex(nil)
    unit:AddNewModifier(unit, nil, "modifier_evo_boss_resilience", {lobby_tier = index.targetTier})
    ____exports.applyBossMutations(nil, runtime, unit, index.targetTier)
    local goldDelta = 0
    local desiredNetworth = math.floor(index.targetNetworth * 1.15)
    local currentNetworth = runtime.spentGold + runtime.gold
    if desiredNetworth > currentNetworth then
        goldDelta = math.min(3500, desiredNetworth - currentNetworth)
    end
    if goldDelta > 0 then
        ____exports.grantBossProgress(nil, runtime, 0, goldDelta)
        tickBossAdaptiveItemizer(nil, runtime, unit, now)
    end
end
TALENT_FIRST_UNLOCK_LEVELS = {10, 15, 20, 25}
TALENT_SECOND_UNLOCK_LEVELS = {27, 28, 29, 30}
function ____exports.equipPurchasedItems(self, unit, runtime)
    for ____, itemName in ipairs(runtime.purchasedItems) do
        unit:AddItemByName(itemName)
    end
end
function ____exports.syncBossCatchupOnSpawn(self, runtime, _matchTime)
    local index = ____exports.computeLobbyPowerIndex(nil)
    local desiredNetworth = math.floor(index.targetNetworth * 1.15)
    local currentNetworth = runtime.spentGold + runtime.gold
    if desiredNetworth > currentNetworth then
        runtime.gold = runtime.gold + (desiredNetworth - currentNetworth)
    end
end
function ____exports.dropBossCore(self, _definition, origin, killerPlayerId)
    local shard = CreateItem("item_aghanims_shard_roshan", nil, nil)
    if shard and not shard:IsNull() then
        shard:SetPurchaseTime(0)
        CreateItemOnPositionSync(origin, shard)
        local shardDestination = Vector(
            origin.x + RandomFloat(-140, -40),
            origin.y + RandomFloat(-140, 140),
            origin.z
        )
        shard:LaunchLoot(
            false,
            280,
            0.7,
            shardDestination,
            nil
        )
        if killerPlayerId ~= nil and PlayerResource:IsValidPlayerID(killerPlayerId) then
            bossShardKillers:set(
                shard:entindex(),
                killerPlayerId
            )
        end
    end
    local chest = CreateItem("item_evo_boss_reward_chest", nil, nil)
    if chest and not chest:IsNull() then
        chest:SetPurchaseTime(0)
        CreateItemOnPositionSync(origin, chest)
        local chestDestination = Vector(
            origin.x + RandomFloat(40, 140),
            origin.y + RandomFloat(-140, 140),
            origin.z
        )
        chest:LaunchLoot(
            false,
            280,
            0.7,
            chestDestination,
            nil
        )
    end
end
function ____exports.filterBossShardOrder(self, event)
    if event.order_type ~= 4 then
        return true
    end
    local target = EntIndexToHScript(event.entindex_target)
    if target and not target:IsNull() and IsValidEntity(target) and target:GetClassname() == "dota_item_drop" then
        local contained = target:GetContainedItem()
        if contained and not contained:IsNull() and IsValidEntity(contained) and contained:GetAbilityName() == "item_aghanims_shard_roshan" then
            local killerPid = bossShardKillers:get(contained:entindex())
            if killerPid ~= nil and event.issuer_player_id_const ~= killerPid then
                if PlayerResource:IsValidPlayerID(event.issuer_player_id_const) then
                    local player = PlayerResource:GetPlayer(event.issuer_player_id_const)
                    if player and not player:IsNull() then
                        EmitSoundOnClient("General.CastFail_InvalidTarget_Hero", player)
                    end
                end
                return false
            end
        end
    end
    return true
end
local function hasFreeInventorySlot(self, unit)
    do
        local slot = 0
        while slot < 6 do
            local item = unit:GetItemInSlot(slot)
            if not item or item:IsNull() then
                return true
            end
            slot = slot + 1
        end
    end
    return false
end
function ____exports.tryMaintainBossHealth(self, runtime, unit, hpRatio, now)
    if hpRatio > HEAL_POTION_HP_THRESHOLD then
        return
    end
    if now - runtime.lastHeroDamageTime < 3 then
        return
    end
    if unit:HasModifier("modifier_heal_potion_active") or unit:HasModifier("modifier_combined_potion_active") or unit:HasModifier("modifier_flask_healing") then
        return
    end
    local existing = unit:FindItemInInventory("item_combined_potion") or unit:FindItemInInventory("item_heal_potion") or unit:FindItemInInventory("item_flask")
    if existing and not existing:IsNull() and existing:IsFullyCastable() then
        ExecuteOrderFromTable({
            UnitIndex = unit:entindex(),
            OrderType = 6,
            TargetIndex = unit:entindex(),
            AbilityIndex = existing:entindex(),
            Queue = false
        })
        return
    end
    if now - runtime.lastHealBuyTime < HEAL_POTION_BUY_COOLDOWN then
        return
    end
    if not hasFreeInventorySlot(nil, unit) then
        return
    end
    local maxMana = unit:GetMaxMana()
    local lowMana = maxMana > 0 and unit:GetMana() / maxMana < 0.55
    local potionName
    local potionCost = 0
    if lowMana and runtime.gold >= COMBINED_POTION_COST then
        potionName = "item_combined_potion"
        potionCost = COMBINED_POTION_COST
    elseif runtime.gold >= HEAL_POTION_COST then
        potionName = "item_heal_potion"
        potionCost = HEAL_POTION_COST
    end
    if not potionName then
        return
    end
    runtime.gold = runtime.gold - potionCost
    runtime.lastHealBuyTime = now
    local bought = unit:AddItemByName(potionName)
    if bought and not bought:IsNull() then
        ExecuteOrderFromTable({
            UnitIndex = unit:entindex(),
            OrderType = 6,
            TargetIndex = unit:entindex(),
            AbilityIndex = bought:entindex(),
            Queue = false
        })
    end
end
function ____exports.consumeRuneForBoss(self, runtime, unit, rune)
    if not rune or rune:IsNull() or not IsValidEntity(rune) then
        return
    end
    local runeApi = rune
    local runeType = runeApi.GetRuneType ~= nil and runeApi:GetRuneType() or 5
    if runeType == 5 then
        ____exports.grantBossProgress(nil, runtime, 220, 250)
    elseif runeType == 0 then
        unit:AddNewModifier(unit, nil, "modifier_rune_doubledamage", {duration = 45})
    elseif runeType == 1 then
        unit:AddNewModifier(unit, nil, "modifier_rune_haste", {duration = 22})
    elseif runeType == 4 then
        unit:AddNewModifier(unit, nil, "modifier_rune_regen", {duration = 30})
    elseif runeType == 6 then
        unit:AddNewModifier(unit, nil, "modifier_rune_arcane", {duration = 50})
    elseif runeType == 9 then
        unit:AddNewModifier(unit, nil, "modifier_rune_shield", {duration = 75})
    else
        unit:AddNewModifier(unit, nil, "modifier_rune_haste", {duration = 12})
        ____exports.grantBossProgress(nil, runtime, 180, 180)
    end
    unit:EmitSound("General.RunePickUp")
    UTIL_Remove(rune)
end
return ____exports
