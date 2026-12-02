(() => {
    const INNATE_ICON_MAP: Record<string, string> = {
        evo_bristle_adrenaline: "bristleback_warpath",
        evo_morph_adaptive_essence: "morphling_morph_agi",
        evo_nyx_living_chitin: "nyx_assassin_spiked_carapace",
        evo_nyx_scarab_chitin: "nyx_assassin_spiked_carapace",
        evo_nyx_scarab_chitin_t4: "nyx_assassin_spiked_carapace",
        evo_nyx_mantis_chitin: "nyx_assassin_spiked_carapace",
        evo_nyx_mantis_chitin_t4: "nyx_assassin_spiked_carapace",
        evo_nyx_archon_chitin: "nyx_assassin_spiked_carapace",
        evo_nyx_archon_chitin_t4: "nyx_assassin_spiked_carapace",
        evo_nyx_cicada_chitin: "nyx_assassin_spiked_carapace",
        evo_nyx_cicada_chitin_t3: "nyx_assassin_spiked_carapace",
        evo_nyx_cicada_chitin_t4: "nyx_assassin_spiked_carapace",
        evo_slardar_innate: "slardar/t1/innate",
        evo_slardar_slug_innate: "slardar_seaborn_sentinel",
        evo_slardar_slug_innate_t3: "slardar_seaborn_sentinel",
        evo_slardar_tide_innate: "slardar_seaborn_sentinel",
        evo_slardar_tide_innate_t3: "slardar_seaborn_sentinel",
        evo_slardar_exec_innate: "slardar_seaborn_sentinel",
        evo_slardar_exec_innate_t3: "slardar_seaborn_sentinel",
        evo_slardar_paragon_innate: "slardar_seaborn_sentinel",
        evo_slardar_paragon_innate_t3: "slardar_seaborn_sentinel",
        evo_slark_deep_predator: "slark_shadow_dance",
        evo_spectre_dispersion: "spectre/t1/dispersion",
        evo_spectre_phantom_dispersion: "spectre/phantom/dispersion",
        evo_spectre_phantom_dispersion_t3: "spectre/phantom/dispersion",
        evo_spectre_phantom_dispersion_t4: "spectre/phantom/dispersion",
        evo_spectre_mirror_inversion: "spectre/mirror/inversion",
        evo_spectre_mirror_inversion_t3: "spectre/mirror/inversion",
        evo_spectre_mirror_inversion_t4: "spectre/mirror/inversion",
        evo_veno_glands: "venomancer_poison_sting",
        evo_veno_needle_glands: "venomancer_poison_sting",
        evo_veno_needle_glands_t3: "venomancer_poison_sting",
        evo_veno_needle_glands_t4: "venomancer_poison_sting",
        evo_veno_hive_glands: "venomancer_poison_sting",
        evo_veno_hive_glands_t3: "venomancer_poison_sting",
        evo_veno_hive_glands_t4: "venomancer_poison_sting",
        evo_veno_symbiont_glands: "venomancer_poison_sting",
        evo_veno_symbiont_glands_t3: "venomancer_poison_sting",
        evo_veno_symbiont_glands_t4: "venomancer_poison_sting",
    };

    function getHudRoot(): Panel | null {
        let cur: Panel | null = $.GetContextPanel();
        while (cur && cur.GetParent()) {
            cur = cur.GetParent();
        }
        return cur;
    }

    function getTargetHero(): EntityIndex {
        const portrait = Players.GetLocalPlayerPortraitUnit();
        if (portrait !== -1 && Entities.IsValidEntity(portrait) && Entities.IsRealHero(portrait)) {
            return portrait;
        }
        return Players.GetPlayerHeroEntityIndex(Players.GetLocalPlayer());
    }

    function normalizeText(raw: string | undefined): string {
        return (raw ?? "").replace(/<[^>]*>/g, "").trim().toLowerCase();
    }

    function getHeroInnateTitles(hero: EntityIndex): Map<string, string> {
        const result = new Map<string, string>();
        if (hero === -1 || !Entities.IsValidEntity(hero)) return result;
        const count = Entities.GetAbilityCount(hero);
        for (let i = 0; i < count; i++) {
            const ab = Entities.GetAbility(hero, i);
            if (ab === -1) continue;
            const abName = Abilities.GetAbilityName(ab);
            if (!abName || !INNATE_ICON_MAP[abName]) continue;
            const token = `#DOTA_Tooltip_ability_${abName}`;
            const title = $.Localize(token);
            const normalized = normalizeText(title && title !== token ? title : abName);
            if (normalized) {
                result.set(normalized, abName);
            }
        }
        return result;
    }

    function findMatchingLabelInTree(panel: Panel | null, titles: Map<string, string>): { label: LabelPanel; abName: string } | null {
        if (!panel || !panel.IsValid() || !panel.visible) return null;
        if (panel.paneltype === "Label") {
            const lbl = panel as LabelPanel;
            const match = titles.get(normalizeText(lbl.text));
            if (match) return { label: lbl, abName: match };
        }
        const count = panel.GetChildCount();
        for (let i = 0; i < count; i++) {
            const found = findMatchingLabelInTree(panel.GetChild(i), titles);
            if (found) return found;
        }
        return null;
    }

    function hideInnateIcon(tip: Panel): void {
        const existing = tip.FindChildTraverse("EvoInnateTooltipIcon");
        if (existing && existing.IsValid()) {
            existing.style.visibility = "collapse";
        }
        const generic = tip.FindChildTraverse("InnateIcon");
        if (generic && generic.IsValid() && generic.GetAttributeString("evo_hidden", "") === "1") {
            generic.style.visibility = null;
            generic.SetAttributeString("evo_hidden", "0");
        }
    }

    function patchTooltipPanel(tip: Panel, titles: Map<string, string>): void {
        if (titles.size === 0) {
            hideInnateIcon(tip);
            return;
        }

        let matchedLabel: LabelPanel | null = null;
        let innateName: string | null = null;

        const abNameLbl = tip.FindChildTraverse("AbilityName") as LabelPanel | null;
        if (abNameLbl && abNameLbl.IsValid()) {
            const hit = titles.get(normalizeText(abNameLbl.text));
            if (hit) {
                matchedLabel = abNameLbl;
                innateName = hit;
            }
        }

        if (!matchedLabel || !innateName) {
            const fallback = findMatchingLabelInTree(tip, titles);
            if (fallback) {
                matchedLabel = fallback.label;
                innateName = fallback.abName;
            }
        }

        if (!matchedLabel || !innateName) {
            hideInnateIcon(tip);
            return;
        }

        const texture = INNATE_ICON_MAP[innateName];
        if (!texture) {
            hideInnateIcon(tip);
            return;
        }

        const genericIcon = tip.FindChildTraverse("InnateIcon");
        const header = tip.FindChildTraverse("AbilityHeader");
        const parentRow = matchedLabel.GetParent()?.GetParent() ?? matchedLabel.GetParent();
        const host =
            genericIcon && genericIcon.IsValid() && genericIcon.GetParent()
                ? genericIcon.GetParent()!
                : header && header.IsValid()
                  ? header
                  : (parentRow ?? tip);

        let icon = host.FindChild("EvoInnateTooltipIcon") as ImagePanel | null;
        if (icon && icon.paneltype !== "Image") {
            icon.DeleteAsync(0);
            icon = null;
        }
        if (!icon) {
            icon = $.CreatePanel("Image", host, "EvoInnateTooltipIcon") as ImagePanel;
            if (genericIcon && genericIcon.IsValid() && genericIcon.GetParent() === host) {
                host.MoveChildBefore(icon, genericIcon);
            } else {
                const first = host.GetChild(0);
                if (first && first !== icon) {
                    host.MoveChildBefore(icon, first);
                }
            }
        }

        const inGenericSlot = !!(genericIcon && genericIcon.IsValid() && genericIcon.GetParent() === host);
        if (genericIcon && genericIcon.IsValid()) {
            genericIcon.style.visibility = "collapse";
            genericIcon.SetAttributeString("evo_hidden", "1");
        }

        icon.SetImage(`file://{images}/spellicons/${texture}.png`);
        icon.SetScaling("stretch-to-fit-preserve-aspect");
        if (inGenericSlot) {
            host.style.padding = "0px";
            icon.style.width = "44px";
            icon.style.height = "44px";
            icon.style.margin = "0px";
            icon.style.border = "0px";
        } else {
            icon.style.width = "48px";
            icon.style.height = "48px";
            icon.style.margin = "0px 10px 0px 0px";
            icon.style.border = "1px solid #4a5568";
        }
        icon.style.borderRadius = "3px";
        icon.style.verticalAlign = "center";
        icon.style.horizontalAlign = "center";
        icon.style.visibility = "visible";
    }

    function collectCandidateTooltips(root: Panel): Panel[] {
        const out: Panel[] = [];
        const seen = new Set<Panel>();
        const add = (p: Panel | null) => {
            if (!p || !p.IsValid() || !p.visible || seen.has(p)) return;
            seen.add(p);
            out.push(p);
        };

        for (const containerId of ["Tooltips", "TooltipManager"]) {
            const container = root.FindChildTraverse(containerId);
            if (!container || !container.IsValid()) continue;
            const count = container.GetChildCount();
            for (let i = 0; i < count; i++) {
                add(container.GetChild(i));
            }
        }

        add(root.FindChildTraverse("DOTAAbilityTooltip"));
        add(root.FindChildTraverse("DOTATooltipInnate"));
        add(root.FindChildTraverse("DOTAHUDInnateTooltip"));
        return out;
    }

    function syncInnateTooltips(): void {
        const root = getHudRoot();
        if (!root) return;

        const titles = getHeroInnateTitles(getTargetHero());
        const candidates = collectCandidateTooltips(root);
        for (const tip of candidates) {
            patchTooltipPanel(tip, titles);
        }
    }

    function loop(): void {
        syncInnateTooltips();
        $.Schedule(0.05, loop);
    }

    loop();
})();
