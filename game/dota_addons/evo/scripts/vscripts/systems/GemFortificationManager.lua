local ____lualib = require("lualib_bundle")
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign
local __TS__Class = ____lualib.__TS__Class
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local Set = ____lualib.Set
local __TS__ArrayMap = ____lualib.__TS__ArrayMap
local __TS__ArrayIncludes = ____lualib.__TS__ArrayIncludes
local __TS__Iterator = ____lualib.__TS__Iterator
local __TS__ObjectKeys = ____lualib.__TS__ObjectKeys
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["14"] = 2,["15"] = 2,["16"] = 3,["17"] = 3,["18"] = 3,["19"] = 3,["20"] = 3,["21"] = 3,["22"] = 3,["23"] = 4,["24"] = 4,["25"] = 4,["26"] = 14,["27"] = 15,["28"] = 15,["31"] = 16,["32"] = 16,["33"] = 16,["34"] = 14,["35"] = 19,["36"] = 20,["37"] = 20,["38"] = 20,["39"] = 20,["40"] = 20,["41"] = 19,["42"] = 23,["43"] = 23,["44"] = 23,["45"] = 29,["46"] = 29,["47"] = 24,["48"] = 25,["49"] = 26,["50"] = 27,["51"] = 29,["52"] = 31,["53"] = 32,["54"] = 32,["55"] = 32,["56"] = 32,["57"] = 33,["58"] = 33,["59"] = 33,["60"] = 33,["61"] = 34,["62"] = 34,["63"] = 34,["64"] = 34,["65"] = 34,["66"] = 35,["67"] = 35,["68"] = 35,["69"] = 35,["70"] = 35,["71"] = 36,["72"] = 36,["73"] = 36,["74"] = 36,["75"] = 36,["76"] = 36,["77"] = 36,["78"] = 36,["79"] = 38,["80"] = 38,["81"] = 38,["82"] = 38,["83"] = 39,["84"] = 39,["85"] = 39,["86"] = 39,["87"] = 40,["88"] = 40,["89"] = 40,["90"] = 40,["91"] = 42,["92"] = 42,["93"] = 42,["94"] = 43,["95"] = 44,["96"] = 42,["97"] = 42,["98"] = 42,["99"] = 31,["100"] = 48,["101"] = 49,["102"] = 49,["104"] = 50,["105"] = 51,["106"] = 51,["108"] = 52,["109"] = 48,["110"] = 55,["111"] = 56,["112"] = 57,["115"] = 58,["116"] = 59,["117"] = 59,["118"] = 59,["119"] = 59,["120"] = 60,["121"] = 60,["124"] = 62,["125"] = 55,["126"] = 65,["127"] = 66,["128"] = 67,["131"] = 70,["132"] = 71,["133"] = 72,["136"] = 75,["137"] = 76,["138"] = 77,["141"] = 80,["142"] = 81,["143"] = 82,["146"] = 85,["147"] = 85,["148"] = 85,["149"] = 85,["150"] = 85,["151"] = 85,["152"] = 85,["153"] = 85,["154"] = 86,["155"] = 65,["156"] = 89,["157"] = 90,["160"] = 91,["161"] = 92,["164"] = 93,["165"] = 94,["166"] = 95,["167"] = 95,["168"] = 95,["169"] = 95,["170"] = 96,["171"] = 97,["172"] = 98,["173"] = 98,["174"] = 98,["175"] = 98,["176"] = 98,["177"] = 98,["179"] = 98,["181"] = 98,["182"] = 101,["183"] = 104,["184"] = 104,["185"] = 104,["186"] = 104,["187"] = 104,["188"] = 104,["189"] = 106,["190"] = 107,["193"] = 110,["194"] = 111,["195"] = 112,["196"] = 89,["197"] = 115,["198"] = 116,["201"] = 117,["202"] = 118,["205"] = 119,["206"] = 120,["207"] = 115,["208"] = 123,["209"] = 124,["210"] = 125,["211"] = 125,["213"] = 126,["214"] = 127,["215"] = 127,["217"] = 129,["218"] = 130,["219"] = 130,["221"] = 132,["222"] = 132,["223"] = 132,["224"] = 132,["225"] = 133,["226"] = 133,["228"] = 135,["229"] = 136,["231"] = 137,["232"] = 137,["234"] = 138,["235"] = 139,["236"] = 139,["238"] = 140,["239"] = 141,["240"] = 142,["241"] = 143,["245"] = 137,["248"] = 146,["249"] = 146,["251"] = 148,["252"] = 149,["253"] = 149,["255"] = 151,["256"] = 152,["257"] = 152,["258"] = 152,["259"] = 152,["260"] = 153,["261"] = 153,["264"] = 155,["265"] = 155,["267"] = 157,["268"] = 158,["269"] = 158,["270"] = 158,["271"] = 158,["272"] = 158,["273"] = 161,["274"] = 161,["275"] = 161,["276"] = 158,["277"] = 158,["278"] = 158,["279"] = 158,["280"] = 164,["281"] = 165,["282"] = 123,["283"] = 168,["284"] = 172,["285"] = 173,["286"] = 175,["288"] = 176,["289"] = 177,["290"] = 177,["292"] = 178,["293"] = 178,["295"] = 180,["296"] = 181,["297"] = 182,["298"] = 183,["299"] = 185,["300"] = 186,["301"] = 187,["302"] = 188,["303"] = 189,["305"] = 191,["306"] = 191,["307"] = 191,["308"] = 191,["309"] = 191,["310"] = 191,["311"] = 191,["312"] = 192,["313"] = 192,["314"] = 192,["315"] = 192,["316"] = 192,["317"] = 192,["318"] = 193,["319"] = 193,["322"] = 195,["323"] = 196,["326"] = 199,["327"] = 200,["329"] = 202,["330"] = 202,["332"] = 204,["333"] = 205,["334"] = 206,["335"] = 207,["336"] = 207,["337"] = 207,["338"] = 207,["339"] = 207,["340"] = 207,["343"] = 209,["344"] = 209,["349"] = 211,["350"] = 168,["351"] = 214,["352"] = 221,["354"] = 222,["355"] = 223,["356"] = 223,["358"] = 224,["359"] = 224,["361"] = 225,["365"] = 227,["366"] = 214,["367"] = 230,["368"] = 231,["369"] = 232,["372"] = 233,["373"] = 234,["374"] = 236,["375"] = 236,["376"] = 236,["377"] = 237,["378"] = 238,["379"] = 238,["381"] = 240,["382"] = 241,["383"] = 242,["385"] = 243,["386"] = 243,["388"] = 244,["389"] = 245,["390"] = 245,["392"] = 246,["393"] = 247,["394"] = 248,["395"] = 249,["396"] = 250,["400"] = 243,["403"] = 254,["404"] = 255,["405"] = 256,["406"] = 256,["407"] = 256,["408"] = 257,["409"] = 258,["410"] = 258,["411"] = 258,["412"] = 258,["413"] = 258,["417"] = 263,["418"] = 264,["419"] = 265,["420"] = 266,["421"] = 267,["422"] = 268,["423"] = 269,["424"] = 269,["425"] = 269,["426"] = 269,["427"] = 269,["428"] = 269,["429"] = 269,["430"] = 269,["431"] = 269,["432"] = 269,["434"] = 271,["435"] = 272,["436"] = 273,["437"] = 236,["438"] = 236,["439"] = 236,["440"] = 230,["441"] = 277,["442"] = 278,["445"] = 279,["446"] = 280,["449"] = 281,["450"] = 282,["453"] = 284,["454"] = 285,["455"] = 286,["458"] = 287,["459"] = 288,["462"] = 290,["463"] = 291,["464"] = 292,["465"] = 293,["466"] = 294,["467"] = 294,["468"] = 294,["469"] = 294,["470"] = 295,["471"] = 296,["472"] = 297,["473"] = 297,["474"] = 297,["475"] = 297,["476"] = 298,["477"] = 298,["480"] = 300,["481"] = 301,["482"] = 302,["485"] = 305,["486"] = 306,["487"] = 306,["489"] = 307,["491"] = 309,["492"] = 310,["493"] = 311,["494"] = 311,["497"] = 313,["498"] = 313,["500"] = 314,["501"] = 315,["502"] = 316,["503"] = 317,["504"] = 318,["506"] = 320,["507"] = 321,["510"] = 324,["511"] = 324,["513"] = 325,["514"] = 325,["515"] = 325,["516"] = 325,["517"] = 325,["518"] = 325,["520"] = 325,["522"] = 325,["523"] = 326,["524"] = 327,["525"] = 328,["529"] = 332,["530"] = 332,["531"] = 333,["532"] = 333,["534"] = 332,["537"] = 336,["538"] = 337,["539"] = 338,["540"] = 339,["541"] = 277,["542"] = 342,["543"] = 343,["544"] = 344,["545"] = 344,["546"] = 344,["548"] = 344,["550"] = 344,["551"] = 345,["552"] = 346,["555"] = 347,["556"] = 349,["558"] = 350,["559"] = 350,["560"] = 351,["561"] = 352,["562"] = 353,["565"] = 350,["568"] = 357,["569"] = 358,["570"] = 359,["571"] = 360,["572"] = 361,["573"] = 361,["578"] = 365,["579"] = 366,["580"] = 367,["581"] = 368,["582"] = 368,["583"] = 368,["584"] = 368,["585"] = 368,["586"] = 368,["587"] = 368,["588"] = 368,["589"] = 368,["590"] = 368,["591"] = 368,["593"] = 342,["594"] = 372,["595"] = 373,["596"] = 374,["599"] = 375,["600"] = 376,["601"] = 376,["603"] = 372,["604"] = 379,["605"] = 380,["606"] = 381,["609"] = 382,["610"] = 383,["611"] = 384,["612"] = 379,["613"] = 387,["615"] = 388,["616"] = 388,["618"] = 389,["619"] = 390,["620"] = 391,["621"] = 391,["623"] = 392,["624"] = 393,["625"] = 393,["629"] = 388,["632"] = 387,["633"] = 397,["634"] = 398,["636"] = 399,["637"] = 399,["639"] = 400,["640"] = 401,["641"] = 401,["643"] = 402,["644"] = 403,["645"] = 403,["647"] = 404,["648"] = 404,["649"] = 404,["650"] = 404,["651"] = 404,["652"] = 404,["653"] = 404,["656"] = 399,["659"] = 406,["660"] = 397,["661"] = 409,["662"] = 410,["663"] = 411,["664"] = 412,["666"] = 413,["667"] = 413,["669"] = 414,["670"] = 415,["671"] = 415,["673"] = 416,["674"] = 417,["675"] = 417,["677"] = 418,["678"] = 419,["681"] = 413,["685"] = 422,["686"] = 422,["687"] = 422,["688"] = 422,["689"] = 409,["690"] = 425,["691"] = 426,["692"] = 427,["693"] = 428,["694"] = 429,["695"] = 429,["697"] = 430,["700"] = 432,["702"] = 425,["703"] = 436,["704"] = 437,["706"] = 438,["707"] = 438,["708"] = 439,["709"] = 440,["710"] = 440,["712"] = 438,["715"] = 442,["716"] = 436,["717"] = 445,["718"] = 446,["719"] = 447,["720"] = 447,["721"] = 447,["722"] = 448,["723"] = 450,["724"] = 451,["725"] = 452,["726"] = 453,["728"] = 454,["729"] = 454,["730"] = 455,["731"] = 456,["732"] = 456,["733"] = 456,["734"] = 456,["735"] = 456,["736"] = 456,["737"] = 456,["738"] = 454,["741"] = 458,["742"] = 458,["743"] = 458,["744"] = 458,["745"] = 458,["748"] = 462,["749"] = 463,["750"] = 464,["751"] = 464,["752"] = 464,["753"] = 464,["754"] = 465,["755"] = 466,["756"] = 467,["758"] = 468,["759"] = 468,["761"] = 469,["762"] = 470,["763"] = 470,["765"] = 471,["766"] = 471,["767"] = 471,["768"] = 471,["769"] = 471,["770"] = 472,["773"] = 468,["777"] = 475,["778"] = 476,["779"] = 476,["780"] = 476,["781"] = 476,["782"] = 476,["785"] = 479,["787"] = 482,["788"] = 482,["789"] = 482,["790"] = 482,["791"] = 482,["792"] = 445});
local ____exports = {}
local ____item_recipe_graph = require("data.item_recipe_graph")
local ITEM_RECIPES = ____item_recipe_graph.ITEM_RECIPES
local ____evo_boss_relics = require("items.boss.evo_boss_relics")
local GEM_CONFIG_BY_NAME = ____evo_boss_relics.GEM_CONFIG_BY_NAME
local applyFortificationToTarget = ____evo_boss_relics.applyFortificationToTarget
local getFortifiableCandidates = ____evo_boss_relics.getFortifiableCandidates
local isFortifiableCandidate = ____evo_boss_relics.isFortifiableCandidate
local lockFortifiedItem = ____evo_boss_relics.lockFortifiedItem
local registerGemSocketOpener = ____evo_boss_relics.registerGemSocketOpener
local ____item_helpers = require("items.item_helpers")
local EvoItemStateStore = ____item_helpers.EvoItemStateStore
local isValidUnit = ____item_helpers.isValidUnit
local function asValidItem(self, ent)
    if not ent or ent:IsNull() or not IsValidEntity(ent) then
        return nil
    end
    local ____this_1
    ____this_1 = ent
    local ____opt_0 = ____this_1.IsItem
    return ____opt_0 and ____opt_0(____this_1) and ent or nil
