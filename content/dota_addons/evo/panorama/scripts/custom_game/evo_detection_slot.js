"use strict";
(() => {
    const anchor = $("#EvoDetectionAnchor");
    const slotBtn = $("#EvoDetectionSlotBtn");
    const itemImg = $("#EvoDetectionItemImg");
    const cdOverlay = $("#EvoDetectionCooldownOverlay");
    const cdLabel = $("#EvoDetectionCooldownLabel");
    const chargeLabel = $("#EvoDetectionChargeLabel");
    const keyBtn = $("#EvoDetectionKeyBtn");
    const keyLabel = $("#EvoDetectionKeyLabel");
    const upgradeBtn = $("#EvoDetectionUpgradeBtn");
    const rebindPopup = $("#EvoDetectionRebindPopup");
    const rebindClose = $("#EvoDetectionRebindClose");
    const presetGrid = $("#EvoDetectionPresetGrid");
    const customInput = $("#EvoDetectionCustomKeyInput");
    const customApply = $("#EvoDetectionCustomKeyApply");
    const PRESET_KEYS = [
        "N", "T", "G", "V", "B", "C",
        "X", "Z", "F", "H", "J", "K",
        "4", "5", "6", "SPACE", "MOUSE4", "MOUSE5",
    ];
    const SPECIAL_KEYS = new Set([
        "SPACE", "TAB", "CAPSLOCK", "MOUSE4", "MOUSE5", "BACKSPACE",
        "MINUS", "EQUAL", "LBRACKET", "RBRACKET", "SEMICOLON",
        "APOSTROPHE", "COMMA", "PERIOD", "SLASH", "BACKQUOTE",
    ]);
    const registeredCommandKeys = new Set();
    const presetButtons = new Map();
    const PERMANENT_UPGRADE_COST = 6000;
    let activeHotkey = "N";
    let currentItemType = "NONE";
    let isPermanent = false;
    let cooldownEnd = 0;
    let isHoveredSlot = false;
    let isRebindOpen = false;
    let positionedKey = "";
    function getHudRoot() {
        let cur = $.GetContextPanel();
        while (cur && cur.GetParent()) {
            cur = cur.GetParent();
        }
        return cur;
    }
    function hasValidSize(panel) {
        return (panel !== null &&
            panel.IsValid() &&
            panel.IsSizeValid() &&
            panel.actuallayoutwidth > 8 &&
            panel.actuallayoutheight > 8);
    }
    function isAllowedKeyName(key) {
        if (key.length === 1) {
            const code = key.charCodeAt(0);
            const isUpperAlpha = code >= 65 && code <= 90;
            const isDigit = code >= 48 && code <= 57;
            return isUpperAlpha || isDigit;
        }
        if (key.startsWith("F") && key.length >= 2 && key.length <= 3) {
            const num = Number(key.slice(1));
            if (num >= 1 && num <= 12)
                return true;
        }
        return SPECIAL_KEYS.has(key);
    }
    function formatKeyBadge(key) {
        if (key === "SPACE")
            return "SPC";
        if (key === "MOUSE4")
            return "M4";
        if (key === "MOUSE5")
            return "M5";
        if (key === "CAPSLOCK")
            return "CAPS";
        if (key === "BACKSPACE")
            return "BS";
        return key;
    }
    function updatePresetSelection() {
        presetButtons.forEach((btn, k) => {
            if (btn.IsValid()) {
                btn.SetHasClass("Selected", k === activeHotkey);
            }
        });
    }
    function bindHotkey(rawKey) {
        const key = rawKey.trim().toUpperCase();
        if (!isAllowedKeyName(key))
            return false;
        activeHotkey = key;
        if (keyLabel && keyLabel.IsValid()) {
            keyLabel.text = formatKeyBadge(key);
        }
        if (!registeredCommandKeys.has(key)) {
            registeredCommandKeys.add(key);
            const cmdName = `EvoDetectUse_${key}`;
            Game.CreateCustomKeyBind(key, cmdName);
            Game.AddCommand(cmdName, () => {
                if (activeHotkey === key) {
                    triggerUse(true);
                }
            }, "", 0);
        }
        updatePresetSelection();
        if (isHoveredSlot) {
            showSlotTooltip();
        }
        return true;
    }
    function triggerUse(fromHotkey) {
        if (currentItemType === "NONE")
            return;
        if (currentItemType === "item_gem" && fromHotkey) {
            const cursor = GameUI.GetCursorPosition();
            const world = Game.ScreenXYToWorld(cursor[0], cursor[1]);
            GameEvents.SendCustomGameEventToServer("evo_detection_slot_use", {
                has_target: 1,
                target_x: world[0],
                target_y: world[1],
                target_z: world[2],
            });
            return;
        }
        GameEvents.SendCustomGameEventToServer("evo_detection_slot_use", {
            has_target: 0,
        });
    }
    function showSlotTooltip() {
        if (!slotBtn || !slotBtn.IsValid())
            return;
        const title = $.Localize("#evo_detection_slot_title");
        let body = $.Localize("#evo_detection_slot_empty_desc").replace("{key}", activeHotkey);
        if (currentItemType === "item_gem") {
            const locKey = isPermanent
                ? "#evo_detection_slot_gem_permanent_desc"
                : "#evo_detection_slot_gem_desc";
            body = $.Localize(locKey).replace("{key}", activeHotkey);
        }
        $.DispatchEvent("DOTAShowTitleTextTooltip", slotBtn, title, body);
    }
    function updateUpgradeAffordability() {
        if (!upgradeBtn || !upgradeBtn.IsValid())
            return;
        const canShow = currentItemType === "item_gem" && !isPermanent;
        upgradeBtn.SetHasClass("Visible", canShow);
        if (!canShow) {
            upgradeBtn.SetHasClass("Affordable", false);
            return;
        }
        const gold = Players.GetGold(Players.GetLocalPlayer());
        upgradeBtn.SetHasClass("Affordable", gold >= PERMANENT_UPGRADE_COST);
    }
    function setRebindVisible(visible) {
        isRebindOpen = visible;
        if (rebindPopup && rebindPopup.IsValid()) {
            rebindPopup.SetHasClass("Visible", isRebindOpen);
        }
        if (isRebindOpen && customInput && customInput.IsValid()) {
            customInput.text = activeHotkey;
        }
    }
    function buildPresetGrid() {
        if (!presetGrid || !presetGrid.IsValid())
            return;
        presetGrid.RemoveAndDeleteChildren();
        presetButtons.clear();
        for (const k of PRESET_KEYS) {
            const btn = $.CreatePanel("Button", presetGrid, "");
            btn.AddClass("EvoDetectionPresetKeyBtn");
            if (k.length >= 5) {
                btn.AddClass("Wide");
            }
            const lbl = $.CreatePanel("Label", btn, "");
            lbl.AddClass("EvoDetectionPresetKeyLabel");
            lbl.text = k;
            btn.SetPanelEvent("onactivate", () => {
                if (bindHotkey(k)) {
                    setRebindVisible(false);
                }
            });
            presetButtons.set(k, btn);
        }
        updatePresetSelection();
    }
    function applyState(payload) {
        var _a, _b;
        currentItemType = (_a = payload === null || payload === void 0 ? void 0 : payload.item_type) !== null && _a !== void 0 ? _a : "NONE";
        isPermanent = (payload === null || payload === void 0 ? void 0 : payload.is_permanent) === true || (payload === null || payload === void 0 ? void 0 : payload.is_permanent) === 1;
        cooldownEnd = (_b = payload === null || payload === void 0 ? void 0 : payload.cooldown_end) !== null && _b !== void 0 ? _b : 0;
        const hasGem = currentItemType === "item_gem";
        if (slotBtn && slotBtn.IsValid()) {
            slotBtn.SetHasClass("Empty", !hasGem);
            slotBtn.SetHasClass("HasItem", hasGem);
            slotBtn.SetHasClass("HasGem", hasGem);
            slotBtn.SetHasClass("Permanent", hasGem && isPermanent);
        }
        if (itemImg && itemImg.IsValid()) {
            itemImg.itemname = hasGem ? "item_gem" : "";
        }
        if (chargeLabel && chargeLabel.IsValid()) {
            chargeLabel.SetHasClass("Visible", false);
            chargeLabel.text = "";
        }
        updateUpgradeAffordability();
        updateCooldownDisplay();
        if (isHoveredSlot) {
            showSlotTooltip();
        }
    }
    function updateCooldownDisplay() {
        const now = Game.GetDOTATime(false, true);
        const remaining = cooldownEnd - now;
        const onCooldown = currentItemType !== "NONE" && remaining > 0.05;
        if (cdOverlay && cdOverlay.IsValid()) {
            cdOverlay.SetHasClass("Active", onCooldown);
        }
        if (cdLabel && cdLabel.IsValid()) {
            cdLabel.text = onCooldown ? String(Math.ceil(remaining)) : "";
        }
        return onCooldown;
    }
    function alignToInventory() {
        var _a, _b;
        if (!anchor || !anchor.IsValid() || !anchor.IsSizeValid())
            return;
        const root = getHudRoot();
        if (!root)
            return;
        const tpSlot = (_b = (_a = root.FindChildTraverse("inventory_tpscroll_container")) !== null && _a !== void 0 ? _a : root.FindChildTraverse("inventory_neutral_slot_container")) !== null && _b !== void 0 ? _b : root.FindChildTraverse("inventory_items");
        if (!hasValidSize(tpSlot))
            return;
        const scaleX = anchor.actualuiscale_x > 0 ? anchor.actualuiscale_x : 1;
        const scaleY = anchor.actualuiscale_y > 0 ? anchor.actualuiscale_y : 1;
        const tpPos = tpSlot.GetPositionWithinWindow();
        const tpWidth = tpSlot.actuallayoutwidth / scaleX;
        const tpHeight = tpSlot.actuallayoutheight / scaleY;
        const targetX = tpPos.x / scaleX + tpWidth + 6;
        const targetY = tpPos.y / scaleY + (tpHeight - 48) * 0.5;
        const key = `${targetX.toFixed(1)}:${targetY.toFixed(1)}`;
        if (key !== positionedKey) {
            positionedKey = key;
            anchor.style.marginLeft = `${targetX.toFixed(1)}px`;
            anchor.style.marginTop = `${targetY.toFixed(1)}px`;
            if (upgradeBtn && upgradeBtn.IsValid()) {
                upgradeBtn.style.marginLeft = `${Math.max(4, targetX - 14).toFixed(1)}px`;
                upgradeBtn.style.marginTop = `${Math.max(4, targetY - 26).toFixed(1)}px`;
            }
            if (rebindPopup && rebindPopup.IsValid()) {
                rebindPopup.style.marginLeft = `${Math.max(8, targetX - 96).toFixed(1)}px`;
                rebindPopup.style.marginTop = `${Math.max(8, targetY - 178).toFixed(1)}px`;
            }
        }
    }
    if (slotBtn) {
        slotBtn.SetPanelEvent("onactivate", () => {
            triggerUse(false);
        });
        slotBtn.SetPanelEvent("oncontextmenu", () => {
            if (currentItemType === "NONE" || isPermanent)
                return;
            GameEvents.SendCustomGameEventToServer("evo_detection_slot_eject", {});
        });
        slotBtn.SetPanelEvent("onmouseover", () => {
            isHoveredSlot = true;
            showSlotTooltip();
        });
        slotBtn.SetPanelEvent("onmouseout", () => {
            isHoveredSlot = false;
            if (slotBtn.IsValid()) {
                $.DispatchEvent("DOTAHideTitleTextTooltip", slotBtn);
            }
        });
    }
    if (keyBtn) {
        keyBtn.SetPanelEvent("onactivate", () => {
            setRebindVisible(!isRebindOpen);
        });
        keyBtn.SetPanelEvent("onmouseover", () => {
            if (keyBtn.IsValid()) {
                $.DispatchEvent("DOTAShowTextTooltip", keyBtn, $.Localize("#evo_detection_hotkey_tooltip"));
            }
        });
        keyBtn.SetPanelEvent("onmouseout", () => {
            if (keyBtn.IsValid()) {
                $.DispatchEvent("DOTAHideTextTooltip", keyBtn);
            }
        });
    }
    if (upgradeBtn) {
        upgradeBtn.SetPanelEvent("onactivate", () => {
            if (currentItemType !== "item_gem" || isPermanent)
                return;
            GameEvents.SendCustomGameEventToServer("evo_detection_slot_upgrade", {});
        });
        upgradeBtn.SetPanelEvent("onmouseover", () => {
            if (upgradeBtn.IsValid()) {
                $.DispatchEvent("DOTAShowTitleTextTooltip", upgradeBtn, $.Localize("#evo_detection_upgrade_title"), $.Localize("#evo_detection_upgrade_desc"));
            }
        });
        upgradeBtn.SetPanelEvent("onmouseout", () => {
            if (upgradeBtn.IsValid()) {
                $.DispatchEvent("DOTAHideTitleTextTooltip", upgradeBtn);
            }
        });
    }
    if (rebindClose) {
        rebindClose.SetPanelEvent("onactivate", () => {
            setRebindVisible(false);
        });
    }
    const applyCustomInput = () => {
        if (!customInput || !customInput.IsValid())
            return;
        if (bindHotkey(customInput.text)) {
            setRebindVisible(false);
        }
    };
    if (customApply) {
        customApply.SetPanelEvent("onactivate", applyCustomInput);
    }
    if (customInput) {
        customInput.SetPanelEvent("oninputsubmit", applyCustomInput);
    }
    buildPresetGrid();
    bindHotkey("N");
    const localKey = String(Players.GetLocalPlayer());
    CustomNetTables.SubscribeNetTableListener("detection_slot", (_table, key, data) => {
        if (key === localKey) {
            applyState(data);
        }
    });
    applyState(CustomNetTables.GetTableValue("detection_slot", localKey));
    function periodicSync() {
        alignToInventory();
        updateUpgradeAffordability();
        const onCd = updateCooldownDisplay();
        $.Schedule(onCd ? 0.1 : 0.25, periodicSync);
    }
    periodicSync();
})();
