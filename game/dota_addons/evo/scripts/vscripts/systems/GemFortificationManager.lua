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
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["14"] = 2,["15"] = 2,["16"] = 3,["17"] = 3,["18"] = 4,["19"] = 4,["20"] = 4,["21"] = 4,["22"] = 4,["23"] = 4,["24"] = 4,["25"] = 5,["26"] = 5,["27"] = 5,["28"] = 15,["29"] = 16,["30"] = 16,["33"] = 17,["34"] = 17,["35"] = 17,["36"] = 15,["37"] = 20,["38"] = 21,["39"] = 21,["40"] = 21,["41"] = 21,["42"] = 21,["43"] = 20,["44"] = 24,["45"] = 24,["46"] = 24,["47"] = 30,["48"] = 30,["49"] = 25,["50"] = 26,["51"] = 27,["52"] = 28,["53"] = 30,["54"] = 32,["55"] = 33,["56"] = 33,["57"] = 33,["58"] = 33,["59"] = 34,["60"] = 34,["61"] = 34,["62"] = 34,["63"] = 35,["64"] = 35,["65"] = 35,["66"] = 35,["67"] = 35,["68"] = 36,["69"] = 36,["70"] = 36,["71"] = 36,["72"] = 36,["73"] = 37,["74"] = 37,["75"] = 37,["76"] = 37,["77"] = 37,["78"] = 37,["79"] = 37,["80"] = 37,["81"] = 39,["82"] = 39,["83"] = 39,["84"] = 39,["85"] = 40,["86"] = 40,["87"] = 40,["88"] = 40,["89"] = 41,["90"] = 41,["91"] = 41,["92"] = 41,["93"] = 43,["94"] = 43,["95"] = 43,["96"] = 44,["97"] = 45,["98"] = 43,["99"] = 43,["100"] = 43,["101"] = 32,["102"] = 49,["103"] = 50,["104"] = 50,["106"] = 51,["107"] = 52,["108"] = 52,["110"] = 53,["111"] = 49,["112"] = 56,["113"] = 57,["114"] = 58,["117"] = 59,["118"] = 60,["119"] = 60,["120"] = 60,["121"] = 60,["122"] = 61,["123"] = 61,["126"] = 63,["127"] = 56,["128"] = 66,["129"] = 67,["130"] = 68,["133"] = 71,["134"] = 72,["135"] = 73,["138"] = 76,["139"] = 77,["140"] = 78,["143"] = 81,["144"] = 82,["145"] = 83,["148"] = 86,["149"] = 86,["150"] = 86,["151"] = 86,["152"] = 86,["153"] = 86,["154"] = 86,["155"] = 86,["156"] = 87,["157"] = 66,["158"] = 90,["159"] = 91,["162"] = 92,["163"] = 93,["166"] = 94,["167"] = 95,["168"] = 96,["169"] = 96,["170"] = 96,["171"] = 96,["172"] = 97,["173"] = 98,["174"] = 99,["175"] = 99,["176"] = 99,["177"] = 99,["178"] = 99,["179"] = 99,["181"] = 99,["183"] = 99,["184"] = 102,["185"] = 105,["186"] = 105,["187"] = 105,["188"] = 105,["189"] = 105,["190"] = 105,["191"] = 107,["192"] = 108,["195"] = 111,["196"] = 112,["197"] = 113,["198"] = 90,["199"] = 116,["200"] = 117,["203"] = 118,["204"] = 119,["207"] = 120,["208"] = 121,["209"] = 116,["210"] = 124,["211"] = 125,["212"] = 126,["213"] = 126,["215"] = 127,["216"] = 128,["217"] = 128,["219"] = 130,["220"] = 131,["221"] = 131,["223"] = 133,["224"] = 133,["225"] = 133,["226"] = 133,["227"] = 134,["228"] = 134,["230"] = 135,["231"] = 135,["233"] = 136,["234"] = 136,["236"] = 138,["237"] = 139,["239"] = 140,["240"] = 140,["242"] = 141,["243"] = 142,["244"] = 142,["246"] = 143,["247"] = 144,["248"] = 145,["249"] = 146,["253"] = 140,["256"] = 149,["257"] = 149,["259"] = 151,["260"] = 152,["261"] = 152,["263"] = 154,["264"] = 155,["265"] = 155,["266"] = 155,["267"] = 155,["268"] = 156,["269"] = 156,["272"] = 158,["273"] = 158,["275"] = 160,["276"] = 161,["277"] = 161,["278"] = 161,["279"] = 161,["280"] = 161,["281"] = 164,["282"] = 164,["283"] = 164,["284"] = 161,["285"] = 161,["286"] = 161,["287"] = 161,["288"] = 167,["289"] = 168,["290"] = 124,["291"] = 171,["292"] = 175,["293"] = 176,["294"] = 178,["296"] = 179,["297"] = 180,["298"] = 180,["300"] = 181,["301"] = 181,["303"] = 183,["304"] = 184,["305"] = 185,["306"] = 186,["307"] = 188,["308"] = 189,["309"] = 190,["310"] = 191,["311"] = 192,["313"] = 194,["314"] = 194,["315"] = 194,["316"] = 194,["317"] = 194,["318"] = 194,["319"] = 194,["320"] = 195,["321"] = 195,["322"] = 195,["323"] = 195,["324"] = 195,["325"] = 195,["326"] = 196,["327"] = 196,["330"] = 198,["331"] = 199,["334"] = 202,["335"] = 203,["337"] = 205,["338"] = 205,["340"] = 207,["341"] = 208,["342"] = 209,["343"] = 210,["344"] = 210,["345"] = 210,["346"] = 210,["347"] = 210,["348"] = 210,["351"] = 212,["352"] = 212,["357"] = 214,["358"] = 171,["359"] = 217,["360"] = 224,["362"] = 225,["363"] = 226,["364"] = 226,["366"] = 227,["367"] = 227,["369"] = 228,["373"] = 230,["374"] = 217,["375"] = 233,["376"] = 234,["377"] = 235,["380"] = 236,["381"] = 237,["382"] = 239,["383"] = 239,["384"] = 239,["385"] = 240,["386"] = 241,["387"] = 241,["389"] = 243,["390"] = 244,["391"] = 245,["393"] = 246,["394"] = 246,["396"] = 247,["397"] = 248,["398"] = 248,["400"] = 249,["401"] = 250,["402"] = 251,["403"] = 252,["404"] = 253,["408"] = 246,["411"] = 257,["412"] = 258,["413"] = 259,["414"] = 259,["415"] = 259,["416"] = 260,["417"] = 261,["418"] = 261,["419"] = 261,["420"] = 261,["421"] = 261,["425"] = 266,["426"] = 267,["427"] = 268,["428"] = 269,["429"] = 270,["430"] = 271,["431"] = 272,["432"] = 272,["433"] = 272,["434"] = 272,["435"] = 272,["436"] = 272,["437"] = 272,["438"] = 272,["439"] = 272,["440"] = 272,["442"] = 274,["443"] = 275,["444"] = 276,["445"] = 239,["446"] = 239,["447"] = 239,["448"] = 233,["449"] = 280,["450"] = 281,["453"] = 282,["454"] = 283,["457"] = 284,["458"] = 285,["461"] = 287,["462"] = 288,["463"] = 289,["466"] = 290,["467"] = 291,["470"] = 293,["471"] = 294,["472"] = 295,["473"] = 296,["474"] = 297,["475"] = 297,["476"] = 297,["477"] = 297,["478"] = 298,["479"] = 299,["480"] = 300,["481"] = 300,["482"] = 300,["483"] = 300,["484"] = 301,["485"] = 301,["488"] = 303,["489"] = 304,["490"] = 305,["493"] = 308,["494"] = 309,["495"] = 309,["497"] = 310,["499"] = 312,["500"] = 313,["501"] = 314,["502"] = 314,["505"] = 316,["506"] = 316,["508"] = 317,["509"] = 318,["510"] = 319,["511"] = 320,["512"] = 321,["514"] = 323,["515"] = 324,["518"] = 327,["519"] = 327,["521"] = 328,["522"] = 328,["523"] = 328,["524"] = 328,["525"] = 328,["526"] = 328,["528"] = 328,["530"] = 328,["531"] = 329,["532"] = 330,["533"] = 331,["537"] = 335,["538"] = 335,["539"] = 336,["540"] = 336,["542"] = 335,["545"] = 339,["546"] = 340,["547"] = 341,["548"] = 342,["549"] = 280,["550"] = 345,["551"] = 346,["552"] = 347,["553"] = 347,["554"] = 347,["556"] = 347,["558"] = 347,["559"] = 348,["560"] = 349,["563"] = 350,["564"] = 352,["566"] = 353,["567"] = 353,["568"] = 354,["569"] = 355,["570"] = 356,["573"] = 353,["576"] = 360,["577"] = 361,["578"] = 362,["579"] = 363,["580"] = 364,["581"] = 364,["586"] = 368,["587"] = 369,["588"] = 370,["589"] = 371,["590"] = 371,["591"] = 371,["592"] = 371,["593"] = 371,["594"] = 371,["595"] = 371,["596"] = 371,["597"] = 371,["598"] = 371,["599"] = 371,["601"] = 345,["602"] = 375,["603"] = 376,["604"] = 377,["607"] = 378,["608"] = 379,["609"] = 379,["611"] = 375,["612"] = 382,["613"] = 383,["614"] = 384,["617"] = 385,["618"] = 386,["619"] = 387,["620"] = 382,["621"] = 390,["623"] = 391,["624"] = 391,["626"] = 392,["627"] = 393,["628"] = 394,["629"] = 394,["631"] = 395,["632"] = 396,["633"] = 396,["637"] = 391,["640"] = 390,["641"] = 400,["642"] = 401,["644"] = 402,["645"] = 402,["647"] = 403,["648"] = 404,["649"] = 404,["651"] = 405,["652"] = 406,["653"] = 406,["655"] = 407,["656"] = 407,["657"] = 407,["658"] = 407,["659"] = 407,["660"] = 407,["661"] = 407,["664"] = 402,["667"] = 409,["668"] = 400,["669"] = 412,["670"] = 413,["671"] = 414,["672"] = 415,["674"] = 416,["675"] = 416,["677"] = 417,["678"] = 418,["679"] = 418,["681"] = 419,["682"] = 420,["683"] = 420,["685"] = 421,["686"] = 422,["689"] = 416,["693"] = 425,["694"] = 425,["695"] = 425,["696"] = 425,["697"] = 412,["698"] = 428,["699"] = 429,["700"] = 430,["701"] = 431,["702"] = 432,["703"] = 432,["705"] = 433,["708"] = 435,["710"] = 428,["711"] = 439,["712"] = 440,["714"] = 441,["715"] = 441,["716"] = 442,["717"] = 443,["718"] = 443,["720"] = 441,["723"] = 445,["724"] = 439,["725"] = 448,["726"] = 449,["727"] = 450,["728"] = 450,["729"] = 450,["730"] = 451,["731"] = 453,["732"] = 454,["733"] = 455,["734"] = 456,["736"] = 457,["737"] = 457,["738"] = 458,["739"] = 459,["740"] = 459,["741"] = 459,["742"] = 459,["743"] = 459,["744"] = 459,["745"] = 459,["746"] = 457,["749"] = 461,["750"] = 461,["751"] = 461,["752"] = 461,["753"] = 461,["756"] = 465,["757"] = 466,["758"] = 467,["759"] = 467,["760"] = 467,["761"] = 467,["762"] = 468,["763"] = 469,["764"] = 470,["766"] = 471,["767"] = 471,["769"] = 472,["770"] = 473,["771"] = 473,["773"] = 474,["774"] = 474,["775"] = 474,["776"] = 474,["777"] = 474,["778"] = 475,["781"] = 471,["785"] = 478,["786"] = 479,["787"] = 479,["788"] = 479,["789"] = 479,["790"] = 479,["793"] = 482,["795"] = 485,["796"] = 485,["797"] = 485,["798"] = 485,["799"] = 485,["800"] = 448});
local ____exports = {}
local ____OrderFilterManager = require("systems.OrderFilterManager")
local isShardBlockedForHero = ____OrderFilterManager.isShardBlockedForHero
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
    if not addedItem then
        return true
    end
    if isShardBlockedForHero(nil, parent, addedItem) then
        return false
    end
    if addedItem:IsCombineLocked() then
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
                    goto __continue42
                end
                local idx = item:entindex()
                if not seen:has(idx) then
                    seen:add(idx)
                    unlockedPool[#unlockedPool + 1] = item
                end
            end
            ::__continue42::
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
                goto __continue53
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
                goto __continue53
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
        ::__continue53::
    end
    return nil
end
function GemFortificationManager.prototype.pickRecipeCandidate(self, pool, usedIndices, reqName, excludeIdx, preferFortified)
    for ____, candidate in ipairs(pool) do
        do
            local cIdx = candidate:entindex()
            if usedIndices:has(cIdx) or cIdx == excludeIdx or candidate:GetAbilityName() ~= reqName then
                goto __continue69
            end
            if preferFortified and not EvoItemStateStore:getFortifiedRecord(candidate) then
                goto __continue69
            end
            return candidate
        end
        ::__continue69::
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
                            goto __continue77
                        end
                        local idx = item:entindex()
                        currentIndices:add(idx)
                        if item:GetAbilityName() == resultName and not EvoItemStateStore:isItemFortified(item) and idx > highestIndex then
                            highestIndex = idx
                            newestResult = item
                        end
                    end
                    ::__continue77::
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
                    goto __continue127
                end
                self:updateHeroSnapshot(playerId, hero)
                if self:collectFortifiedSlots(hero).sig ~= self.lastFortifiedSignatures:get(playerId) then
                    self:pushNetTable(playerId)
                end
            end
            ::__continue127::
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
                    goto __continue131
                end
                local record = EvoItemStateStore:getFortifiedRecord(item)
                if not record then
                    goto __continue131
                end
                nextSnap:set(
                    item:entindex(),
                    {
                        itemName = item:GetAbilityName(),
                        record = cloneRecord(nil, record)
                    }
                )
            end
            ::__continue131::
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
                        goto __continue136
                    end
                    local record = EvoItemStateStore:getFortifiedRecord(item)
                    if not record then
                        goto __continue136
                    end
                    slots[tostring(slot)] = {gem_item = record.gemItemName, gem_name = record.gemDisplayName}
                    sigParts[#sigParts + 1] = (((tostring(slot) .. ":") .. tostring(item:entindex())) .. ":") .. record.gemItemName
                end
                ::__continue136::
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
                            goto __continue152
                        end
                        candidatesMap[tostring(idx)] = {
                            entindex = item:entindex(),
                            item_name = item:GetAbilityName(),
                            slot = slot
                        }
                        idx = idx + 1
                    end
                    ::__continue152::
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
