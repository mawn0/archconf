-- Written by the Nothing shell (Settings > Interface > Windows).
-- Rewritten whenever that section changes, so edits here are lost.
-- Read at the end of hypr/hyprland/general.lua.

ESSENTIAL_SIDE = "right"
ESSENTIAL_RATIO = 0.620

hl.config({
    general = { layout = "dwindle" },
    scrolling = {
        column_width = 0.500,
        focus_fit_method = 1,
        fullscreen_on_one_column = true,
        follow_focus = true,
        direction = "right",
    },
})