end
local function cloneRecord(self, record)
    return {
        gemItemName = record.gemItemName,
        gemDisplayName = record.gemDisplayName,
        bonuses = __TS__ObjectAssign({}, record.bonuses)
    }
end
____exports.GemFortificationManager = __TS__Class()
local GemFortificationManager = ____exports.GemFortificationManager
GemFortificationManager.name = "GemFortificationManager"
function GemFortificationManager.prototype.____constructor(self, eventBus)
    self.eventBus = eventBus
    self.snapshots = __TS__New(Map)
    self.pendingSockets = __TS__New(Map)
    self.pendingConflicts = __TS__New(Map)
    self.lastFortifiedSignatures = __TS__New(Map)
end
function GemFortificationManager.prototype.init(self)
    registerGemSocketOpener(
        nil,
        function(____, caster, gemItem, config) return self:openSocketPicker(caster, gemItem, config) end
    )
    GameRules:GetGameModeEntity():SetItemAddedToInventoryFilter(
        function(____, event) return self:onItemAddedToInventory(event) end,
        self
    )
    ListenToGameEvent(
        "dota_item_combined",
        function(event) return self:onItemCombined(event) end,
        nil
    )
    ListenToGameEvent(
        "npc_spawned",
        function(event) return self:onNpcSpawned(event) end,
        nil
    )
    self.eventBus:on(
        "body_morphed",
        function(____, ____bindingPattern0)
            local playerId
            playerId = ____bindingPattern0.playerId
            return self:syncHeroState(playerId)
        end
    )
    CustomGameEventManager:RegisterListener(
        "evo_gem_confirm_socket",
        function(_, event) return self:onConfirmSocket(event) end
    )
    CustomGameEventManager:RegisterListener(
        "evo_gem_resolve_conflict",
        function(_, event) return self:onResolveConflict(event) end
    )
    CustomGameEventManager:RegisterListener(
        "evo_gem_cancel_modal",
        function(_, event) return self:onCancelModal(event) end
    )
    GameRules:GetGameModeEntity():SetContextThink(
        "EvoGemFortificationSync",
        function()
            self:onSnapshotTick()
            return 0.5
        end,
        0.5
    )
