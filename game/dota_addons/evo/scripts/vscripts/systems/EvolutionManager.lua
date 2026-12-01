local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local __TS__ArrayMap = ____lualib.__TS__ArrayMap
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["10"] = 4,["11"] = 5,["12"] = 6,["13"] = 7,["14"] = 9,["15"] = 9,["16"] = 11,["17"] = 12,["18"] = 13,["19"] = 14,["20"] = 15,["21"] = 17,["22"] = 17,["23"] = 18,["24"] = 18,["25"] = 21,["26"] = 22,["27"] = 23,["28"] = 24,["29"] = 25,["30"] = 26,["31"] = 28,["32"] = 29,["33"] = 30,["34"] = 31,["35"] = 33,["36"] = 38,["37"] = 39,["38"] = 40,["39"] = 41,["40"] = 42,["41"] = 45,["42"] = 45,["43"] = 45,["44"] = 49,["45"] = 49,["46"] = 50,["47"] = 51,["48"] = 52,["49"] = 53,["50"] = 46,["51"] = 48,["52"] = 56,["53"] = 57,["54"] = 57,["55"] = 57,["56"] = 57,["57"] = 57,["58"] = 58,["59"] = 58,["60"] = 58,["61"] = 58,["62"] = 58,["63"] = 60,["64"] = 60,["65"] = 60,["66"] = 61,["67"] = 60,["68"] = 60,["69"] = 63,["70"] = 63,["71"] = 63,["72"] = 64,["73"] = 63,["74"] = 63,["75"] = 66,["76"] = 66,["77"] = 66,["78"] = 67,["79"] = 66,["80"] = 66,["81"] = 69,["82"] = 69,["83"] = 69,["84"] = 70,["85"] = 69,["86"] = 69,["87"] = 73,["88"] = 73,["89"] = 73,["90"] = 73,["91"] = 73,["92"] = 73,["93"] = 73,["94"] = 74,["95"] = 73,["96"] = 73,["97"] = 76,["98"] = 76,["99"] = 76,["100"] = 76,["101"] = 76,["102"] = 76,["103"] = 76,["104"] = 77,["105"] = 76,["106"] = 76,["107"] = 79,["108"] = 79,["109"] = 79,["110"] = 79,["111"] = 79,["112"] = 79,["113"] = 79,["114"] = 79,["115"] = 79,["116"] = 80,["117"] = 79,["118"] = 79,["119"] = 56,["120"] = 84,["121"] = 85,["122"] = 86,["123"] = 86,["125"] = 87,["126"] = 84,["127"] = 90,["128"] = 91,["129"] = 90,["130"] = 94,["131"] = 95,["132"] = 96,["133"] = 96,["135"] = 97,["136"] = 98,["137"] = 99,["138"] = 100,["141"] = 103,["142"] = 94,["143"] = 106,["144"] = 107,["147"] = 108,["148"] = 109,["149"] = 110,["150"] = 106,["151"] = 113,["152"] = 114,["155"] = 115,["156"] = 116,["157"] = 117,["158"] = 119,["159"] = 126,["160"] = 127,["161"] = 113,["162"] = 130,["163"] = 131,["164"] = 131,["166"] = 132,["167"] = 133,["168"] = 133,["170"] = 135,["171"] = 136,["172"] = 136,["174"] = 138,["175"] = 140,["176"] = 145,["177"] = 146,["178"] = 147,["179"] = 148,["180"] = 148,["181"] = 148,["182"] = 148,["183"] = 149,["184"] = 148,["185"] = 148,["186"] = 151,["188"] = 154,["189"] = 130,["190"] = 157,["191"] = 158,["192"] = 158,["194"] = 159,["195"] = 160,["196"] = 160,["198"] = 162,["199"] = 163,["200"] = 163,["202"] = 165,["203"] = 166,["204"] = 168,["205"] = 170,["206"] = 171,["207"] = 172,["208"] = 173,["209"] = 174,["210"] = 178,["211"] = 182,["212"] = 185,["213"] = 185,["214"] = 185,["215"] = 185,["216"] = 185,["217"] = 185,["218"] = 185,["219"] = 186,["220"] = 186,["221"] = 186,["222"] = 186,["223"] = 186,["224"] = 186,["225"] = 186,["226"] = 188,["229"] = 190,["230"] = 191,["231"] = 192,["232"] = 192,["233"] = 192,["234"] = 192,["235"] = 192,["236"] = 192,["237"] = 192,["238"] = 199,["239"] = 199,["241"] = 200,["242"] = 201,["244"] = 204,["245"] = 204,["246"] = 204,["247"] = 204,["248"] = 204,["249"] = 204,["250"] = 204,["251"] = 206,["252"] = 207,["254"] = 210,["255"] = 211,["256"] = 212,["257"] = 213,["259"] = 215,["260"] = 216,["261"] = 218,["262"] = 225,["263"] = 226,["264"] = 227,["265"] = 228,["266"] = 229,["270"] = 232,["271"] = 234,["274"] = 189,["277"] = 237,["278"] = 238,["279"] = 240,["280"] = 241,["281"] = 242,["282"] = 157,["283"] = 245,["284"] = 246,["285"] = 247,["288"] = 248,["291"] = 250,["292"] = 251,["295"] = 253,["296"] = 254,["297"] = 255,["298"] = 256,["299"] = 257,["300"] = 258,["301"] = 259,["302"] = 260,["303"] = 261,["304"] = 262,["306"] = 264,["308"] = 271,["310"] = 245,["311"] = 275,["312"] = 276,["313"] = 277,["316"] = 278,["319"] = 280,["320"] = 281,["323"] = 283,["324"] = 284,["325"] = 285,["326"] = 286,["327"] = 287,["328"] = 288,["329"] = 294,["331"] = 275,["332"] = 298,["333"] = 299,["336"] = 300,["337"] = 301,["338"] = 302,["339"] = 303,["342"] = 306,["343"] = 307,["344"] = 298,["345"] = 310,["346"] = 311,["347"] = 312,["350"] = 314,["351"] = 315,["352"] = 317,["353"] = 319,["355"] = 320,["356"] = 320,["358"] = 321,["359"] = 322,["360"] = 323,["361"] = 324,["362"] = 324,["363"] = 324,["364"] = 324,["365"] = 324,["366"] = 324,["367"] = 324,["368"] = 327,["369"] = 328,["371"] = 330,["372"] = 331,["373"] = 335,["374"] = 336,["375"] = 336,["376"] = 336,["377"] = 336,["384"] = 342,["386"] = 343,["387"] = 343,["388"] = 344,["389"] = 345,["390"] = 346,["391"] = 347,["392"] = 348,["393"] = 349,["394"] = 354,["395"] = 355,["396"] = 356,["401"] = 343,["405"] = 364,["407"] = 365,["408"] = 365,["409"] = 366,["410"] = 367,["411"] = 368,["412"] = 369,["413"] = 374,["414"] = 375,["415"] = 376,["416"] = 377,["420"] = 365,["424"] = 310,["425"] = 385,["426"] = 386,["427"] = 387,["430"] = 389,["431"] = 390,["434"] = 392,["435"] = 393,["438"] = 395,["439"] = 396,["442"] = 400,["443"] = 401,["446"] = 405,["447"] = 406,["448"] = 408,["449"] = 409,["450"] = 385,["451"] = 412,["452"] = 413,["453"] = 414,["456"] = 416,["457"] = 417,["460"] = 419,["461"] = 420,["464"] = 422,["465"] = 423,["468"] = 427,["469"] = 428,["470"] = 412,["471"] = 431,["472"] = 432,["473"] = 432,["474"] = 432,["475"] = 432,["476"] = 432,["477"] = 432,["478"] = 432,["479"] = 432,["480"] = 432,["481"] = 431,["482"] = 440,["483"] = 441,["484"] = 441,["485"] = 441,["486"] = 441,["487"] = 441,["488"] = 441,["489"] = 441,["490"] = 440,["491"] = 447,["492"] = 448,["493"] = 449,["494"] = 449,["495"] = 449,["496"] = 449,["497"] = 449,["500"] = 452,["501"] = 453,["502"] = 454,["505"] = 457,["506"] = 458,["507"] = 459,["508"] = 460,["511"] = 463,["512"] = 464,["513"] = 465,["516"] = 466,["517"] = 467,["518"] = 468,["521"] = 447,["522"] = 473,["523"] = 474,["524"] = 475,["525"] = 476,["526"] = 477,["527"] = 478,["528"] = 478,["529"] = 478,["530"] = 478,["531"] = 478,["532"] = 478,["533"] = 478,["534"] = 478,["535"] = 478,["536"] = 478,["537"] = 478,["538"] = 478,["539"] = 478,["540"] = 478,["541"] = 478,["542"] = 493,["544"] = 495,["545"] = 473});
local ____exports = {}
local ____bodies_catalog = require("data.bodies_catalog")
local EVO_DEFAULT_START_BODY_ID = ____bodies_catalog.EVO_DEFAULT_START_BODY_ID
local getBodiesForTier = ____bodies_catalog.getBodiesForTier
local getBodyDefinition = ____bodies_catalog.getBodyDefinition
local ____start_body_override = require("data.start_body_override")
local getInitialStartBody = ____start_body_override.getInitialStartBody
local ____game_constants = require("data.game_constants")
local EVO_CONSTANTS = ____game_constants.EVO_CONSTANTS
local EVO_TIERS = ____game_constants.EVO_TIERS
local EVO_XP_PER_LEVEL_TABLE = ____game_constants.EVO_XP_PER_LEVEL_TABLE
local getNextTierConfig = ____game_constants.getNextTierConfig
local ____HeroAppearance = require("lib.HeroAppearance")
local HeroAppearance = ____HeroAppearance.HeroAppearance
local ____hero_state_transfer = require("lib.hero_state_transfer")
local applyHeroResourceRatios = ____hero_state_transfer.applyHeroResourceRatios
local ____evolution_hero_kit = require("systems.evolution.evolution_hero_kit")
local applyBodyToHero = ____evolution_hero_kit.applyBodyToHero
local captureKitAbilityLevels = ____evolution_hero_kit.captureKitAbilityLevels
local collectPurchasedAbilities = ____evolution_hero_kit.collectPurchasedAbilities
local countSpentAbilityLevels = ____evolution_hero_kit.countSpentAbilityLevels
local stripDefaultHeroAbilities = ____evolution_hero_kit.stripDefaultHeroAbilities
local ____evolution_mutations = require("systems.evolution.evolution_mutations")
local handleRerollMutationDraft = ____evolution_mutations.handleRerollMutationDraft
local handleSelectMutationDraft = ____evolution_mutations.handleSelectMutationDraft
local openDevMutationDraft = ____evolution_mutations.openDevMutationDraft
local ____evolution_types = require("systems.evolution.evolution_types")
local findFloorEvoThreshold = ____evolution_types.findFloorEvoThreshold
local pickRandomSubset = ____evolution_types.pickRandomSubset
local reapplyMutationsToHero = ____evolution_types.reapplyMutationsToHero
local rollMutationChoices = ____evolution_types.rollMutationChoices
local syncPlayerEvoNetTable = ____evolution_types.syncPlayerEvoNetTable
____exports.EvolutionManager = __TS__Class()
local EvolutionManager = ____exports.EvolutionManager
EvolutionManager.name = "EvolutionManager"
function EvolutionManager.prototype.____constructor(self, eventBus, spellShopManager, lazyPrecacheManager, levelingManager, talentTreeManager)
    self.eventBus = eventBus
    self.spellShopManager = spellShopManager
    self.lazyPrecacheManager = lazyPrecacheManager
    self.levelingManager = levelingManager
    self.talentTreeManager = talentTreeManager
    self.playerStates = __TS__New(Map)
