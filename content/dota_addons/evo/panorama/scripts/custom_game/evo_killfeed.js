"use strict";
(() => {
    const MAX_ROWS = 6;
    const ROW_LIFETIME_SEC = 6.5;
    const BANNER_LIFETIME_SEC = 4.5;
    const feedList = $("#EvoKillfeedList");
    const bossBanner = $("#EvoBossBanner");
    const bossBannerBossImg = $("#EvoBossBannerBossImg");
    const bossBannerBossName = $("#EvoBossBannerBossName");
    const bossBannerVictimBadge = $("#EvoBossBannerVictimBadge");
    const bossBannerVictimIcon = $("#EvoBossBannerVictimIcon");
    const bossBannerVictimImg = $("#EvoBossBannerVictimImg");
    const bossBannerVictimName = $("#EvoBossBannerVictimName");
    const bossBannerSub = $("#EvoBossBannerSub");
    let bannerToken = 0;
    function getRootHud() {
        let cur = $.GetContextPanel();
        while (cur && cur.GetParent()) {
            cur = cur.GetParent();
        }
        return cur;
    }
    function rewriteDireLabels(panel, bossLabel) {
        if (panel.paneltype === "Label") {
            const lbl = panel;
            if (lbl.text) {
                let next = lbl.text;
                next = next.replace(/Силы Тьмы/g, bossLabel);
                next = next.replace(/Силы тьмы/g, bossLabel);
                next = next.replace(/The Dire/g, bossLabel);
                if (next !== lbl.text) {
                    lbl.text = next;
                }
            }
        }
        const count = panel.GetChildCount();
        for (let i = 0; i < count; i++) {
            const child = panel.GetChild(i);
            if (child)
                rewriteDireLabels(child, bossLabel);
        }
    }
    function suppressDefaultKillfeed() {
        const root = getRootHud();
        if (!root)
            return;
        const toastMgr = root.FindChildTraverse("ToastManager");
        if (toastMgr) {
            toastMgr.visible = false;
            toastMgr.hittest = false;
            toastMgr.style.opacity = "0";
        }
        const bossLabel = $.Localize("#evo_duel_boss_label");
        for (const id of ["KillCam", "DeathPanel", "KillMessage"]) {
            const panel = root.FindChildTraverse(id);
            if (panel)
                rewriteDireLabels(panel, bossLabel);
        }
    }
    function getTeamMeta(teamId) {
        if (teamId === undefined)
            return null;
        const map = GameUI.CustomUIConfig().evo_team_meta;
        return map && map[teamId] ? map[teamId] : null;
    }
    function getPlayerName(pid) {
        if (pid === undefined || pid < 0)
            return "";
        const name = Players.GetPlayerName(pid);
        return name && name.length > 0 ? name : `Player ${pid + 1}`;
    }
    function getBossDisplayName(bossId, bossUnit) {
        if (bossId && bossId.length > 0) {
            const loc = $.Localize(`#${bossId}`);
            if (loc && loc !== `#${bossId}`)
                return loc;
        }
        if (bossUnit && bossUnit.length > 0) {
            const loc = $.Localize(`#${bossUnit}`);
            if (loc && loc !== `#${bossUnit}`)
                return loc;
        }
        return $.Localize("#evo_duel_boss_label");
    }
    function appendTeamBadge(parent, teamId) {
        const meta = getTeamMeta(teamId);
        if (!meta)
            return "#ffffff";
        const badge = $.CreatePanel("Panel", parent, "");
        badge.AddClass("EvoKfBadge");
        badge.style.backgroundColor = meta.color;
        const icon = $.CreatePanel("Image", badge, "");
        icon.AddClass("EvoKfBadgeIcon");
        icon.SetImage(meta.icon);
        icon.style.washColor = meta.silhouetteWash;
        return meta.color;
    }
    function appendHeroIcon(parent, heroName) {
        if (!heroName || heroName.length === 0)
            return;
        const img = $.CreatePanel("DOTAHeroImage", parent, "");
        img.AddClass("EvoKfHeroIcon");
        img.heroimagestyle = "icon";
        img.heroname = heroName;
    }
    function appendName(parent, text, color) {
        const lbl = $.CreatePanel("Label", parent, "");
        lbl.AddClass("EvoKfName");
        lbl.text = text;
        lbl.style.color = color;
    }
    function appendActionText(parent, text, allowHtml = false) {
        const lbl = $.CreatePanel("Label", parent, "");
        lbl.AddClass("EvoKfActionText");
        lbl.html = allowHtml;
        lbl.text = text;
    }
    function appendKillIcon(parent, isAlly) {
        const icon = $.CreatePanel("Panel", parent, "");
        icon.AddClass("EvoKfKillIcon");
        if (isAlly)
            icon.AddClass("Ally");
    }
    function appendDenyIcon(parent) {
        const icon = $.CreatePanel("Panel", parent, "");
        icon.AddClass("EvoKfDenyIcon");
    }
    function appendMeta(parent, text, extraClass) {
        const lbl = $.CreatePanel("Label", parent, "");
        lbl.AddClass("EvoKfMetaText");
        if (extraClass.length > 0)
            lbl.AddClass(extraClass);
        lbl.text = text;
    }
    function appendGold(parent, amount) {
        const coin = $.CreatePanel("Panel", parent, "");
        coin.AddClass("EvoKfGoldIcon");
        const lbl = $.CreatePanel("Label", parent, "");
        lbl.AddClass("EvoKfMetaText");
        lbl.text = String(amount);
    }
    function trimExcessRows() {
        if (!feedList)
            return;
        while (feedList.GetChildCount() >= MAX_ROWS) {
            const oldest = feedList.GetChild(0);
            if (oldest)
                oldest.DeleteAsync(0.0);
            else
                break;
        }
    }
    function createRow(slashColor, toneClass) {
        if (!feedList)
            return null;
        trimExcessRows();
        const row = $.CreatePanel("Panel", feedList, "");
        row.AddClass("EvoKfRow");
        if (toneClass.length > 0)
            row.AddClass(toneClass);
        const body = $.CreatePanel("Panel", row, "");
        body.AddClass("EvoKfBody");
        const slash = $.CreatePanel("Panel", row, "");
        slash.AddClass("EvoKfSlash");
        const slashBar = $.CreatePanel("Panel", slash, "");
        slashBar.AddClass("EvoKfSlashBar");
        slashBar.style.backgroundColor = slashColor;
        $.Schedule(0.02, () => {
            if (row && row.IsValid())
                row.AddClass("Visible");
        });
        $.Schedule(ROW_LIFETIME_SEC, () => {
            if (row && row.IsValid()) {
                row.RemoveClass("Visible");
                row.AddClass("Fading");
                row.DeleteAsync(0.3);
            }
        });
        return { row, body };
    }
    function showBossBanner(ev) {
        var _a, _b, _c;
        if (!bossBanner)
            return;
        const token = ++bannerToken;
        const bossUnit = (_a = ev.boss_unit) !== null && _a !== void 0 ? _a : "npc_dota_hero_chaos_knight";
        const bossName = getBossDisplayName(ev.boss_id, bossUnit);
        const victimName = getPlayerName(ev.victim_pid);
        const victimHero = (_b = ev.victim_hero) !== null && _b !== void 0 ? _b : "npc_dota_hero_wisp";
        const victimMeta = getTeamMeta(ev.victim_team);
        const gold = Math.max(0, Math.round((_c = ev.gold) !== null && _c !== void 0 ? _c : 0));
        if (bossBannerBossImg)
            bossBannerBossImg.heroname = bossUnit;
        if (bossBannerBossName)
            bossBannerBossName.text = bossName;
        if (bossBannerVictimBadge && bossBannerVictimIcon) {
            if (victimMeta) {
                bossBannerVictimBadge.visible = true;
                bossBannerVictimBadge.style.backgroundColor = victimMeta.color;
                bossBannerVictimIcon.SetImage(victimMeta.icon);
                bossBannerVictimIcon.style.washColor = victimMeta.silhouetteWash;
            }
            else {
                bossBannerVictimBadge.visible = false;
            }
        }
        if (bossBannerVictimImg)
            bossBannerVictimImg.heroname = victimHero;
        if (bossBannerVictimName) {
            bossBannerVictimName.text = victimName;
            bossBannerVictimName.style.color = victimMeta ? victimMeta.color : "#ffffff";
        }
        if (bossBannerSub) {
            const tpl = $.Localize("#evo_kf_boss_banner_sub");
            bossBannerSub.text = tpl
                .replace("{boss}", bossName)
                .replace("{victim}", victimName)
                .replace("{gold}", String(gold));
        }
        bossBanner.RemoveClass("Fading");
        bossBanner.RemoveClass("Visible");
        $.Schedule(0.02, () => {
            if (token === bannerToken && bossBanner && bossBanner.IsValid()) {
                bossBanner.AddClass("Visible");
            }
        });
        $.Schedule(BANNER_LIFETIME_SEC, () => {
            if (token === bannerToken && bossBanner && bossBanner.IsValid()) {
                bossBanner.RemoveClass("Visible");
                bossBanner.AddClass("Fading");
            }
        });
        $.Schedule(BANNER_LIFETIME_SEC + 0.45, () => {
            if (token === bannerToken && bossBanner && bossBanner.IsValid()) {
                bossBanner.RemoveClass("Fading");
            }
        });
    }
    function handleEvent(ev) {
        var _a;
        if (!ev || !ev.kind)
            return;
        const localTeam = Players.GetTeam(Players.GetLocalPlayer());
        if (ev.kind === "hero_killed_hero") {
            const isAllyKill = ev.killer_team === localTeam;
            const killerMeta = getTeamMeta(ev.killer_team);
            const built = createRow(killerMeta ? killerMeta.color : "#629f52", isAllyKill ? "AllyTone" : "EnemyTone");
            if (!built)
                return;
            const kColor = appendTeamBadge(built.body, ev.killer_team);
            appendHeroIcon(built.body, ev.killer_hero);
            appendName(built.body, getPlayerName(ev.killer_pid), kColor);
            appendKillIcon(built.body, isAllyKill);
            const vColor = appendTeamBadge(built.body, ev.victim_team);
            appendHeroIcon(built.body, ev.victim_hero);
            appendName(built.body, getPlayerName(ev.victim_pid), vColor);
            if (ev.score_delta && ev.score_delta > 0) {
                appendMeta(built.body, `+${ev.score_delta}`, "Score");
            }
            if (ev.is_solo === 1) {
                appendMeta(built.body, $.Localize("#evo_kf_solo_tag"), "Solo");
            }
            if (ev.streak && ev.streak >= 3) {
                appendMeta(built.body, `${ev.streak}×`, "Streak");
            }
            return;
        }
        if (ev.kind === "boss_killed_hero") {
            showBossBanner(ev);
            const built = createRow("#d1471f", "EnemyTone");
            if (!built)
                return;
            const rosh = $.CreatePanel("Panel", built.body, "");
            rosh.AddClass("EvoKfRoshanIcon");
            appendHeroIcon(built.body, ev.boss_unit);
            appendName(built.body, getBossDisplayName(ev.boss_id, ev.boss_unit), "#ff5c4d");
            appendKillIcon(built.body, false);
            const vColor = appendTeamBadge(built.body, ev.victim_team);
            appendHeroIcon(built.body, ev.victim_hero);
            appendName(built.body, getPlayerName(ev.victim_pid), vColor);
            if (ev.gold && ev.gold > 0) {
                appendGold(built.body, ev.gold);
            }
            return;
        }
        if (ev.kind === "neutral_killed_hero") {
            const built = createRow("#8c99a6", "EnemyTone");
            if (!built)
                return;
            appendName(built.body, $.Localize("#evo_kf_neutrals"), "#cccccc");
            appendKillIcon(built.body, false);
            const vColor = appendTeamBadge(built.body, ev.victim_team);
            appendHeroIcon(built.body, ev.victim_hero);
            appendName(built.body, getPlayerName(ev.victim_pid), vColor);
            return;
        }
        if (ev.kind === "hero_suicide") {
            const vMeta = getTeamMeta(ev.victim_team);
            const built = createRow(vMeta ? vMeta.color : "#8c99a6", "");
            if (!built)
                return;
            const vColor = appendTeamBadge(built.body, ev.victim_team);
            appendHeroIcon(built.body, ev.victim_hero);
            appendName(built.body, getPlayerName(ev.victim_pid), vColor);
            appendDenyIcon(built.body);
            appendActionText(built.body, $.Localize("#evo_kf_denied_self"));
            return;
        }
        if (ev.kind === "hero_killed_boss") {
            const built = createRow("#e6b84c", "GoldTone");
            if (!built)
                return;
            const kColor = appendTeamBadge(built.body, ev.killer_team);
            appendHeroIcon(built.body, ev.killer_hero);
            appendName(built.body, getPlayerName(ev.killer_pid), kColor);
            appendKillIcon(built.body, true);
            const rosh = $.CreatePanel("Panel", built.body, "");
            rosh.AddClass("EvoKfRoshanIcon");
            rosh.AddClass("Gold");
            appendHeroIcon(built.body, ev.boss_unit);
            appendName(built.body, getBossDisplayName(ev.boss_id, ev.boss_unit), "#ffd859");
            if (ev.score_delta && ev.score_delta > 0) {
                appendMeta(built.body, `+${ev.score_delta}`, "Score");
            }
            const shard = $.CreatePanel("Panel", built.body, "");
            shard.AddClass("EvoKfShardIcon");
            return;
        }
        if (ev.kind === "duel_won") {
            const isAllyWin = ev.killer_team === localTeam;
            const wMeta = getTeamMeta(ev.killer_team);
            const built = createRow(wMeta ? wMeta.color : "#629f52", isAllyWin ? "AllyTone" : "");
            if (!built)
                return;
            const wColor = appendTeamBadge(built.body, ev.killer_team);
            appendHeroIcon(built.body, ev.killer_hero);
            appendName(built.body, getPlayerName(ev.killer_pid), wColor);
            appendActionText(built.body, $.Localize("#evo_kf_won_duel"));
            if (ev.victim_pid !== undefined && ev.victim_pid >= 0) {
                const lColor = appendTeamBadge(built.body, ev.victim_team);
                appendName(built.body, getPlayerName(ev.victim_pid), lColor);
            }
            if (ev.score_delta && ev.score_delta > 0) {
                appendMeta(built.body, `+${ev.score_delta}`, "Score");
            }
            return;
        }
        if (ev.kind === "evolution") {
            const pMeta = getTeamMeta(ev.killer_team);
            const built = createRow(pMeta ? pMeta.color : "#629f52", "AllyTone");
            if (!built)
                return;
            const pColor = appendTeamBadge(built.body, ev.killer_team);
            appendHeroIcon(built.body, ev.killer_hero);
            appendName(built.body, getPlayerName(ev.killer_pid), pColor);
            const locKey = ev.body_id ? `#${ev.body_id}` : "";
            const locName = locKey.length > 0 ? $.Localize(locKey) : "";
            const heroLoc = ev.killer_hero ? $.Localize(`#${ev.killer_hero}`) : "";
            const formName = locName && locName !== locKey
                ? locName
                : heroLoc && heroLoc !== `#${ev.killer_hero}`
                    ? heroLoc
                    : ((_a = ev.body_id) !== null && _a !== void 0 ? _a : "");
            appendActionText(built.body, `→ ${formName}`);
            if (ev.tier_index) {
                appendMeta(built.body, `T${ev.tier_index}`, "");
            }
            return;
        }
        if (ev.kind === "duel_rune_drop") {
            const pMeta = getTeamMeta(ev.killer_team);
            const built = createRow(pMeta ? pMeta.color : "#e6b84c", "GoldTone");
            if (!built)
                return;
            const pColor = appendTeamBadge(built.body, ev.killer_team);
            appendName(built.body, getPlayerName(ev.killer_pid), pColor);
            const runeHtml = ev.rune_loc ? $.Localize(ev.rune_loc) : "";
            const text = $.Localize("#evo_kf_dropped_rune").replace("{rune}", runeHtml);
            appendActionText(built.body, text, true);
        }
    }
    GameEvents.Subscribe("evo_killfeed_event", (rawEvent) => {
        handleEvent(rawEvent);
    });
    function suppressLoop() {
        suppressDefaultKillfeed();
        $.Schedule(0.5, suppressLoop);
    }
    suppressLoop();
})();