end
function GemFortificationManager.prototype.getValidHero(self, playerId)
    if not PlayerResource:IsValidPlayerID(playerId) then
        return nil
    end
    local hero = PlayerResource:GetSelectedHeroEntity(playerId)
    if not isValidUnit(nil, hero) or not hero:IsRealHero() or hero:IsIllusion() or not hero:HasInventory() then
        return nil
    end
    return hero
end
function GemFortificationManager.prototype.clearPendingSocket(self, playerId, endCooldown)
    local pending = self.pendingSockets:get(playerId)
    if not pending then
        return
    end
    if endCooldown then
        local gemItem = asValidItem(
            nil,
            EntIndexToHScript(pending.gemEntIndex)
        )
        if gemItem then
            gemItem:EndCooldown()
        end
    end
    self.pendingSockets:delete(playerId)
end
function GemFortificationManager.prototype.openSocketPicker(self, caster, gemItem, config)
    if not isValidUnit(nil, caster) or not caster:IsRealHero() or caster:IsIllusion() or not caster:HasInventory() then
        gemItem:EndCooldown()
        return
    end
    local playerId = caster:GetPlayerOwnerID()
    if not PlayerResource:IsValidPlayerID(playerId) then
        gemItem:EndCooldown()
        return
    end
    if self.pendingConflicts:has(playerId) then
        gemItem:EndCooldown()
        GameRules:SendCustomMessage("[Evo] Resolve the active gem merge conflict first.", 0, 0)
        return
    end
    if #getFortifiableCandidates(nil, caster, gemItem) == 0 then
        gemItem:EndCooldown()
        GameRules:SendCustomMessage("[Evo] No eligible unfortified permanent item found in main inventory slots.", 0, 0)
        return
    end
    self.pendingSockets:set(
        playerId,
        {
            gemEntIndex = gemItem:entindex(),
            gemName = gemItem:GetAbilityName(),
            gemDisplayName = config.displayName
        }
    )
    self:pushNetTable(playerId)
