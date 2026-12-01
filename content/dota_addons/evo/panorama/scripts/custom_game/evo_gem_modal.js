"use strict";
(() => {
    const backdrop = $("#EvoGemBackdrop");
    const headerTitle = $("#EvoGemHeaderTitle");
    const subtitle = $("#EvoGemSubtitle");
    const socketIcon = $("#EvoGemSocketIcon");
    const socketName = $("#EvoGemSocketName");
    const candidateGrid = $("#EvoGemCandidateGrid");
    const cancelBtn = $("#EvoGemCancelBtn");
    const resultIcon = $("#EvoGemResultIcon");
    const resultName = $("#EvoGemResultName");
    const conflictCards = $("#EvoGemConflictCards");
    let latestFortifiedSlots = {};
    let retryScheduled = false;
    function getHudRoot() {
        let root = $.GetContextPanel();
        while (root && root.GetParent()) {
            root = root.GetParent();
        }
        return root;
    }
    function localizeItemName(itemName, fallback) {
        if (!itemName)
            return fallback !== null && fallback !== void 0 ? fallback : "";
        const tokenUpper = `#DOTA_Tooltip_Ability_${itemName}`;
        const locUpper = $.Localize(tokenUpper);
        if (locUpper && locUpper !== tokenUpper)
            return locUpper;
        const tokenLower = `#DOTA_Tooltip_ability_${itemName}`;
        const locLower = $.Localize(tokenLower);
        if (locLower && locLower !== tokenLower)
            return locLower;
        return fallback !== null && fallback !== void 0 ? fallback : itemName;
    }
    function localizeStatLabel(statKey) {
        const token = `#evo_gem_stat_${statKey}`;
        const loc = $.Localize(token);
        return loc && loc !== token ? loc : statKey;
    }
    function formatStatValue(statKey, val) {
        const suffix = statKey === "bonus_spell_amp" ? "%" : "";
        return `+${Math.round(val)}${suffix}`;
    }
    function sendCancelSocket() {
        GameEvents.SendCustomGameEventToServer("evo_gem_cancel_modal", {});
    }
    function sendConfirmSocket(entindex) {
        GameEvents.SendCustomGameEventToServer("evo_gem_confirm_socket", {
            target_entindex: entindex,
        });
    }
    function sendResolveConflict(index) {
        GameEvents.SendCustomGameEventToServer("evo_gem_resolve_conflict", {
            chosen_index: index,
        });
    }
    function renderSocketMode(payload) {
        var _a;
        const data = payload.socket_data;
        if (!data)
            return;
        if (headerTitle && headerTitle.IsValid()) {
            headerTitle.text = $.Localize("#evo_gem_socket_title");
        }
        if (subtitle && subtitle.IsValid()) {
            subtitle.text = $.Localize("#evo_gem_socket_subtitle");
        }
        if (socketIcon && socketIcon.IsValid()) {
            socketIcon.itemname = data.gem_item;
        }
        if (socketName && socketName.IsValid()) {
            socketName.text = localizeItemName(data.gem_item, data.gem_name);
        }
        if (!candidateGrid || !candidateGrid.IsValid())
            return;
        candidateGrid.RemoveAndDeleteChildren();
        const entries = [];
        const candidates = (_a = data.candidates) !== null && _a !== void 0 ? _a : {};
        for (const key in candidates) {
            const entry = candidates[key];
            if (entry) {
                entries.push(entry);
            }
        }
        entries.sort((a, b) => a.slot - b.slot);
        for (const entry of entries) {
            const btn = $.CreatePanel("Button", candidateGrid, "");
            btn.AddClass("EvoGemCandidateBtn");
            const img = $.CreatePanel("DOTAItemImage", btn, "");
            img.AddClass("EvoGemCandidateIcon");
            img.hittest = false;
            img.itemname = entry.item_name;
            const lbl = $.CreatePanel("Label", btn, "");
            lbl.AddClass("EvoGemCandidateName");
            lbl.hittest = false;
            lbl.text = localizeItemName(entry.item_name);
            btn.SetPanelEvent("onactivate", () => {
                sendConfirmSocket(entry.entindex);
            });
        }
    }
    function buildConflictCard(opt, index) {
        var _a;
        if (!conflictCards || !conflictCards.IsValid())
            return;
        const card = $.CreatePanel("Button", conflictCards, "");
        card.AddClass("EvoGemConflictCard");
        const itemRow = $.CreatePanel("Panel", card, "");
        itemRow.AddClass("EvoGemConflictItemRow");
        itemRow.hittest = false;
        const compImg = $.CreatePanel("DOTAItemImage", itemRow, "");
        compImg.AddClass("EvoGemConflictCompIcon");
        compImg.hittest = false;
        compImg.itemname = opt.item_name;
        const compLbl = $.CreatePanel("Label", itemRow, "");
        compLbl.AddClass("EvoGemConflictCompName");
        compLbl.hittest = false;
        compLbl.text = localizeItemName(opt.item_name);
        const gemRow = $.CreatePanel("Panel", card, "");
        gemRow.AddClass("EvoGemConflictGemRow");
        gemRow.hittest = false;
        const gemImg = $.CreatePanel("DOTAItemImage", gemRow, "");
        gemImg.AddClass("EvoGemConflictGemIcon");
        gemImg.hittest = false;
        gemImg.itemname = opt.gem_item;
        const gemLbl = $.CreatePanel("Label", gemRow, "");
        gemLbl.AddClass("EvoGemConflictGemName");
        gemLbl.hittest = false;
        gemLbl.text = localizeItemName(opt.gem_item, opt.gem_name);
        const statList = $.CreatePanel("Panel", card, "");
        statList.AddClass("EvoGemStatList");
        statList.hittest = false;
        const bonuses = (_a = opt.bonuses) !== null && _a !== void 0 ? _a : {};
        for (const statKey in bonuses) {
            const val = bonuses[statKey];
            if (!val)
                continue;
            const row = $.CreatePanel("Panel", statList, "");
            row.AddClass("EvoGemStatRow");
            row.hittest = false;
            const valLbl = $.CreatePanel("Label", row, "");
            valLbl.AddClass("EvoGemStatValue");
            valLbl.hittest = false;
            valLbl.text = formatStatValue(statKey, val);
            const nameLbl = $.CreatePanel("Label", row, "");
            nameLbl.AddClass("EvoGemStatLabel");
            nameLbl.hittest = false;
            nameLbl.text = localizeStatLabel(statKey);
        }
        const keepBtn = $.CreatePanel("Button", card, "");
        keepBtn.AddClass("EvoGemKeepBtn");
        const keepLbl = $.CreatePanel("Label", keepBtn, "");
        keepLbl.AddClass("EvoGemKeepBtnLabel");
        keepLbl.hittest = false;
        keepLbl.text = $.Localize("#evo_gem_keep_btn");
        const onChoose = () => {
            sendResolveConflict(index);
        };
        card.SetPanelEvent("onactivate", onChoose);
        keepBtn.SetPanelEvent("onactivate", onChoose);
    }
    function renderConflictMode(payload) {
        var _a;
        const data = payload.conflict_data;
        if (!data)
            return;
        if (headerTitle && headerTitle.IsValid()) {
            headerTitle.text = $.Localize("#evo_gem_conflict_title");
        }
        if (subtitle && subtitle.IsValid()) {
            subtitle.text = $.Localize("#evo_gem_conflict_subtitle");
        }
        if (resultIcon && resultIcon.IsValid()) {
            resultIcon.itemname = data.result_item;
        }
        if (resultName && resultName.IsValid()) {
            resultName.text = localizeItemName(data.result_item);
        }
        if (!conflictCards || !conflictCards.IsValid())
            return;
        conflictCards.RemoveAndDeleteChildren();
        const options = (_a = data.options) !== null && _a !== void 0 ? _a : {};
        for (const idx of [0, 1]) {
            const opt = options[String(idx)];
            if (opt) {
                buildConflictCard(opt, idx);
            }
        }
    }
    function ensureSlotBadge(slotPanel) {
        let wrap = slotPanel.FindChild("EvoGemSlotBadgeWrap");
        if (!wrap || !wrap.IsValid()) {
            wrap = $.CreatePanel("Panel", slotPanel, "EvoGemSlotBadgeWrap");
            wrap.hittest = false;
            wrap.hittestchildren = false;
            wrap.style.width = "16px";
            wrap.style.height = "16px";
            wrap.style.horizontalAlign = "right";
            wrap.style.verticalAlign = "top";
            wrap.style.marginTop = "2px";
            wrap.style.marginRight = "2px";
            wrap.style.borderRadius = "3px";
            wrap.style.border = "1px solid #d8ae53ee";
            wrap.style.backgroundColor = "#0a0e14ee";
            wrap.style.boxShadow = "#000000dd 0px 1px 4px 0px";
            wrap.style.overflow = "clip";
            wrap.style.zIndex = 10;
            wrap.visible = false;
        }
        let img = wrap.FindChild("EvoGemSlotBadgeImg");
        if (!img || !img.IsValid()) {
            img = $.CreatePanel("DOTAItemImage", wrap, "EvoGemSlotBadgeImg");
            img.hittest = false;
            img.style.width = "100%";
            img.style.height = "100%";
        }
        return { wrap, img };
    }
    function updateInventoryBadges() {
        const root = getHudRoot();
        let missingSlots = false;
        if (!root || !root.IsValid()) {
            missingSlots = true;
        }
        else {
            for (let slot = 0; slot <= 5; slot++) {
                const slotPanel = root.FindChildTraverse(`inventory_slot_${slot}`);
                if (!slotPanel || !slotPanel.IsValid()) {
                    missingSlots = true;
                    continue;
                }
                const { wrap, img } = ensureSlotBadge(slotPanel);
                const badge = latestFortifiedSlots[String(slot)];
                if (badge && badge.gem_item) {
                    img.itemname = badge.gem_item;
                    wrap.visible = true;
                }
                else {
                    img.itemname = "";
                    wrap.visible = false;
                }
            }
        }
        if (missingSlots && !retryScheduled) {
            retryScheduled = true;
            $.Schedule(0.5, () => {
                retryScheduled = false;
                updateInventoryBadges();
            });
        }
    }
    function applyState(payload) {
        var _a, _b;
        latestFortifiedSlots = (_a = payload === null || payload === void 0 ? void 0 : payload.fortified_slots) !== null && _a !== void 0 ? _a : {};
        updateInventoryBadges();
        const mode = (_b = payload === null || payload === void 0 ? void 0 : payload.mode) !== null && _b !== void 0 ? _b : "none";
        if (!backdrop || !backdrop.IsValid())
            return;
        backdrop.SetHasClass("ModeSocket", mode === "socket");
        backdrop.SetHasClass("ModeConflict", mode === "conflict");
        backdrop.SetHasClass("Visible", mode === "socket" || mode === "conflict");
        if (mode === "socket" && payload) {
            renderSocketMode(payload);
        }
        else if (mode === "conflict" && payload) {
            renderConflictMode(payload);
        }
    }
    if (cancelBtn && cancelBtn.IsValid()) {
        cancelBtn.SetPanelEvent("onactivate", sendCancelSocket);
    }
    const localKey = String(Players.GetLocalPlayer());
    CustomNetTables.SubscribeNetTableListener("gem_ui", (_table, key, data) => {
        if (key === localKey) {
            applyState(data);
        }
    });
    applyState(CustomNetTables.GetTableValue("gem_ui", localKey));
})();
