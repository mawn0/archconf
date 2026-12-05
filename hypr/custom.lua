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

--# Grid resize: hold SUPER + Y, then tap or hold an arrow
--
-- Each step grows the active window by one cell of a 4x4 monitor grid
-- (a quarter of the screen's width or height). SUPER+Arrow on its own
-- still focuses, so this only changes what happens while Y is down.
--
-- Floating windows are snapped to the next grid line and grow towards
-- the arrow: Left/Up also move the window so the opposite edge stays put.
-- Tiled windows grow their split in the requested axis.
local GRID_COLS, GRID_ROWS = 4, 4

local resizeDirs = {
    { key = "Left",  focus = "l", dx = -1, dy = 0 },
    { key = "Right", focus = "r", dx = 1,  dy = 0 },
    { key = "Up",    focus = "u", dx = 0,  dy = -1 },
    { key = "Down",  focus = "d", dx = 0,  dy = 1 },
}

local function nextGridLine(value, step)
    return (math.floor(value / step) + 1) * step
end

local function resizeWindow(win, dir)
    local mon = win.monitor or hl.get_active_monitor()
    if not mon then return end

    local stepX = math.max(1, math.floor(mon.width / GRID_COLS))
    local stepY = math.max(1, math.floor(mon.height / GRID_ROWS))

    if win.floating and win.size then
        local size = win.size
        local dx, dy = 0, 0

        if dir.dx ~= 0 then
            local target = math.min(mon.width, nextGridLine(size.x, stepX))
            dx = target - size.x
        end

        if dir.dy ~= 0 then
            local target = math.min(mon.height, nextGridLine(size.y, stepY))
            dy = target - size.y
        end

        -- resize() grows the right/bottom edge. Move first when growing
        -- left or up so the opposite edge stays where it is.
        if dx > 0 then
            if dir.dx < 0 then
                hl.dispatch(hl.dsp.window.move({ x = -dx, y = 0, relative = true, window = win }))
            end
            hl.dispatch(hl.dsp.window.resize({ x = dx, y = 0, relative = true, window = win }))
        end

        if dy > 0 then
            if dir.dy < 0 then
                hl.dispatch(hl.dsp.window.move({ x = 0, y = -dy, relative = true, window = win }))
            end
            hl.dispatch(hl.dsp.window.resize({ x = 0, y = dy, relative = true, window = win }))
        end

        return
    end

    -- Tiled windows do not move; grow the split in the requested axis.
    hl.dispatch(hl.dsp.window.resize({
        x = dir.dx ~= 0 and stepX or 0,
        y = dir.dy ~= 0 and stepY or 0,
        relative = true,
        window = win,
    }))
end

for _, dir in ipairs(resizeDirs) do
    local keys = mainMod .. " + " .. dir.key

    -- Rebind the arrow so it can still focus normally when Y is not held.
    hl.unbind(keys)
    hl.bind(keys, function()
        if hl.is_key_down("Y") then
            local win = hl.get_active_window()
            if win then resizeWindow(win, dir) end
            return
        end

        hl.dispatch(hl.dsp.focus({ direction = dir.focus }))
    end, { repeating = true })
end
