"use strict";
(() => {
    const PLAYABLE_TEAMS = [
        DOTATeam_t.DOTA_TEAM_GOODGUYS,
        DOTATeam_t.DOTA_TEAM_BADGUYS,
        DOTATeam_t.DOTA_TEAM_CUSTOM_1,
        DOTATeam_t.DOTA_TEAM_CUSTOM_2,
        DOTATeam_t.DOTA_TEAM_CUSTOM_3,
        DOTATeam_t.DOTA_TEAM_CUSTOM_4,
        11,
        12,
    ];
    const teamsListPanel = $("#EvoTeamsList");
    const unassignedListPanel = $("#EvoUnassignedList");
    const unassignedBox = $("#EvoUnassignedBox");
    const mapLabel = $("#EvoMapLabel");
    const timerCircle = $("#EvoTimerCircle");
    const timerValue = $("#EvoTimerValue");
    const timerCaption = $("#EvoTimerCaption");
    const shuffleRow = $("#EvoHostShuffleRow");
    const shuffleButton = $("#EvoShuffleButton");
    const hostControls = $("#EvoHostControls");
    const autoAssignButton = $("#EvoAutoAssignButton");
    const startButton = $("#EvoStartButton");
    const startButtonLabel = $("#EvoStartButtonLabel");
    const waitingHostLabel = $("#EvoWaitingHostLabel");
    const fowVoteResultLabel = $("#EvoFowVoteResult");
    const fowVoteButtons = [
        { opt: 5, btn: $("#EvoFowBtn5"), lbl: $("#EvoFowBtnLabel5"), locKey: "#evo_lobby_fow_opt_5" },
        { opt: 10, btn: $("#EvoFowBtn10"), lbl: $("#EvoFowBtnLabel10"), locKey: "#evo_lobby_fow_opt_10" },
        { opt: 15, btn: $("#EvoFowBtn15"), lbl: $("#EvoFowBtnLabel15"), locKey: "#evo_lobby_fow_opt_15" },
        { opt: -1, btn: $("#EvoFowBtnFull"), lbl: $("#EvoFowBtnLabelFull"), locKey: "#evo_lobby_fow_opt_full" },
    ];
    let teamsLocked = false;
    let initialAutoAssigned = false;
    let lastRenderSignature = "";
    function getTeamMeta(teamId) {
        const map = GameUI.CustomUIConfig().evo_team_meta;
        if (map && map[teamId]) {
            return map[teamId];
        }
        return {
            teamId,
            color: "#FFFC01",
            icon: "file://{images}/custom_game/teams/team_puma.png",
            locKey: `#evo_team_${teamId}`,
            silhouetteWash: "#14161a",
        };
    }
    function isLocalHost() {
        const local = Game.GetLocalPlayerInfo();
        return Boolean(local && local.player_has_host_privileges);
    }
    function getLocalPlayerId() {
        const local = Game.GetLocalPlayerInfo();
        return local ? local.player_id : -1;
    }
    function buildSignature() {
        var _a, _b;
        const parts = [teamsLocked ? "L" : "U", isLocalHost() ? "H" : "P"];
        for (const teamId of PLAYABLE_TEAMS) {
            const details = Game.GetTeamDetails(teamId);
            if (!details || details.team_max_players <= 0)
                continue;
            const players = (_a = Game.GetPlayerIDsOnTeam(teamId)) !== null && _a !== void 0 ? _a : [];
            parts.push(`${teamId}:${details.team_max_players}:${players.join(",")}`);
        }
        const unassigned = (_b = Game.GetUnassignedPlayerIDs()) !== null && _b !== void 0 ? _b : [];
        parts.push(`U:${unassigned.join(",")}`);
        return parts.join("|");
    }
    function createPlayerRow(parent, playerId, allowLeave, rowClass) {
        const info = Game.GetPlayerInfo(playerId);
        const row = $.CreatePanel("Panel", parent, "");
        row.AddClass(rowClass);
        const avatar = $.CreatePanel("DOTAAvatarImage", row, "");
        avatar.AddClass("EvoPlayerAvatar");
        if (info && info.player_steamid) {
            avatar.steamid = info.player_steamid;
        }
        if (info && info.player_has_host_privileges) {
            const star = $.CreatePanel("Label", row, "");
            star.AddClass("EvoHostStar");
            star.text = "★";
        }
        const nameLbl = $.CreatePanel("Label", row, "");
        nameLbl.AddClass("EvoPlayerNameLabel");
        nameLbl.text = info ? info.player_name : `Player ${playerId}`;
        if (allowLeave && !teamsLocked && playerId === getLocalPlayerId()) {
            const leaveBtn = $.CreatePanel("Button", row, "");
            leaveBtn.AddClass("EvoLeaveTeamBtn");
            leaveBtn.SetPanelEvent("onactivate", () => {
                if (!teamsLocked) {
                    Game.PlayerJoinTeam(DOTATeam_t.DOTA_TEAM_NOTEAM);
                }
            });
            const leaveLbl = $.CreatePanel("Label", leaveBtn, "");
            leaveLbl.AddClass("EvoLeaveTeamLabel");
            leaveLbl.text = "×";
        }
    }
    function createEmptySlotRow(parent) {
        const row = $.CreatePanel("Panel", parent, "");
        row.AddClass("EvoPlayerSlotRow");
        row.AddClass("IsEmpty");
        const placeholder = $.CreatePanel("Panel", row, "");
        placeholder.AddClass("EvoEmptyAvatarPlaceholder");
        const lbl = $.CreatePanel("Label", row, "");
        lbl.AddClass("EvoEmptySlotLabel");
        lbl.text = $.Localize("#evo_lobby_empty_slot");
    }
    function renderTeams() {
        var _a;
        if (!teamsListPanel)
            return;
        teamsListPanel.RemoveAndDeleteChildren();
        const localId = getLocalPlayerId();
        for (const teamId of PLAYABLE_TEAMS) {
            const details = Game.GetTeamDetails(teamId);
            if (!details || details.team_max_players <= 0)
                continue;
            const meta = getTeamMeta(teamId);
            const players = (_a = Game.GetPlayerIDsOnTeam(teamId)) !== null && _a !== void 0 ? _a : [];
            const isMyTeam = players.includes(localId);
            const card = $.CreatePanel("Panel", teamsListPanel, "");
            card.AddClass("EvoTeamCard");
            card.SetHasClass("IsMyTeam", isMyTeam);
            card.SetHasClass("IsLocked", teamsLocked);
            card.style.backgroundColor = `gradient(linear, 0% 0%, 100% 0%, from(${meta.color}26), color-stop(0.45, #131922e8), to(#11161ee8))`;
            card.SetPanelEvent("onactivate", () => {
                if (!teamsLocked) {
                    Game.PlayerJoinTeam(teamId);
                }
            });
            const accent = $.CreatePanel("Panel", card, "");
            accent.AddClass("EvoTeamAccentBar");
            accent.style.backgroundColor = meta.color;
            const inner = $.CreatePanel("Panel", card, "");
            inner.AddClass("EvoTeamCardInner");
            const emblemBox = $.CreatePanel("Panel", inner, "");
            emblemBox.AddClass("EvoTeamEmblemBox");
            emblemBox.style.backgroundColor = meta.color;
            const emblemIcon = $.CreatePanel("Image", emblemBox, "");
            emblemIcon.AddClass("EvoTeamEmblemIcon");
            emblemIcon.SetImage(meta.icon);
            emblemIcon.style.washColor = meta.silhouetteWash;
            const body = $.CreatePanel("Panel", inner, "");
            body.AddClass("EvoTeamBody");
            const headerRow = $.CreatePanel("Panel", body, "");
            headerRow.AddClass("EvoTeamHeaderRow");
            const nameLbl = $.CreatePanel("Label", headerRow, "");
            nameLbl.AddClass("EvoTeamNameLabel");
            nameLbl.text = $.Localize(meta.locKey);
            nameLbl.style.color = meta.color;
            const countLbl = $.CreatePanel("Label", headerRow, "");
            countLbl.AddClass("EvoTeamCountLabel");
            countLbl.text = `${players.length}/${details.team_max_players}`;
            const slotsWrap = $.CreatePanel("Panel", body, "");
            slotsWrap.AddClass("EvoTeamSlotsWrap");
            for (const pid of players) {
                createPlayerRow(slotsWrap, pid, true, "EvoPlayerSlotRow");
            }
            const emptyCount = Math.max(0, details.team_max_players - players.length);
            for (let i = 0; i < emptyCount; i++) {
                createEmptySlotRow(slotsWrap);
            }
        }
    }
    function renderUnassigned() {
        var _a;
        if (!unassignedListPanel)
            return;
        unassignedListPanel.RemoveAndDeleteChildren();
        const unassigned = (_a = Game.GetUnassignedPlayerIDs()) !== null && _a !== void 0 ? _a : [];
        for (const pid of unassigned) {
            createPlayerRow(unassignedListPanel, pid, false, "EvoUnassignedPlayerRow");
        }
    }
    function updateHostUi() {
        const host = isLocalHost();
        if (shuffleRow)
            shuffleRow.SetHasClass("Hidden", !host || teamsLocked);
        if (hostControls)
            hostControls.SetHasClass("Hidden", !host);
        if (waitingHostLabel)
            waitingHostLabel.visible = !host;
        if (startButton)
            startButton.SetHasClass("IsLocked", teamsLocked);
        if (timerCircle)
            timerCircle.SetHasClass("IsLocked", teamsLocked);
        if (startButtonLabel) {
            startButtonLabel.text = $.Localize(teamsLocked ? "#evo_lobby_unlock_teams" : "#evo_lobby_start_game");
        }
    }
    function refreshAll(force) {
        const sig = buildSignature();
        if (!force && sig === lastRenderSignature)
            return;
        lastRenderSignature = sig;
        renderTeams();
        renderUnassigned();
        updateHostUi();
    }
    function updateTimerTick() {
        var _a;
        if (Game.GetState() !== DOTA_GameState.DOTA_GAMERULES_STATE_CUSTOM_GAME_SETUP) {
            return;
        }
        const remaining = Math.max(0, Math.ceil(Game.GetStateTransitionTime() - Game.GetGameTime()));
        if (timerValue) {
            timerValue.text = String(remaining);
        }
        if (timerCaption) {
            timerCaption.text = $.Localize(teamsLocked ? "#evo_lobby_locked" : "#evo_lobby_starting_in");
        }
        if (isLocalHost() && !teamsLocked && remaining <= 1) {
            const unassigned = (_a = Game.GetUnassignedPlayerIDs()) !== null && _a !== void 0 ? _a : [];
            if (unassigned.length > 0) {
                Game.AutoAssignPlayersToTeams();
            }
        }
        refreshAll(false);
        $.Schedule(0.2, updateTimerTick);
    }
    if (mapLabel) {
        const mapInfo = Game.GetMapInfo();
        const mapName = mapInfo && mapInfo.map_display_name ? mapInfo.map_display_name : "zxc";
        mapLabel.text = `${$.Localize("#evo_lobby_map_prefix")} ${mapName.toUpperCase()}`;
    }
    if (unassignedBox) {
        unassignedBox.SetPanelEvent("onactivate", () => {
            if (!teamsLocked) {
                Game.PlayerJoinTeam(DOTATeam_t.DOTA_TEAM_NOTEAM);
            }
        });
    }
    if (shuffleButton) {
        shuffleButton.SetPanelEvent("onactivate", () => {
            if (isLocalHost() && !teamsLocked) {
                Game.ShufflePlayerTeamAssignments();
            }
        });
    }
    if (autoAssignButton) {
        autoAssignButton.SetPanelEvent("onactivate", () => {
            if (isLocalHost() && !teamsLocked) {
                Game.AutoAssignPlayersToTeams();
            }
        });
    }
    if (startButton) {
        startButton.SetPanelEvent("onactivate", () => {
            var _a;
            if (!isLocalHost())
                return;
            if (!teamsLocked) {
                const unassigned = (_a = Game.GetUnassignedPlayerIDs()) !== null && _a !== void 0 ? _a : [];
                if (unassigned.length > 0) {
                    Game.AutoAssignPlayersToTeams();
                }
                teamsLocked = true;
                Game.SetTeamSelectionLocked(true);
                Game.SetRemainingSetupTime(3);
            }
            else {
                teamsLocked = false;
                Game.SetTeamSelectionLocked(false);
                Game.SetRemainingSetupTime(15);
            }
            refreshAll(true);
        });
    }
    let localOptimisticVote;
    function formatVoteResult(seconds) {
        if (seconds < 0)
            return "∞";
        const clamped = Math.max(0, Math.round(seconds));
        const mins = Math.floor(clamped / 60);
        const secs = clamped % 60;
        return `${mins}:${secs < 10 ? "0" : ""}${secs}`;
    }
    function renderFowVotes(data) {
        var _a, _b, _c;
        const votes = (_a = data === null || data === void 0 ? void 0 : data.votes) !== null && _a !== void 0 ? _a : {};
        const localId = getLocalPlayerId();
        const serverMyVote = (_b = votes[String(localId)]) !== null && _b !== void 0 ? _b : votes[localId];
        if (serverMyVote !== undefined) {
            localOptimisticVote = Number(serverMyVote);
        }
        const myVote = serverMyVote !== undefined ? Number(serverMyVote) : localOptimisticVote;
        const counts = { 5: 0, 10: 0, 15: 0, [-1]: 0 };
        for (const k of Object.keys(votes)) {
            const v = Number(votes[k]);
            if (counts[v] !== undefined)
                counts[v]++;
        }
        if (serverMyVote === undefined && myVote !== undefined && counts[myVote] !== undefined) {
            counts[myVote]++;
        }
        for (const entry of fowVoteButtons) {
            const selected = myVote === entry.opt;
            if (entry.btn) {
                entry.btn.SetHasClass("IsSelected", selected);
            }
            if (entry.lbl) {
                const base = $.Localize(entry.locKey);
                const c = (_c = counts[entry.opt]) !== null && _c !== void 0 ? _c : 0;
                const prefix = selected ? "✓ " : "";
                entry.lbl.text = c > 0 ? `${prefix}${base} (${c})` : `${prefix}${base}`;
            }
        }
        if (fowVoteResultLabel) {
            const resSec = (data === null || data === void 0 ? void 0 : data.result_seconds) !== undefined
                ? data.result_seconds
                : myVote !== undefined
                    ? (myVote < 0 ? -1 : myVote * 60)
                    : 300;
            fowVoteResultLabel.text = formatVoteResult(resSec);
        }
    }
    for (const entry of fowVoteButtons) {
        if (entry.btn) {
            entry.btn.SetPanelEvent("onactivate", () => {
                localOptimisticVote = entry.opt;
                Game.EmitSound("ui_generic_button_click");
                renderFowVotes(CustomNetTables.GetTableValue("match_state", "fow_vote"));
                GameEvents.SendCustomGameEventToServer("evo_fow_vote", {
                    option: entry.opt,
                });
            });
        }
    }
    CustomNetTables.SubscribeNetTableListener("match_state", (_table, key, data) => {
        if (key === "fow_vote") {
            renderFowVotes(data);
        }
    });
    GameEvents.Subscribe("player_team", () => refreshAll(true));
    GameEvents.Subscribe("dota_player_update_assigned_hero", () => refreshAll(true));
    $.Schedule(0.35, () => {
        var _a;
        if (!initialAutoAssigned && isLocalHost() && !teamsLocked) {
            initialAutoAssigned = true;
            const unassigned = (_a = Game.GetUnassignedPlayerIDs()) !== null && _a !== void 0 ? _a : [];
            if (unassigned.length > 0) {
                Game.AutoAssignPlayersToTeams();
            }
        }
    });
    renderFowVotes(CustomNetTables.GetTableValue("match_state", "fow_vote"));
    refreshAll(true);
    updateTimerTick();
})();