end
function EvolutionManager.prototype.init(self)
    ListenToGameEvent(
        "npc_spawned",
        function(event) return self:onNpcSpawned(event) end,
        nil
    )
    ListenToGameEvent(
        "entity_killed",
        function(event) return self:onEntityKilled(event) end,
        nil
    )
    CustomGameEventManager:RegisterListener(
        "evo_select_body_draft",
        function(_, event)
            self:onSelectBodyDraft(event)
        end
    )
    CustomGameEventManager:RegisterListener(
        "evo_select_ability_draft",
        function(_, event)
            self:onSelectAbilityDraft(event)
        end
    )
    CustomGameEventManager:RegisterListener(
        "evo_select_mutation",
        function(_, event)
            self:onSelectMutation(event)
        end
    )
    CustomGameEventManager:RegisterListener(
        "evo_reroll_mutation",
        function(_, event)
            self:onRerollMutation(event)
        end
    )
    self.eventBus:on(
        "hero_leveled_up",
        function(____, ____bindingPattern0)
            local newLevel
            local playerId
            playerId = ____bindingPattern0.playerId
            newLevel = ____bindingPattern0.newLevel
            self:onHeroLeveledUp(playerId, newLevel)
        end
    )
    self.eventBus:on(
        "biomass_collected",
        function(____, ____bindingPattern0)
            local amount
            local playerId
            playerId = ____bindingPattern0.playerId
            amount = ____bindingPattern0.amount
            self:addBiomass(playerId, amount)
        end
    )
    self.eventBus:on(
        "dev_command",
        function(____, ____bindingPattern0)
            local args
            local command
            local playerId
            playerId = ____bindingPattern0.playerId
            command = ____bindingPattern0.command
            args = ____bindingPattern0.args
            self:onDevCommand(playerId, command, args)
        end
    )
