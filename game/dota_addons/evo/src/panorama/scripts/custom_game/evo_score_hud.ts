(() => {
    function getHudRoot(): Panel | null {
        let current: Panel | null = $.GetContextPanel();
        while (current && current.GetParent()) {
            current = current.GetParent();
        }
        return current;
    }

    let scoreHeaderLabel: LabelPanel | null = null;
    let scoreValueRow: Panel | null = null;
    let duelHeaderLabel: LabelPanel | null = null;
    let duelValueRow: Panel | null = null;
    let duelRecordHeaderLabel: LabelPanel | null = null;
    let duelRecordRowPanel: Panel | null = null;
    let fowHeaderLabel: LabelPanel | null = null;
    let fowValueRow: Panel | null = null;
    let currentScoreLabel: LabelPanel | null = null;
    let targetScoreLabel: LabelPanel | null = null;
    let escalationLabel: LabelPanel | null = null;
    let duelValueLabel: LabelPanel | null = null;
    let duelRecordLabel: LabelPanel | null = null;
    let fowValueLabel: LabelPanel | null = null;
    let mounted = false;

    function alignQuickStatRowStep(step: number, retries: number): void {
        const pairs: Array<[LabelPanel | null, Panel | null]> = [
            [scoreHeaderLabel, scoreValueRow],
            [duelHeaderLabel, duelValueRow],
            [duelRecordHeaderLabel, duelRecordRowPanel],
            [fowHeaderLabel, fowValueRow],
        ];
        if (step >= pairs.length || retries > 20) {
            return;
        }

        const [header, row] = pairs[step];
        if (!header || !row || !header.IsValid() || !row.IsValid()) {
            return;
        }
        if (!header.IsSizeValid() || !row.IsSizeValid()) {
            $.Schedule(0.1, () => alignQuickStatRowStep(step, retries + 1));
            return;
        }

        const scale = header.actualuiscale_y > 0 ? header.actualuiscale_y : 1;
        const headerPos = header.GetPositionWithinWindow();
        const rowPos = row.GetPositionWithinWindow();
        const headerCenter = headerPos.y + header.actuallayoutheight * 0.5;
        const rowCenter = rowPos.y + row.actuallayoutheight * 0.5;
        const diffLayoutPx = (rowCenter - headerCenter) / scale;

        if (diffLayoutPx > 0.5) {
            const currentMargin = parseFloat(header.style.marginTop ?? "2");
            const baseMargin = Number.isNaN(currentMargin) ? 2 : currentMargin;
            header.style.marginTop = `${(baseMargin + diffLayoutPx).toFixed(1)}px`;
        } else if (diffLayoutPx < -0.5) {
            const currentMargin = parseFloat(row.style.marginTop ?? "2");
            const baseMargin = Number.isNaN(currentMargin) ? 2 : currentMargin;
            row.style.marginTop = `${(baseMargin - diffLayoutPx).toFixed(1)}px`;
        }

        $.Schedule(0.03, () => alignQuickStatRowStep(step + 1, 0));
    }

    let cachedScore = 0;
    let cachedTarget = 1200;
    let cachedEscalation = 1.0;
    let duelActive = false;
    let duelRemainingSec = 0;
    let nextDuelInSec = 0;
    let candidateCountdownUntil = 0;
    let duelWins = 0;
    let duelLosses = 0;
    let fowRevealSeconds = 300;

    function formatTimer(seconds: number): string {
        const clamped = Math.max(0, Math.floor(seconds));
        const mins = Math.floor(clamped / 60);
        const secs = clamped % 60;
        return `${mins}:${secs < 10 ? "0" : ""}${secs}`;
    }

    function applyValues(): void {
        if (currentScoreLabel && currentScoreLabel.IsValid()) {
            currentScoreLabel.text = String(cachedScore);
        }
        if (targetScoreLabel && targetScoreLabel.IsValid()) {
            targetScoreLabel.text = String(cachedTarget);
        }
        if (escalationLabel && escalationLabel.IsValid()) {
            const active = cachedEscalation > 1.05;
            escalationLabel.visible = active;
            if (active) {
                escalationLabel.text = ` x${cachedEscalation.toFixed(1)}`;
            }
        }
        if (duelValueLabel && duelValueLabel.IsValid()) {
            const isCandidateNow = !duelActive && Game.GetDOTATime(false, false) <= candidateCountdownUntil;
            if (duelActive) {
                duelValueLabel.text = `${$.Localize("#evo_hud_duel_live")} ${formatTimer(duelRemainingSec)}`;
                duelValueLabel.style.color = "#d4b876";
            } else {
                duelValueLabel.text = formatTimer(nextDuelInSec);
                duelValueLabel.style.color = isCandidateNow ? "#e07a5f" : "#d6dee6";
            }
        }
        if (duelRecordLabel && duelRecordLabel.IsValid()) {
            duelRecordLabel.text = `${duelWins}/${duelLosses}`;
        }
        if (fowHeaderLabel && fowHeaderLabel.IsValid() && fowValueRow && fowValueRow.IsValid() && fowValueLabel && fowValueLabel.IsValid()) {
            if (fowRevealSeconds < 0) {
                fowHeaderLabel.visible = true;
                fowValueRow.visible = true;
                fowValueLabel.text = "∞";
                fowValueLabel.style.color = "#d4b876";
            } else {
                const elapsed = Math.max(0, Game.GetDOTATime(false, false));
                const remaining = Math.max(0, Math.ceil(fowRevealSeconds - elapsed));
                const show = remaining > 0;
                fowHeaderLabel.visible = show;
                fowValueRow.visible = show;
                if (show) {
                    fowValueLabel.text = formatTimer(remaining);
                    fowValueLabel.style.color = remaining <= 30 ? "#e07a5f" : "#d6dee6";
                }
            }
        }
    }

    function tryMountIntoQuickStats(): void {
        if (mounted && currentScoreLabel && currentScoreLabel.IsValid()) {
            return;
        }

        const root = getHudRoot();
        if (!root) {
            $.Schedule(0.25, tryMountIntoQuickStats);
            return;
        }

        const quickStats = root.FindChildTraverse("quickstats");
        const headerCol = quickStats?.FindChildTraverse("HeaderColumn") ?? null;
        const currentCol = quickStats?.FindChildTraverse("CurrentStatColumn") ?? null;

        if (!headerCol || !currentCol) {
            $.Schedule(0.25, tryMountIntoQuickStats);
            return;
        }

        const oldHeader = headerCol.FindChild("EvoQuickScoreHeader");
        if (oldHeader) oldHeader.DeleteAsync(0);
        const oldRow = currentCol.FindChild("EvoQuickScoreRow");
        if (oldRow) oldRow.DeleteAsync(0);
        const oldDuelHeader = headerCol.FindChild("EvoQuickDuelHeader");
        if (oldDuelHeader) oldDuelHeader.DeleteAsync(0);
        const oldDuelRow = currentCol.FindChild("EvoQuickDuelRow");
        if (oldDuelRow) oldDuelRow.DeleteAsync(0);
        const oldDuelRecordHeader = headerCol.FindChild("EvoQuickDuelRecordHeader");
        if (oldDuelRecordHeader) oldDuelRecordHeader.DeleteAsync(0);
        const oldDuelRecordRow = currentCol.FindChild("EvoQuickDuelRecordRow");
        if (oldDuelRecordRow) oldDuelRecordRow.DeleteAsync(0);
        const oldFowHeader = headerCol.FindChild("EvoQuickFowHeader");
        if (oldFowHeader) oldFowHeader.DeleteAsync(0);
        const oldFowRow = currentCol.FindChild("EvoQuickFowRow");
        if (oldFowRow) oldFowRow.DeleteAsync(0);

        scoreHeaderLabel = $.CreatePanel("Label", headerCol, "EvoQuickScoreHeader") as LabelPanel;
        scoreHeaderLabel.AddClass("QuickStatLabel");
        scoreHeaderLabel.AddClass("QuickStatLabelHeader");
        scoreHeaderLabel.text = $.Localize("#evo_hud_score_short");

        duelHeaderLabel = $.CreatePanel("Label", headerCol, "EvoQuickDuelHeader") as LabelPanel;
        duelHeaderLabel.AddClass("QuickStatLabel");
        duelHeaderLabel.AddClass("QuickStatLabelHeader");
        duelHeaderLabel.text = $.Localize("#evo_hud_duel_short");

        duelRecordHeaderLabel = $.CreatePanel("Label", headerCol, "EvoQuickDuelRecordHeader") as LabelPanel;
        duelRecordHeaderLabel.AddClass("QuickStatLabel");
        duelRecordHeaderLabel.AddClass("QuickStatLabelHeader");
        duelRecordHeaderLabel.text = $.Localize("#evo_hud_duel_record_short");

        fowHeaderLabel = $.CreatePanel("Label", headerCol, "EvoQuickFowHeader") as LabelPanel;
        fowHeaderLabel.AddClass("QuickStatLabel");
        fowHeaderLabel.AddClass("QuickStatLabelHeader");
        fowHeaderLabel.text = $.Localize("#evo_hud_fow_short");

        scoreValueRow = $.CreatePanel("Panel", currentCol, "EvoQuickScoreRow");
        scoreValueRow.AddClass("QuickStatContainerMargin");
        scoreValueRow.style.flowChildren = "right";

        currentScoreLabel = $.CreatePanel("Label", scoreValueRow, "EvoScoreCurrent") as LabelPanel;
        currentScoreLabel.AddClass("QuickStatValue");
        currentScoreLabel.text = "0";

        const slash = $.CreatePanel("Label", scoreValueRow, "EvoScoreSlash") as LabelPanel;
        slash.AddClass("SlashLabel");
        slash.text = "/";

        targetScoreLabel = $.CreatePanel("Label", scoreValueRow, "EvoScoreTarget") as LabelPanel;
        targetScoreLabel.AddClass("QuickStatValue");
        targetScoreLabel.style.marginLeft = "2px";
        targetScoreLabel.text = "1200";

        escalationLabel = $.CreatePanel("Label", scoreValueRow, "EvoScoreEsc") as LabelPanel;
        escalationLabel.AddClass("QuickStatValue");
        escalationLabel.style.marginLeft = "4px";
        escalationLabel.style.color = "#c9b074";
        escalationLabel.hittest = true;
        escalationLabel.visible = false;
        escalationLabel.text = "";
        escalationLabel.SetPanelEvent("onmouseover", () => {
            if (!escalationLabel || !escalationLabel.IsValid() || !escalationLabel.visible) return;
            const mult = cachedEscalation.toFixed(1);
            const title = $.Localize("#evo_hud_esc_tooltip_title").replace("{mult}", mult);
            const body = $.Localize("#evo_hud_esc_tooltip_body");
            $.DispatchEvent("DOTAShowTitleTextTooltip", escalationLabel, title, body);
        });
        escalationLabel.SetPanelEvent("onmouseout", () => {
            if (!escalationLabel || !escalationLabel.IsValid()) return;
            $.DispatchEvent("DOTAHideTitleTextTooltip", escalationLabel);
        });

        duelValueRow = $.CreatePanel("Panel", currentCol, "EvoQuickDuelRow");
        duelValueRow.AddClass("QuickStatContainerMargin");
        duelValueRow.style.flowChildren = "right";

        duelValueLabel = $.CreatePanel("Label", duelValueRow, "EvoDuelTimerValue") as LabelPanel;
        duelValueLabel.AddClass("QuickStatValue");
        duelValueLabel.text = "3:00";

        duelRecordRowPanel = $.CreatePanel("Panel", currentCol, "EvoQuickDuelRecordRow");
        duelRecordRowPanel.AddClass("QuickStatContainerMargin");
        duelRecordRowPanel.style.flowChildren = "right";

        duelRecordLabel = $.CreatePanel("Label", duelRecordRowPanel, "EvoDuelRecordValue") as LabelPanel;
        duelRecordLabel.AddClass("QuickStatValue");
        duelRecordLabel.hittest = true;
        duelRecordLabel.text = "0/0";
        duelRecordLabel.SetPanelEvent("onmouseover", () => {
            if (!duelRecordLabel || !duelRecordLabel.IsValid()) return;
            const title = $.Localize("#evo_hud_duel_record_tooltip_title");
            const body = $.Localize("#evo_hud_duel_record_tooltip_body");
            $.DispatchEvent("DOTAShowTitleTextTooltip", duelRecordLabel, title, body);
        });
        duelRecordLabel.SetPanelEvent("onmouseout", () => {
            if (!duelRecordLabel || !duelRecordLabel.IsValid()) return;
            $.DispatchEvent("DOTAHideTitleTextTooltip", duelRecordLabel);
        });

        fowValueRow = $.CreatePanel("Panel", currentCol, "EvoQuickFowRow");
        fowValueRow.AddClass("QuickStatContainerMargin");
        fowValueRow.style.flowChildren = "right";

        fowValueLabel = $.CreatePanel("Label", fowValueRow, "EvoFowTimerValue") as LabelPanel;
        fowValueLabel.AddClass("QuickStatValue");
        fowValueLabel.hittest = true;
        fowValueLabel.text = "5:00";
        fowValueLabel.SetPanelEvent("onmouseover", () => {
            if (!fowValueLabel || !fowValueLabel.IsValid()) return;
            const title = $.Localize("#evo_hud_fow_tooltip_title");
            const body = $.Localize(
                fowRevealSeconds < 0 ? "#evo_hud_fow_tooltip_body_full" : "#evo_hud_fow_tooltip_body"
            );
            $.DispatchEvent("DOTAShowTitleTextTooltip", fowValueLabel, title, body);
        });
        fowValueLabel.SetPanelEvent("onmouseout", () => {
            if (!fowValueLabel || !fowValueLabel.IsValid()) return;
            $.DispatchEvent("DOTAHideTitleTextTooltip", fowValueLabel);
        });

        mounted = true;
        applyValues();
        $.Schedule(0.1, () => alignQuickStatRowStep(0, 0));
    }

    function onScoresUpdate(scoresData: EvoScoresNetPayload | null | undefined): void {
        if (!scoresData) return;
        cachedTarget = Math.max(1, scoresData.target_score ?? 1200);
        cachedEscalation = scoresData.escalation_mult ?? cachedEscalation;

        const localTeam = Players.GetTeam(Players.GetLocalPlayer());
        const rawTeams = scoresData.teams ?? {};
        const teamEntry = rawTeams[String(localTeam)];
        cachedScore = teamEntry ? teamEntry.score : 0;

        applyValues();
    }

    CustomNetTables.SubscribeNetTableListener("match_state", (_table, key, data) => {
        if (key === "scores") {
            onScoresUpdate(data as unknown as EvoScoresNetPayload);
        } else if (key === "state") {
            const state = data as unknown as EvoMatchStateNetPayload | null | undefined;
            if (state) {
                if (state.escalation_mult !== undefined) {
                    cachedEscalation = state.escalation_mult;
                }
                if (state.fow_reveal_seconds !== undefined) {
                    fowRevealSeconds = state.fow_reveal_seconds;
                }
                applyValues();
            }
        } else if (key === "fow_vote") {
            const vote = data as unknown as EvoFowVoteNetPayload | null | undefined;
            if (vote && vote.result_seconds !== undefined) {
                fowRevealSeconds = vote.result_seconds;
                applyValues();
            }
        }
    });

    function onDuelStateUpdate(duelData: EvoDuelStateNetPayload | null | undefined): void {
        if (!duelData) return;
        duelActive = duelData.active === true || duelData.active === 1;
        duelRemainingSec = duelData.time_remaining ?? 0;
        nextDuelInSec = duelData.next_duel_in ?? 0;
        const localRecord = duelData.player_records?.[String(Players.GetLocalPlayer())];
        if (localRecord) {
            duelWins = localRecord.wins ?? 0;
            duelLosses = localRecord.losses ?? 0;
        }
        if (duelActive) {
            candidateCountdownUntil = 0;
        }
        applyValues();
    }

    CustomNetTables.SubscribeNetTableListener("duel_state", (_table, key, data) => {
        if (key === "state") {
            onDuelStateUpdate(data as unknown as EvoDuelStateNetPayload);
        }
    });

    GameEvents.Subscribe("evo_duel_countdown_tick" as never, () => {
        candidateCountdownUntil = Game.GetDOTATime(false, false) + 2;
        applyValues();
    });

    const initialState = CustomNetTables.GetTableValue("match_state", "state");
    if (initialState) {
        if (initialState.escalation_mult !== undefined) {
            cachedEscalation = initialState.escalation_mult;
        }
        if (initialState.fow_reveal_seconds !== undefined) {
            fowRevealSeconds = initialState.fow_reveal_seconds;
        }
    }
    const initialVote = CustomNetTables.GetTableValue(
        "match_state",
        "fow_vote"
    ) as unknown as EvoFowVoteNetPayload | null;
    if (initialVote && initialVote.result_seconds !== undefined) {
        fowRevealSeconds = initialVote.result_seconds;
    }
    onScoresUpdate(CustomNetTables.GetTableValue("match_state", "scores"));
    onDuelStateUpdate(
        CustomNetTables.GetTableValue("duel_state", "state") as unknown as EvoDuelStateNetPayload | null
    );
    tryMountIntoQuickStats();

    function fowTick(): void {
        if (mounted) applyValues();
        $.Schedule(0.5, fowTick);
    }
    fowTick();
})();