end
function GemFortificationManager.prototype.onConfirmSocket(self, payload)
    if GameRules:State_Get() < 8 then
        return
    end
    local playerId = payload.PlayerID
    if not PlayerResource:IsValidPlayerID(playerId) or not self.pendingSockets:has(playerId) then
        return
    end
    local pending = self.pendingSockets:get(playerId)
    local hero = self:getValidHero(playerId)
    local validGem = asValidItem(
        nil,
        EntIndexToHScript(pending.gemEntIndex)
    )
    local config = GEM_CONFIG_BY_NAME[pending.gemName]
    local targetIndex = type(payload.target_entindex) == "number" and payload.target_entindex or -1
    local ____temp_2
    if targetIndex > 0 then
        ____temp_2 = asValidItem(
            nil,
            EntIndexToHScript(targetIndex)
        )
    else
        ____temp_2 = nil
    end
    local targetItem = ____temp_2
    if not hero or not hero:IsAlive() or not validGem or validGem:GetAbilityName() ~= pending.gemName or not self:isItemOnUnit(hero, validGem, 14) or not config or not targetItem or not self:isItemOnUnit(hero, targetItem, 5) or not isFortifiableCandidate(nil, targetItem, validGem) or not applyFortificationToTarget(
        nil,
        hero,
        validGem,
        targetItem,
        config
    ) then
        self:clearPendingSocket(playerId, true)
        self:pushNetTable(playerId)
        return
    end
    self.pendingSockets:delete(playerId)
    self:updateHeroSnapshot(playerId, hero)
    self:pushNetTable(playerId)
