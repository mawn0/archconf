-- Personal Hyprland binds for the Nothing session.
-- Copied to hypr/custom.lua on first install (that file is gitignored).
-- Loaded after hypr/hyprland/*.lua. Add personal binds here.

-- Example: pin a chat client and a browser.
-- hl.bind("SUPER + D",        hl.dsp.exec_cmd("vesktop"))
-- hl.bind("CTRL + SUPER + F", hl.dsp.exec_cmd("firefox"))

-- Keyboard layout and variant, detected from $XKB_DEFAULT_LAYOUT, then
-- /etc/X11/xorg.conf.d/00-keyboard.conf, then localectl. Falls back to
-- "us". Set it once for the whole system with
--   sudo localectl set-x11-keymap fr azerty
-- and everything else picks it up. Override for this session only:
-- hl.config({
--     input = {
--         kb_layout  = "us",
--         -- kb_variant = "",
--         -- kb_options = "grp:alt_shift_toggle,caps:escape",
--     },
-- })

-- Cheat sheet (SUPER+colon on many layouts).
hl.bind("SUPER + F1", ipc("cheatsheet", "toggle"))

-- Window shape/restore helpers. Minimized windows are tagged and parked on
-- a dedicated special workspace; we remember where each one came from.
local minimizedHome = {}

local function hasMinimized()
    return #hl.get_windows({ tag = "minimized" }) > 0
end

local function restoreMinimized()
    for _, win in ipairs(hl.get_windows({ tag = "minimized" })) do
        local home = minimizedHome[win.address]
        minimizedHome[win.address] = nil
        hl.dispatch(hl.dsp.window.move({
            workspace = home or hl.get_active_workspace(),
            window = win,
        }))
        hl.dispatch(hl.dsp.window.tag({ tag = "-minimized", window = win }))
    end
end

-- Maximize the active window (toggle, keeps bar/gaps).
hl.bind(mainMod .. " + M", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))

-- Minimize / restore with one key.
hl.bind(mainMod .. " + N", function()
    if hasMinimized() then
        restoreMinimized()
        return
    end
    local win = hl.get_active_window()
    if not win then return end
    local ws = hl.get_active_workspace()
    minimizedHome[win.address] = ws and (ws.id or ws.name) or nil
    hl.dispatch(hl.dsp.window.tag({ tag = "minimized", window = win }))
    hl.dispatch(hl.dsp.window.move({
        workspace = "special:minimized",
        follow = false,
        window = win,
    }))
end)

-- Undo a maximize or a minimize: un-fullscreen the active window, or
-- bring minimized windows back to where they were.
hl.bind(mainMod .. " + Z", function()
    local win = hl.get_active_window()
    if win and math.max(win.fullscreen or 0, win.fullscreen_client or 0) > 0 then
        hl.dispatch(hl.dsp.window.fullscreen({ mode = "maximized", action = "unset", window = win }))
        hl.dispatch(hl.dsp.window.fullscreen({ mode = "fullscreen", action = "unset", window = win }))
        return
    end
    if hasMinimized() then restoreMinimized() end
end)

-- Touchpad: 3 fingers move / pinch fullscreen, 4 fingers workspaces
-- and the launcher (same idea as an overview).
hl.gesture({ fingers = 3, direction = "swipe",      action = "move" })
hl.gesture({ fingers = 3, direction = "pinch",      action = "fullscreen" })
hl.gesture({ fingers = 4, direction = "horizontal", action = "workspace" })
hl.gesture({ fingers = 4, direction = "up",   action = function()
    hl.dispatch(ipc("launcher", "toggle"))
end })
hl.gesture({ fingers = 4, direction = "down", action = function()
    hl.dispatch(ipc("launcher", "toggle"))
end })

hl.config({
    gestures = {
        workspace_swipe_distance = 700,
        workspace_swipe_cancel_ratio = 0.2,
        workspace_swipe_min_speed_to_force = 5,
        workspace_swipe_direction_lock = true,
        workspace_swipe_direction_lock_threshold = 10,
        workspace_swipe_create_new = true,
    },
})