end
function EvolutionManager.prototype.getPlayerBody(self, playerId)
    local state = self.playerStates:get(playerId)
    if not state then
        return getInitialStartBody(nil)
    end
    return getBodyDefinition(nil, state.bodyId)
end
function EvolutionManager.prototype.getPlayerTierIndex(self, playerId)
    return self:getOrCreateState(playerId).tierIndex
end
function EvolutionManager.prototype.getPlayerMutations(self, playerId)
    local state = self.playerStates:get(playerId)
    if not state then
        return {}
    end
    local result = {}
    for ____, mutationId in ipairs(state.mutations) do
        if mutationId ~= nil then
            result[#result + 1] = mutationId
        end
    end
    return result
end
function EvolutionManager.prototype.addBiomass(self, playerId, amount)
    if not PlayerResource:IsValidPlayerID(playerId) or amount <= 0 then
        return
    end
    local state = self:getOrCreateState(playerId)
    state.biomass = state.biomass + amount
    self:addEvoPoints(playerId, amount)
end
function EvolutionManager.prototype.addEvoPoints(self, playerId, delta)
    if not PlayerResource:IsValidPlayerID(playerId) or delta == 0 then
        return
    end
    local state = self:getOrCreateState(playerId)
    local previousPoints = state.evoPoints
    state.evoPoints = math.max(0, state.evoPoints + delta)
    self.eventBus:emit("evo_points_changed", {playerId = playerId, previousPoints = previousPoints, newPoints = state.evoPoints, delta = state.evoPoints - previousPoints})
    self:checkEvolutionProgress(playerId)
    syncPlayerEvoNetTable(nil, playerId, state)
end
function EvolutionManager.prototype.morphHero(self, playerId, bodyId)
    if not PlayerResource:IsValidPlayerID(playerId) then
        return false
    end
    local hero = PlayerResource:GetSelectedHeroEntity(playerId)
    if not hero or hero:IsNull() or not IsValidEntity(hero) then
        return false
    end
    local body = getBodyDefinition(nil, bodyId)
    if not body then
        return false
    end
    local state = self:getOrCreateState(playerId)
    if body.heroClass and #body.heroClass > 0 and hero:GetUnitName() ~= body.heroClass and not self.lazyPrecacheManager:isHeroReady(playerId, body.heroClass) then
        state.pendingDraftType = "NONE"
        state.draftOptions = {}
        syncPlayerEvoNetTable(nil, playerId, state)
        self.lazyPrecacheManager:ensureHeroReady(
            playerId,
            body.heroClass,
            function()
                self:completeMorphHero(playerId, bodyId)
            end
        )
        return true
    end
    return self:completeMorphHero(playerId, bodyId)
end
function EvolutionManager.prototype.completeMorphHero(self, playerId, bodyId)
    if not PlayerResource:IsValidPlayerID(playerId) then
        return false
    end
    local hero = PlayerResource:GetSelectedHeroEntity(playerId)
    if not hero or hero:IsNull() or not IsValidEntity(hero) then
        return false
    end
    local body = getBodyDefinition(nil, bodyId)
    if not body then
        return false
    end
    local state = self:getOrCreateState(playerId)
    local previousBodyId = state.bodyId
    local targetHeroClass = body.heroClass and #body.heroClass > 0 and body.heroClass or hero:GetUnitName()
    local isTierOrBodyChange = previousBodyId ~= body.id or state.tierIndex ~= body.tierIndex
    local currentLevel = hero:GetLevel()
    local currentXp = hero:GetCurrentXP()
    local isStarterToT1 = state.tierIndex == 0 and body.tierIndex == 1
    local targetLevel = (not isTierOrBodyChange or isStarterToT1) and currentLevel or math.max(1, currentLevel - EVO_CONSTANTS.EVOLUTION_LEVEL_ROLLBACK)
    local targetXp = (not isTierOrBodyChange or isStarterToT1) and currentXp or (EVO_XP_PER_LEVEL_TABLE[targetLevel] or 0)
    local preservedKitLevels = isTierOrBodyChange and captureKitAbilityLevels(nil, hero, state) or nil
    local preMorphHpPct = math.max(
        0.01,
        math.min(
            1,
            hero:GetHealthPercent() / 100
        )
    )
    local preMorphMpPct = math.max(
        0,
        math.min(
            1,
            hero:GetManaPercent() / 100
        )
    )
    self.levelingManager:beginHeroMorph(playerId, currentLevel)
    do
        local ____try, ____hasReturned, ____returnValue = pcall(function()
            if hero:GetUnitName() ~= targetHeroClass or isTierOrBodyChange then
                local preservedAbilities = collectPurchasedAbilities(nil, hero, state)
                local replaced = HeroAppearance:replaceHeroPreservingState(playerId, targetHeroClass, {
                    stripDefaultAbilities = body.keepDefaultHeroAbilities ~= true,
                    preserveAbilities = preservedAbilities,
                    forceReplace = isTierOrBodyChange,
                    targetLevel = targetLevel,
                    targetXp = targetXp
                })
                if not replaced then
                    return true, false
                end
                hero = replaced
                reapplyMutationsToHero(nil, hero, state)
            end
            applyBodyToHero(
                nil,
                hero,
                state,
                body,
                preservedKitLevels
            )
            if body.appearance then
                HeroAppearance:applyPreset(hero, body.appearance)
            end
            state.bodyId = body.id
            state.tierIndex = body.tierIndex
            if body.tierIndex > state.highestTierUnlocked then
                state.highestTierUnlocked = body.tierIndex
            end
            state.pendingDraftType = "NONE"
            state.draftOptions = {}
            self.eventBus:emit("body_morphed", {playerId = playerId, previousBodyId = previousBodyId, newBodyId = body.id, tierIndex = body.tierIndex})
            if isTierOrBodyChange then
                local pointBudget = self.levelingManager:getHighestLevelReached(playerId)
                local spentAbilities = countSpentAbilityLevels(nil, hero, body.innateAbility)
                local spentTalents = self.talentTreeManager:getLearnedTalentCount(playerId)
                hero:SetAbilityPoints(math.max(0, pointBudget - spentAbilities - spentTalents))
            end
        end)
        do
            local finalLevel = hero and not hero:IsNull() and IsValidEntity(hero) and hero:GetLevel() or currentLevel
            self.levelingManager:endHeroMorph(playerId, finalLevel)
        end
        if ____try and ____hasReturned then
            return ____returnValue
        end
    end
    self.talentTreeManager:syncPlayer(playerId)
    applyHeroResourceRatios(nil, hero, preMorphHpPct, preMorphMpPct)
    self:checkEvolutionProgress(playerId)
    syncPlayerEvoNetTable(nil, playerId, state)
    return true
end
function EvolutionManager.prototype.onNpcSpawned(self, event)
    local unit = EntIndexToHScript(event.entindex)
    if not unit or unit:IsNull() or not IsValidEntity(unit) or not unit:IsBaseNPC() then
        return
    end
    if not unit:IsRealHero() then
        return
    end
    local playerId = unit:GetPlayerOwnerID()
    if not PlayerResource:IsValidPlayerID(playerId) then
        return
    end
    if not self.playerStates:has(playerId) then
        self.lazyPrecacheManager:precacheForPlayer(playerId)
        local hero = unit
        stripDefaultHeroAbilities(nil, hero)
        local state = self:getOrCreateState(playerId)
        local starter = getInitialStartBody(nil)
        if starter then
            applyBodyToHero(nil, hero, state, starter)
            if starter.appearance then
                HeroAppearance:applyPreset(hero, starter.appearance)
            end
            self.eventBus:emit("body_morphed", {playerId = playerId, previousBodyId = "", newBodyId = starter.id, tierIndex = starter.tierIndex})
        end
        syncPlayerEvoNetTable(nil, playerId, state)
    end
end
function EvolutionManager.prototype.onEntityKilled(self, event)
    local victim = EntIndexToHScript(event.entindex_killed)
    if not victim or victim:IsNull() or not IsValidEntity(victim) or not victim:IsBaseNPC() then
        return
    end
    if not victim:IsRealHero() then
        return
    end
    local playerId = victim:GetPlayerOwnerID()
    if not PlayerResource:IsValidPlayerID(playerId) then
        return
    end
    local state = self:getOrCreateState(playerId)
    local floorThreshold = findFloorEvoThreshold(nil, state.evoPoints)
    if floorThreshold < state.evoPoints then
        local previousPoints = state.evoPoints
        state.evoPoints = floorThreshold
        self.eventBus:emit("evo_points_changed", {playerId = playerId, previousPoints = previousPoints, newPoints = state.evoPoints, delta = state.evoPoints - previousPoints})
        syncPlayerEvoNetTable(nil, playerId, state)
    end
end
function EvolutionManager.prototype.onHeroLeveledUp(self, playerId, newLevel)
    if not PlayerResource:IsValidPlayerID(playerId) then
        return
    end
    local state = self:getOrCreateState(playerId)
    for ____, tier in ipairs(EVO_TIERS) do
        if newLevel >= tier.requiredHeroLevel and tier.tierIndex > state.highestTierUnlocked then
            state.highestTierUnlocked = tier.tierIndex
        end
    end
    self:checkEvolutionProgress(playerId)
    syncPlayerEvoNetTable(nil, playerId, state)
end
function EvolutionManager.prototype.checkEvolutionProgress(self, playerId)
    local state = self:getOrCreateState(playerId)
    if state.pendingDraftType ~= "NONE" then
        return
    end
    local hero = PlayerResource:GetSelectedHeroEntity(playerId)
    local heroLevel = hero and not hero:IsNull() and IsValidEntity(hero) and hero:GetLevel() or 1
    local currentBody = getBodyDefinition(nil, state.bodyId)
    for ____, tier in ipairs(EVO_TIERS) do
        do
            if tier.tierIndex <= state.tierIndex then
                goto __continue61
            end
            if heroLevel >= tier.requiredHeroLevel then
                local candidates = {}
                if currentBody and currentBody.nextBodyIds and #currentBody.nextBodyIds > 0 then
                    candidates = __TS__ArrayFilter(
                        __TS__ArrayMap(
                            currentBody.nextBodyIds,
                            function(____, id) return getBodyDefinition(nil, id) end
                        ),
                        function(____, b) return b ~= nil and b.tierIndex == tier.tierIndex end
                    )
                elseif state.tierIndex == 0 then
                    candidates = getBodiesForTier(nil, tier.tierIndex)
                end
                if #candidates > 0 then
                    local selected = state.tierIndex == 0 and tier.tierIndex == 1 and not IsInToolsMode() and pickRandomSubset(nil, candidates, EVO_CONSTANTS.BODY_DRAFT_T1_CHOICES) or candidates
                    state.pendingDraftType = "BODY"
                    state.draftOptions = __TS__ArrayMap(
                        selected,
                        function(____, b) return b.id end
                    )
                    return
                end
            end
        end
        ::__continue61::
    end
    if EVO_CONSTANTS.ENABLE_ABILITY_DRAFT then
        do
            local slotIndex = 0
            while slotIndex < #EVO_CONSTANTS.ABILITY_DRAFT_LEVELS do
                local reqLevel = EVO_CONSTANTS.ABILITY_DRAFT_LEVELS[slotIndex + 1]
                if heroLevel >= reqLevel and not state.unlockedAbilitySlots[slotIndex + 1] then
                    state.unlockedAbilitySlots[slotIndex + 1] = true
                    local draftBody = getBodyDefinition(nil, state.bodyId)
                    if draftBody then
                        local choices = self.spellShopManager:rollAbilityDraftChoices(playerId, draftBody, EVO_CONSTANTS.ABILITY_DRAFT_CHOICES)
                        if #choices > 0 then
                            state.pendingDraftType = "ABILITY"
                            state.draftOptions = choices
                            return
                        end
                    end
                end
                slotIndex = slotIndex + 1
            end
        end
    end
    if EVO_CONSTANTS.ENABLE_MUTATION_DRAFT then
        do
            local slotIndex = 0
            while slotIndex < #EVO_CONSTANTS.MUTATION_DRAFT_TIERS do
                local reqTier = EVO_CONSTANTS.MUTATION_DRAFT_TIERS[slotIndex + 1]
                if state.tierIndex >= reqTier and not state.unlockedMutationSlots[slotIndex + 1] then
                    state.unlockedMutationSlots[slotIndex + 1] = true
                    local choices = rollMutationChoices(nil, state, {}, EVO_CONSTANTS.MUTATION_DRAFT_CHOICES)
                    if #choices > 0 then
                        state.pendingDraftType = "MUTATION"
                        state.pendingMutationSlot = slotIndex
                        state.draftOptions = choices
                        return
                    end
                end
                slotIndex = slotIndex + 1
            end
        end
    end
end
function EvolutionManager.prototype.onSelectAbilityDraft(self, event)
    local playerId = event.PlayerID
    if not PlayerResource:IsValidPlayerID(playerId) then
        return
    end
    local hero = PlayerResource:GetSelectedHeroEntity(playerId)
    if not hero or hero:IsNull() or not IsValidEntity(hero) or not hero:IsAlive() then
        return
    end
    local state = self:getOrCreateState(playerId)
    if state.pendingDraftType ~= "ABILITY" then
        return
    end
    local optionIndex = event.option_index
    if optionIndex == nil or optionIndex < 0 or optionIndex >= #state.draftOptions then
        return
    end
    local chosenAbility = state.draftOptions[optionIndex + 1]
    if not self.spellShopManager:grantDraftedAbility(playerId, chosenAbility) then
        return
    end
    state.pendingDraftType = "NONE"
    state.draftOptions = {}
    self:checkEvolutionProgress(playerId)
    syncPlayerEvoNetTable(nil, playerId, state)
end
function EvolutionManager.prototype.onSelectBodyDraft(self, event)
    local playerId = event.PlayerID
    if not PlayerResource:IsValidPlayerID(playerId) then
        return
    end
    local hero = PlayerResource:GetSelectedHeroEntity(playerId)
    if not hero or hero:IsNull() or not IsValidEntity(hero) or not hero:IsAlive() then
        return
    end
    local state = self:getOrCreateState(playerId)
    if state.pendingDraftType ~= "BODY" then
        return
    end
    local optionIndex = event.option_index
    if optionIndex == nil or optionIndex < 0 or optionIndex >= #state.draftOptions then
        return
    end
    local chosenBodyId = state.draftOptions[optionIndex + 1]
    self:morphHero(playerId, chosenBodyId)
end
function EvolutionManager.prototype.onSelectMutation(self, event)
    handleSelectMutationDraft(
        nil,
        {
            event = event,
            eventBus = self.eventBus,
            getState = function(____, pid) return self:getOrCreateState(pid) end,
            checkProgress = function(____, pid) return self:checkEvolutionProgress(pid) end
        }
    )
end
function EvolutionManager.prototype.onRerollMutation(self, event)
    handleRerollMutationDraft(
        nil,
        {
            playerId = event.PlayerID,
            getState = function(____, pid) return self:getOrCreateState(pid) end
        }
    )
end
function EvolutionManager.prototype.onDevCommand(self, playerId, command, args)
    if command == "-evo_mut" then
        openDevMutationDraft(
            nil,
            playerId,
            function(____, pid) return self:getOrCreateState(pid) end
        )
        return
    end
    if command == "-evo_evo" then
        local amount = tonumber(args[1]) or 10
        self:addEvoPoints(playerId, amount)
        return
    end
    if command == "-evo_morph" then
        local target = args[1]
        if target ~= nil and #target > 0 then
            self:morphHero(playerId, target)
            return
        end
        local state = self:getOrCreateState(playerId)
        local nextTier = getNextTierConfig(nil, state.tierIndex)
        if not nextTier then
            return
        end
        local bodies = getBodiesForTier(nil, nextTier.tierIndex)
        if #bodies > 0 then
            self:morphHero(playerId, bodies[1].id)
        end
    end
end
function EvolutionManager.prototype.getOrCreateState(self, playerId)
    local state = self.playerStates:get(playerId)
    if not state then
        local startBody = getInitialStartBody(nil)
        local startTier = startBody and startBody.tierIndex or 0
        state = {
            bodyId = startBody and startBody.id or EVO_DEFAULT_START_BODY_ID,
            tierIndex = startTier,
            biomass = 0,
            evoPoints = 0,
            highestTierUnlocked = startTier,
            mutations = {nil, nil, nil},
            unlockedAbilitySlots = {false, false, false},
            unlockedMutationSlots = {false, false, false},
            mutationRerollsRemaining = EVO_CONSTANTS.MUTATION_REROLLS_PER_MATCH,
            pendingDraftType = "NONE",
            pendingMutationSlot = -1,
            draftOptions = {},
            kitAbilityNames = {}
        }
        self.playerStates:set(playerId, state)
    end
    return state
end
return ____exports
