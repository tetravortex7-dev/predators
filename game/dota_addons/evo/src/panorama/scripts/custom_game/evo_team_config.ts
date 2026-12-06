(() => {
    const TEAM_LIST: readonly EvoTeamMeta[] = [
        {
            teamId: DOTATeam_t.DOTA_TEAM_GOODGUYS,
            color: "#FFFC01",
            icon: "file://{images}/custom_game/teams/team_puma.png",
            locKey: "#evo_team_2",
            silhouetteWash: "#14161a",
        },
        {
            teamId: DOTATeam_t.DOTA_TEAM_BADGUYS,
            color: "#FE8A0E",
            icon: "file://{images}/custom_game/teams/team_capybara.png",
            locKey: "#evo_team_3",
            silhouetteWash: "#14161a",
        },
        {
            teamId: DOTATeam_t.DOTA_TEAM_CUSTOM_1,
            color: "#1CE6B9",
            icon: "file://{images}/custom_game/teams/team_beaver.png",
            locKey: "#evo_team_6",
            silhouetteWash: "#14161a",
        },
        {
            teamId: DOTATeam_t.DOTA_TEAM_CUSTOM_2,
            color: "#959697",
            icon: "file://{images}/custom_game/teams/team_raccoon.png",
            locKey: "#evo_team_7",
            silhouetteWash: "#14161a",
        },
        {
            teamId: DOTATeam_t.DOTA_TEAM_CUSTOM_3,
            color: "#E55BB0",
            icon: "file://{images}/custom_game/teams/team_scorpion.png",
            locKey: "#evo_team_8",
            silhouetteWash: "#14161a",
        },
        {
            teamId: DOTATeam_t.DOTA_TEAM_CUSTOM_4,
            color: "#7EBFF1",
            icon: "file://{images}/custom_game/teams/team_raven.png",
            locKey: "#evo_team_9",
            silhouetteWash: "#14161a",
        },
        {
            teamId: 11,
            color: "#FF0303",
            icon: "file://{images}/custom_game/teams/team_crayfish.png",
            locKey: "#evo_team_11",
            silhouetteWash: "#14161a",
        },
        {
            teamId: 12,
            color: "#20C000",
            icon: "file://{images}/custom_game/teams/team_wolf.png",
            locKey: "#evo_team_12",
            silhouetteWash: "#14161a",
        },
    ];

    const uiConfig = GameUI.CustomUIConfig();
    const teamColors: Record<number, string> = {};
    const teamIcons: Record<number, string> = {};
    const teamMeta: Record<number, EvoTeamMeta> = {};

    for (const entry of TEAM_LIST) {
        teamColors[entry.teamId] = entry.color;
        teamIcons[entry.teamId] = entry.icon;
        teamMeta[entry.teamId] = entry;
    }

    uiConfig.team_colors = teamColors;
    uiConfig.team_icons = teamIcons;
    uiConfig.evo_team_meta = teamMeta;
})();
