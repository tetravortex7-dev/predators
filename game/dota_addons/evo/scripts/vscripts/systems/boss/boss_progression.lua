local ____lualib = require("lualib_bundle")
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local __TS__ArrayIncludes = ____lualib.__TS__ArrayIncludes
local __TS__ArraySort = ____lualib.__TS__ArraySort
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter
local __TS__StringStartsWith = ____lualib.__TS__StringStartsWith
local Set = ____lualib.Set
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["12"] = 136,["13"] = 2,["14"] = 2,["15"] = 2,["16"] = 3,["17"] = 3,["18"] = 4,["19"] = 6,["20"] = 7,["21"] = 8,["22"] = 9,["23"] = 10,["24"] = 11,["25"] = 12,["26"] = 136,["27"] = 141,["28"] = 141,["30"] = 142,["31"] = 143,["32"] = 143,["34"] = 144,["35"] = 144,["37"] = 145,["38"] = 145,["40"] = 146,["41"] = 146,["43"] = 147,["44"] = 148,["45"] = 149,["47"] = 151,["49"] = 154,["50"] = 159,["52"] = 161,["53"] = 161,["55"] = 162,["56"] = 163,["57"] = 163,["59"] = 164,["60"] = 165,["64"] = 161,["67"] = 169,["68"] = 170,["69"] = 171,["70"] = 172,["73"] = 176,["74"] = 177,["75"] = 178,["76"] = 179,["80"] = 183,["81"] = 183,["83"] = 184,["84"] = 185,["85"] = 185,["87"] = 186,["88"] = 187,["89"] = 187,["91"] = 188,["94"] = 183,["98"] = 191,["99"] = 191,["101"] = 192,["102"] = 193,["103"] = 193,["105"] = 194,["106"] = 194,["107"] = 194,["108"] = 194,["109"] = 195,["113"] = 191,["116"] = 199,["118"] = 202,["119"] = 203,["120"] = 204,["121"] = 205,["122"] = 206,["123"] = 207,["124"] = 208,["125"] = 209,["128"] = 211,["129"] = 212,["130"] = 213,["133"] = 202,["134"] = 218,["135"] = 219,["136"] = 219,["137"] = 219,["138"] = 219,["139"] = 219,["140"] = 219,["141"] = 219,["143"] = 220,["144"] = 220,["146"] = 221,["147"] = 222,["148"] = 222,["150"] = 223,["151"] = 223,["152"] = 223,["153"] = 223,["154"] = 224,["155"] = 225,["159"] = 220,["162"] = 218,["163"] = 256,["164"] = 260,["165"] = 260,["167"] = 262,["168"] = 263,["169"] = 264,["172"] = 266,["173"] = 267,["174"] = 269,["175"] = 270,["176"] = 271,["177"] = 272,["180"] = 276,["181"] = 277,["182"] = 278,["183"] = 279,["184"] = 280,["187"] = 282,["188"] = 283,["189"] = 284,["190"] = 285,["191"] = 286,["192"] = 287,["194"] = 289,["195"] = 290,["199"] = 295,["202"] = 297,["203"] = 298,["205"] = 301,["206"] = 302,["207"] = 303,["210"] = 306,["212"] = 309,["213"] = 309,["214"] = 309,["215"] = 309,["216"] = 309,["217"] = 309,["218"] = 256,["219"] = 15,["220"] = 17,["221"] = 17,["222"] = 17,["223"] = 17,["224"] = 17,["225"] = 17,["226"] = 17,["227"] = 17,["228"] = 32,["229"] = 33,["231"] = 35,["232"] = 35,["234"] = 36,["235"] = 37,["236"] = 37,["238"] = 38,["239"] = 38,["240"] = 38,["241"] = 38,["242"] = 38,["244"] = 39,["245"] = 40,["246"] = 40,["248"] = 42,["249"] = 43,["250"] = 43,["251"] = 43,["252"] = 43,["253"] = 44,["254"] = 44,["255"] = 44,["256"] = 44,["257"] = 46,["259"] = 47,["260"] = 47,["261"] = 48,["262"] = 49,["263"] = 50,["265"] = 47,["268"] = 53,["269"] = 54,["272"] = 35,["275"] = 57,["276"] = 58,["278"] = 61,["279"] = 61,["280"] = 61,["281"] = 61,["282"] = 62,["283"] = 62,["284"] = 62,["285"] = 62,["286"] = 64,["287"] = 65,["288"] = 66,["290"] = 67,["291"] = 67,["292"] = 68,["293"] = 69,["294"] = 70,["295"] = 67,["298"] = 73,["299"] = 74,["300"] = 75,["301"] = 76,["302"] = 78,["303"] = 79,["304"] = 79,["305"] = 79,["306"] = 78,["307"] = 80,["308"] = 80,["309"] = 82,["310"] = 82,["311"] = 82,["312"] = 80,["313"] = 78,["314"] = 78,["315"] = 78,["316"] = 32,["317"] = 88,["318"] = 89,["319"] = 91,["320"] = 92,["321"] = 92,["322"] = 92,["323"] = 92,["324"] = 93,["327"] = 94,["328"] = 95,["329"] = 95,["330"] = 96,["331"] = 97,["334"] = 101,["335"] = 102,["336"] = 103,["339"] = 88,["340"] = 108,["341"] = 109,["344"] = 110,["347"] = 111,["348"] = 113,["349"] = 114,["350"] = 115,["351"] = 117,["352"] = 118,["353"] = 119,["354"] = 120,["355"] = 120,["356"] = 120,["357"] = 120,["359"] = 123,["360"] = 124,["361"] = 125,["362"] = 126,["363"] = 127,["365"] = 130,["366"] = 131,["367"] = 132,["369"] = 108,["370"] = 230,["371"] = 231,["372"] = 232,["374"] = 230,["375"] = 236,["376"] = 237,["377"] = 238,["378"] = 238,["379"] = 238,["380"] = 238,["381"] = 239,["382"] = 239,["383"] = 239,["384"] = 239,["385"] = 241,["386"] = 242,["387"] = 243,["388"] = 244,["390"] = 246,["392"] = 249,["393"] = 250,["394"] = 251,["395"] = 252,["397"] = 236,["398"] = 312,["399"] = 313,["400"] = 314,["401"] = 315,["402"] = 316,["403"] = 317,["404"] = 317,["405"] = 317,["406"] = 317,["407"] = 317,["408"] = 322,["409"] = 322,["410"] = 322,["411"] = 322,["412"] = 322,["413"] = 322,["414"] = 322,["415"] = 323,["416"] = 324,["417"] = 324,["418"] = 324,["419"] = 324,["422"] = 328,["423"] = 329,["424"] = 330,["425"] = 331,["426"] = 332,["427"] = 332,["428"] = 332,["429"] = 332,["430"] = 332,["431"] = 337,["432"] = 337,["433"] = 337,["434"] = 337,["435"] = 337,["436"] = 337,["437"] = 337,["439"] = 312,["440"] = 341,["441"] = 342,["442"] = 342,["444"] = 344,["445"] = 345,["446"] = 346,["447"] = 348,["448"] = 353,["449"] = 354,["450"] = 355,["451"] = 356,["452"] = 357,["453"] = 358,["456"] = 361,["460"] = 366,["461"] = 341,["462"] = 369,["464"] = 370,["465"] = 370,["466"] = 371,["467"] = 372,["468"] = 372,["470"] = 370,["473"] = 374,["474"] = 369,["475"] = 377,["476"] = 383,["479"] = 384,["482"] = 386,["485"] = 393,["486"] = 398,["487"] = 399,["488"] = 399,["489"] = 399,["490"] = 399,["491"] = 399,["492"] = 399,["493"] = 399,["496"] = 409,["499"] = 410,["502"] = 412,["503"] = 413,["504"] = 414,["505"] = 415,["506"] = 417,["507"] = 418,["508"] = 419,["509"] = 420,["510"] = 421,["511"] = 422,["513"] = 425,["516"] = 427,["517"] = 428,["518"] = 429,["519"] = 430,["520"] = 431,["521"] = 431,["522"] = 431,["523"] = 431,["524"] = 431,["525"] = 431,["526"] = 431,["528"] = 377,["529"] = 441,["530"] = 446,["533"] = 447,["534"] = 448,["535"] = 450,["536"] = 451,["537"] = 452,["538"] = 453,["539"] = 454,["540"] = 455,["541"] = 456,["542"] = 457,["543"] = 458,["544"] = 459,["545"] = 460,["546"] = 461,["548"] = 463,["549"] = 464,["551"] = 467,["552"] = 468,["553"] = 441});
local ____exports = {}
local canUpgradeBossAbility, pickNextAbilityToUpgrade
local ____game_constants = require("data.game_constants")
local EVO_CONSTANTS = ____game_constants.EVO_CONSTANTS
local EVO_PLAYABLE_TEAMS = ____game_constants.EVO_PLAYABLE_TEAMS
local ____boss_itemizer = require("systems.boss.boss_itemizer")
local tickBossAdaptiveItemizer = ____boss_itemizer.tickBossAdaptiveItemizer
local ____boss_types = require("systems.boss.boss_types")
local COMBINED_POTION_COST = ____boss_types.COMBINED_POTION_COST
local HEAL_POTION_BUY_COOLDOWN = ____boss_types.HEAL_POTION_BUY_COOLDOWN
local HEAL_POTION_COST = ____boss_types.HEAL_POTION_COST
local HEAL_POTION_HP_THRESHOLD = ____boss_types.HEAL_POTION_HP_THRESHOLD
local IGNORED_BOSS_ABILITIES = ____boss_types.IGNORED_BOSS_ABILITIES
local computeBossScale = ____boss_types.computeBossScale
local getBossRequiredXp = ____boss_types.getBossRequiredXp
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
function pickNextAbilityToUpgrade(self, hero, definition, skipped)
    local abilityCount = hero:GetAbilityCount()
    do
        local i = 0
        while i < abilityCount do
            do
                local ability = hero:GetAbilityByIndex(i)
                if not canUpgradeBossAbility(nil, hero, ability, skipped) then
                    goto __continue34
                end
                if ability:GetAbilityType() == 1 then
                    return ability
                end
            end
            ::__continue34::
            i = i + 1
        end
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
                    goto __continue43
                end
                local name = ability:GetAbilityName()
                if __TS__StringStartsWith(name, "special_bonus_") or ability:IsAttributeBonus() then
                    goto __continue43
                end
                return ability
            end
            ::__continue43::
            i = i + 1
        end
    end
    do
        local i = 0
        while i < abilityCount do
            do
                local ability = hero:GetAbilityByIndex(i)
                if not canUpgradeBossAbility(nil, hero, ability, skipped) then
                    goto __continue46
                end
                if __TS__StringStartsWith(
                    ability:GetAbilityName(),
                    "special_bonus_"
                ) then
                    return ability
                end
            end
            ::__continue46::
            i = i + 1
        end
    end
    return nil