end
function GemFortificationManager.prototype.onCancelModal(self, payload)
    if GameRules:State_Get() < 8 then
        return
    end
    local playerId = payload.PlayerID
    if not PlayerResource:IsValidPlayerID(playerId) or not self.pendingSockets:has(playerId) then
        return
    end
    self:clearPendingSocket(playerId, true)
    self:pushNetTable(playerId)
end
function GemFortificationManager.prototype.onItemAddedToInventory(self, event)
    local parent = EntIndexToHScript(event.inventory_parent_entindex_const)
    if not isValidUnit(nil, parent) or not parent:IsRealHero() or parent:IsIllusion() or not parent:HasInventory() then
        return true
    end
    local playerId = parent:GetPlayerOwnerID()
    if not PlayerResource:IsValidPlayerID(playerId) then
        return true
    end
    self:updateHeroSnapshot(playerId, parent)
    if self.pendingConflicts:has(playerId) then
        return true
    end
    local addedItem = asValidItem(
        nil,
        EntIndexToHScript(event.item_entindex_const)
    )
    if not addedItem or addedItem:IsCombineLocked() then
        return true
    end
    local unlockedPool = {}
    local seen = __TS__New(Set)
    do
        local slot = 0
        while slot <= 14 do
            do
                local item = parent:GetItemInSlot(slot)
                if not item or item:IsNull() or not IsValidEntity(item) or item:IsCombineLocked() then
                    goto __continue40
                end
                local idx = item:entindex()
                if not seen:has(idx) then
                    seen:add(idx)
                    unlockedPool[#unlockedPool + 1] = item
                end
            end
            ::__continue40::
            slot = slot + 1
        end
    end
    if not seen:has(addedItem:entindex()) then
        unlockedPool[#unlockedPool + 1] = addedItem
    end
    local match = self:findFortifiedCombineConflict(unlockedPool, addedItem)
    if not match then
        return true
    end
    for ____, fort in ipairs(match.fortifiedComponents) do
        local fortItem = asValidItem(
            nil,
            EntIndexToHScript(fort.entindex)
        )
        if fortItem then
            fortItem:SetCombineLocked(true)
        end
    end
    if EvoItemStateStore:getFortifiedRecord(addedItem) then
        addedItem:SetCombineLocked(true)
    end
    self.pendingSockets:delete(playerId)
    self.pendingConflicts:set(
        playerId,
        {
            kind = "pre_combine",
            resultItemName = match.recipe.result,
            componentEntIndices = __TS__ArrayMap(
                match.matchedItems,
                function(____, it) return it:entindex() end
            ),
            fortifiedComponents = match.fortifiedComponents
        }
    )
    self:pushNetTable(playerId)
    return true
end
function GemFortificationManager.prototype.findFortifiedCombineConflict(self, pool, addedItem)
    local addedName = addedItem:GetAbilityName()
    local addedIdx = addedItem:entindex()
    for ____, recipe in ipairs(ITEM_RECIPES) do
        do
            local needed = {unpack(recipe.components)}
            if recipe.recipeItem then
                needed[#needed + 1] = recipe.recipeItem
            end
            if not __TS__ArrayIncludes(needed, addedName) then
                goto __continue51
            end
            local usedIndices = __TS__New(Set)
            local matchedItems = {}
            local usedAdded = false
            local complete = true
            for ____, reqName in ipairs(needed) do
                local picked
                if not usedAdded and addedName == reqName then
                    picked = addedItem
                    usedAdded = true
                else
                    picked = self:pickRecipeCandidate(
                        pool,
                        usedIndices,
                        reqName,
                        addedIdx,
                        true
                    ) or self:pickRecipeCandidate(
                        pool,
                        usedIndices,
                        reqName,
                        -1,
                        false
                    )
                    if picked and picked:entindex() == addedIdx then
                        usedAdded = true
                    end
                end
                if not picked then
                    complete = false
                    break
                end
                usedIndices:add(picked:entindex())
                matchedItems[#matchedItems + 1] = picked
            end
            if not complete or not usedAdded then
                goto __continue51
            end
            local fortifiedComponents = {}
            for ____, item in ipairs(matchedItems) do
                local record = EvoItemStateStore:getFortifiedRecord(item)
                if record then
                    fortifiedComponents[#fortifiedComponents + 1] = {
                        entindex = item:entindex(),
                        itemName = item:GetAbilityName(),
                        record = cloneRecord(nil, record)
                    }
                end
            end
            if #fortifiedComponents >= 2 then
                return {recipe = recipe, matchedItems = matchedItems, fortifiedComponents = fortifiedComponents}
            end
        end
        ::__continue51::
    end
    return nil
end
function GemFortificationManager.prototype.pickRecipeCandidate(self, pool, usedIndices, reqName, excludeIdx, preferFortified)
    for ____, candidate in ipairs(pool) do
        do
            local cIdx = candidate:entindex()
            if usedIndices:has(cIdx) or cIdx == excludeIdx or candidate:GetAbilityName() ~= reqName then
                goto __continue67
            end
            if preferFortified and not EvoItemStateStore:getFortifiedRecord(candidate) then
                goto __continue67
            end
            return candidate
        end
        ::__continue67::
    end
    return nil
end
function GemFortificationManager.prototype.onItemCombined(self, event)
    local playerId = event.PlayerID
    if not PlayerResource:IsValidPlayerID(playerId) then
        return
    end
    local prevSnapshot = self.snapshots:get(playerId)
    local resultName = event.itemname
    GameRules:GetGameModeEntity():SetContextThink(
        DoUniqueString("EvoGemCombine_" .. tostring(playerId)),
        function()
            local hero = self:getValidHero(playerId)
            if not hero then
                return nil
            end
            local currentIndices = __TS__New(Set)
            local newestResult
            local highestIndex = -1
            do
                local slot = 0
                while slot <= 14 do
                    do
                        local item = hero:GetItemInSlot(slot)
                        if not item or item:IsNull() or not IsValidEntity(item) then
                            goto __continue75
                        end
                        local idx = item:entindex()
                        currentIndices:add(idx)
                        if item:GetAbilityName() == resultName and not EvoItemStateStore:isItemFortified(item) and idx > highestIndex then
                            highestIndex = idx
                            newestResult = item
                        end
                    end
                    ::__continue75::
                    slot = slot + 1
                end
            end
            local lostFortified = {}
            if prevSnapshot then
                for ____, ____value in __TS__Iterator(prevSnapshot:entries()) do
                    local entIdx = ____value[1]
                    local entry = ____value[2]
                    if not currentIndices:has(entIdx) then
                        lostFortified[#lostFortified + 1] = {
                            entindex = entIdx,
                            itemName = entry.itemName,
                            record = cloneRecord(nil, entry.record)
                        }
                    end
                end
            end
            if #lostFortified == 1 and newestResult then
                EvoItemStateStore:transferFortification(lostFortified[1].entindex, newestResult)
                lockFortifiedItem(nil, newestResult)
                self:syncFortifiedModifier(hero)
            elseif #lostFortified >= 2 and newestResult and not self.pendingConflicts:has(playerId) then
                self.pendingSockets:delete(playerId)
                self.pendingConflicts:set(
                    playerId,
                    {
                        kind = "post_combine",
                        resultItemName = resultName,
                        resultEntIndex = newestResult:entindex(),
                        fortifiedComponents = lostFortified,
                        componentEntIndices = {}
                    }
                )
            end
            self:updateHeroSnapshot(playerId, hero)
            self:pushNetTable(playerId)
            return nil
        end,
        0
    )
end
function GemFortificationManager.prototype.onResolveConflict(self, payload)
    if GameRules:State_Get() < 8 then
        return
    end
    local playerId = payload.PlayerID
    if not PlayerResource:IsValidPlayerID(playerId) then
        return
    end
    local chosenIndex = payload.chosen_index
    if chosenIndex ~= 0 and chosenIndex ~= 1 then
        return
    end
    local conflict = self.pendingConflicts:get(playerId)
    local hero = self:getValidHero(playerId)
    if not conflict or not hero or not hero:IsAlive() then
        return
    end
    local chosen = conflict.fortifiedComponents[chosenIndex + 1]
    if not chosen then
        return
    end
    if conflict.kind == "pre_combine" then
        local resolvedItems = {}
        local preferredSlot = -1
        for ____, compIdx in ipairs(conflict.componentEntIndices) do
            local item = asValidItem(
                nil,
                EntIndexToHScript(compIdx)
            )
            if not item or not self:isItemOnUnit(hero, item, 14) then
                for ____, fort in ipairs(conflict.fortifiedComponents) do
                    local fItem = asValidItem(
                        nil,
                        EntIndexToHScript(fort.entindex)
                    )
                    if fItem then
                        fItem:SetCombineLocked(false)
                    end
                end
                self.pendingConflicts:delete(playerId)
                self:updateHeroSnapshot(playerId, hero)
                self:pushNetTable(playerId)
                return
            end
            local slot = item:GetItemSlot()
            if preferredSlot == -1 or slot >= 0 and slot <= 5 and preferredSlot > 5 then
                preferredSlot = slot
            end
            resolvedItems[#resolvedItems + 1] = item
        end
        for ____, item in ipairs(resolvedItems) do
            hero:RemoveItem(item)
            if not item:IsNull() and IsValidEntity(item) then
                UTIL_Remove(item)
            end
        end
        for ____, fort in ipairs(conflict.fortifiedComponents) do
            EvoItemStateStore:clearFortification(fort.entindex)
        end
        local resultItem = hero:AddItemByName(conflict.resultItemName)
        if resultItem and not resultItem:IsNull() and IsValidEntity(resultItem) then
            local currentSlot = resultItem:GetItemSlot()
            if preferredSlot >= 0 and preferredSlot <= 14 and currentSlot >= 0 and currentSlot ~= preferredSlot then
                hero:SwapItems(currentSlot, preferredSlot)
            end
            EvoItemStateStore:fortifyItem(resultItem, chosen.record.bonuses, chosen.record.gemItemName, chosen.record.gemDisplayName)
            lockFortifiedItem(nil, resultItem)
        end
    else
        for ____, fort in ipairs(conflict.fortifiedComponents) do
            EvoItemStateStore:clearFortification(fort.entindex)
        end
        local ____temp_3
        if conflict.resultEntIndex ~= nil then
            ____temp_3 = asValidItem(
                nil,
                EntIndexToHScript(conflict.resultEntIndex)
            )
        else
            ____temp_3 = nil
        end
        local resItem = ____temp_3
        if resItem and self:isItemOnUnit(hero, resItem, 14) then
            EvoItemStateStore:fortifyItem(resItem, chosen.record.bonuses, chosen.record.gemItemName, chosen.record.gemDisplayName)
            lockFortifiedItem(nil, resItem)
        end
    end
    do
        local i = 0
        while i < #conflict.fortifiedComponents do
            if i ~= chosenIndex then
                self:ejectGemToHeroOrGround(hero, conflict.fortifiedComponents[i + 1].record.gemItemName)
            end
            i = i + 1
        end
    end
    self.pendingConflicts:delete(playerId)
    self:syncFortifiedModifier(hero)
    self:updateHeroSnapshot(playerId, hero)
    self:pushNetTable(playerId)
end
function GemFortificationManager.prototype.ejectGemToHeroOrGround(self, hero, gemItemName)
    local playerId = hero:GetPlayerOwnerID()
    local ____PlayerResource_IsValidPlayerID_result_4
    if PlayerResource:IsValidPlayerID(playerId) then
        ____PlayerResource_IsValidPlayerID_result_4 = PlayerResource:GetPlayer(playerId)
    else
        ____PlayerResource_IsValidPlayerID_result_4 = nil
    end
    local ownerPlayer = ____PlayerResource_IsValidPlayerID_result_4
    local gem = CreateItem(gemItemName, ownerPlayer, hero)
    if not gem or gem:IsNull() or not IsValidEntity(gem) then
        return
    end
    gem:SetPurchaseTime(0)
    local targetSlot
    do
        local slot = 6
        while slot <= 14 do
            local existing = hero:GetItemInSlot(slot)
            if not existing or existing:IsNull() or not IsValidEntity(existing) then
                targetSlot = slot
                break
            end
            slot = slot + 1
        end
    end
    if targetSlot ~= nil then
        hero:AddItem(gem)
        if not gem:IsNull() and IsValidEntity(gem) and gem:GetParent() == hero then
            local currentSlot = gem:GetItemSlot()
            if currentSlot >= 0 and currentSlot ~= targetSlot then
                hero:SwapItems(currentSlot, targetSlot)
            end
            return
        end
    end
    if not gem:IsNull() and IsValidEntity(gem) then
        local origin = hero:GetAbsOrigin()
        CreateItemOnPositionSync(origin, gem)
        gem:LaunchLoot(
            false,
            180,
            0.45,
            Vector(
                origin.x + RandomFloat(-80, 80),
                origin.y + RandomFloat(-80, 80),
                origin.z
            ),
            nil
        )
    end
end
function GemFortificationManager.prototype.onNpcSpawned(self, event)
    local unit = EntIndexToHScript(event.entindex)
    if not isValidUnit(nil, unit) or not unit:IsRealHero() or unit:IsIllusion() then
        return
    end
    local playerId = unit:GetPlayerOwnerID()
    if PlayerResource:IsValidPlayerID(playerId) then
        self:syncHeroState(playerId)
    end
end
function GemFortificationManager.prototype.syncHeroState(self, playerId)
    local hero = self:getValidHero(playerId)
    if not hero then
        return
    end
    self:syncFortifiedModifier(hero)
    self:updateHeroSnapshot(playerId, hero)
    self:pushNetTable(playerId)
end
function GemFortificationManager.prototype.onSnapshotTick(self)
    do
        local i = 0
        while i < DOTA_MAX_TEAM_PLAYERS do
            do
                local playerId = i
                local hero = self:getValidHero(playerId)
                if not hero then
                    goto __continue125
                end
                self:updateHeroSnapshot(playerId, hero)
                if self:collectFortifiedSlots(hero).sig ~= self.lastFortifiedSignatures:get(playerId) then
                    self:pushNetTable(playerId)
                end
            end
            ::__continue125::
            i = i + 1
        end
    end
end
function GemFortificationManager.prototype.updateHeroSnapshot(self, playerId, hero)
    local nextSnap = __TS__New(Map)
    do
        local slot = 0
        while slot <= 14 do
            do
                local item = hero:GetItemInSlot(slot)
                if not item or item:IsNull() or not IsValidEntity(item) then
                    goto __continue129
                end
                local record = EvoItemStateStore:getFortifiedRecord(item)
                if not record then
                    goto __continue129
                end
                nextSnap:set(
                    item:entindex(),
                    {
                        itemName = item:GetAbilityName(),
                        record = cloneRecord(nil, record)
                    }
                )
            end
            ::__continue129::
            slot = slot + 1
        end
    end
    self.snapshots:set(playerId, nextSnap)
end
function GemFortificationManager.prototype.collectFortifiedSlots(self, hero)
    local slots = {}
    local sigParts = {}
    if hero then
        do
            local slot = 0
            while slot <= 5 do
                do
                    local item = hero:GetItemInSlot(slot)
                    if not item or item:IsNull() or not IsValidEntity(item) then
                        goto __continue134
                    end
                    local record = EvoItemStateStore:getFortifiedRecord(item)
                    if not record then
                        goto __continue134
                    end
                    slots[tostring(slot)] = {gem_item = record.gemItemName, gem_name = record.gemDisplayName}
                    sigParts[#sigParts + 1] = (((tostring(slot) .. ":") .. tostring(item:entindex())) .. ":") .. record.gemItemName
                end
                ::__continue134::
                slot = slot + 1
            end
        end
    end
    return {
        slots = slots,
        sig = table.concat(sigParts, "|")
    }
end
function GemFortificationManager.prototype.syncFortifiedModifier(self, hero)
    local bonuses = EvoItemStateStore:getFortifiedBonuses(hero)
    if #__TS__ObjectKeys(bonuses) > 0 then
        local existing = hero:FindModifierByName("modifier_evo_fortified_bonus")
        if existing and not existing:IsNull() then
            existing:ForceRefresh()
        else
            hero:AddNewModifier(hero, nil, "modifier_evo_fortified_bonus", {})
        end
    else
        hero:RemoveModifierByName("modifier_evo_fortified_bonus")
    end
end
function GemFortificationManager.prototype.isItemOnUnit(self, unit, targetItem, maxSlot)
    local targetIdx = targetItem:entindex()
    do
        local slot = 0
        while slot <= maxSlot do
            local item = unit:GetItemInSlot(slot)
            if item and not item:IsNull() and IsValidEntity(item) and item:entindex() == targetIdx then
                return true
            end
            slot = slot + 1
        end
    end
    return false
end
function GemFortificationManager.prototype.pushNetTable(self, playerId)
    local hero = self:getValidHero(playerId)
    local ____temp_5 = self:collectFortifiedSlots(hero)
    local fortifiedSlots = ____temp_5.slots
    local sig = ____temp_5.sig
    self.lastFortifiedSignatures:set(playerId, sig)
    local conflict = self.pendingConflicts:get(playerId)
    if conflict then
        local options = {}
        local count = math.min(2, #conflict.fortifiedComponents)
        do
            local i = 0
            while i < count do
                local comp = conflict.fortifiedComponents[i + 1]
                options[tostring(i)] = {
                    entindex = comp.entindex,
                    item_name = comp.itemName,
                    gem_item = comp.record.gemItemName,
                    gem_name = comp.record.gemDisplayName,
                    bonuses = __TS__ObjectAssign({}, comp.record.bonuses)
                }
                i = i + 1
            end
        end
        CustomNetTables:SetTableValue(
            "gem_ui",
            tostring(playerId),
            {mode = "conflict", conflict_data = {result_item = conflict.resultItemName, options = options}, fortified_slots = fortifiedSlots}
        )
        return
    end
    local socket = self.pendingSockets:get(playerId)
    if socket and hero then
        local validGem = asValidItem(
            nil,
            EntIndexToHScript(socket.gemEntIndex)
        )
        local candidatesMap = {}
        local idx = 0
        if validGem then
            do
                local slot = 0
                while slot <= 5 do
                    do
                        local item = hero:GetItemInSlot(slot)
                        if not isFortifiableCandidate(nil, item, validGem) then
                            goto __continue150
                        end
                        candidatesMap[tostring(idx)] = {
                            entindex = item:entindex(),
                            item_name = item:GetAbilityName(),
                            slot = slot
                        }
                        idx = idx + 1
                    end
                    ::__continue150::
                    slot = slot + 1
                end
            end
        end
        if idx > 0 then
            CustomNetTables:SetTableValue(
                "gem_ui",
                tostring(playerId),
                {mode = "socket", socket_data = {gem_item = socket.gemName, gem_name = socket.gemDisplayName, candidates = candidatesMap}, fortified_slots = fortifiedSlots}
            )
            return
        end
        self.pendingSockets:delete(playerId)
    end
    CustomNetTables:SetTableValue(
        "gem_ui",
        tostring(playerId),
        {mode = "none", fortified_slots = fortifiedSlots}
    )
end
return ____exports