end
function ____exports.upgradeBossHeroAbilities(self, hero, definition)
    local skipped = __TS__New(Set)
    local safety = 40
    while hero:GetAbilityPoints() > 0 and safety > 0 do
        safety = safety - 1
        local pointsBefore = hero:GetAbilityPoints()
        local chosen = pickNextAbilityToUpgrade(nil, hero, definition, skipped)
        if not chosen then
            break
        end
        hero:UpgradeAbility(chosen)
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
                    goto __continue54
                end
                local capped = math.min(
                    ability:GetMaxLevel(),
                    targetAbilityLevel
                )
                if ability:GetLevel() < capped then
                    ability:SetLevel(capped)
                end
            end
            ::__continue54::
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
            ____exports.upgradeBossHeroAbilities(nil, unit, runtime.definition)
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
                    tier * 7 + hero:GetLevel()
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
    local xpDelta = 0
    if index.targetLevel > runtime.level then
        local stepLevel = math.min(index.targetLevel, runtime.level + 5)
        xpDelta = math.max(
            0,
            getBossRequiredXp(nil, stepLevel) - runtime.xp
        )
    end
    local goldDelta = 0
    local desiredNetworth = math.floor(index.targetNetworth * 1.15)
    local currentNetworth = runtime.spentGold + runtime.gold
    if desiredNetworth > currentNetworth then
        goldDelta = math.min(3500, desiredNetworth - currentNetworth)
    end
    if xpDelta > 0 or goldDelta > 0 then
        ____exports.grantBossProgress(nil, runtime, xpDelta, goldDelta)
        tickBossAdaptiveItemizer(nil, runtime, unit, now)
    end
end
function ____exports.equipPurchasedItems(self, unit, runtime)
    for ____, itemName in ipairs(runtime.purchasedItems) do
        unit:AddItemByName(itemName)
    end
end
function ____exports.syncBossCatchupOnSpawn(self, runtime, matchTime)
    local index = ____exports.computeLobbyPowerIndex(nil)
    local timeBaselineLevel = math.max(
        1,
        math.floor(math.max(0, matchTime - EVO_CONSTANTS.PHASE1_END_TIME) / 28) + 1
    )
    local targetLevel = math.min(
        EVO_CONSTANTS.BOSS_MAX_LEVEL,
        math.max(timeBaselineLevel, index.targetLevel)
    )
    if targetLevel > runtime.level then
        local reqXp = getBossRequiredXp(nil, targetLevel)
        if reqXp > runtime.xp then
            runtime.xp = reqXp
        end
        runtime.level = targetLevel
    end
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
