-- =============================================================================
-- Keybindings, Submaps & Interactive Lua Helpers
-- =============================================================================

local theme = require("lua.theme")
local c     = theme.colors
local apps  = theme.apps
local MAIN  = theme.monitors.main
local LAP   = theme.monitors.laptop

local MOD = "SUPER"

-- Helper to show a crisp native Hyprland toast notification
local function toast(msg, color_hex, timeout)
    hl.notification.create({
        text    = msg,
        timeout = timeout or 2500,
        color   = theme.rgba(color_hex or c.lavender, "ff"),
    })
end

-- -----------------------------------------------------------------------------
-- Applications & Launchers
-- -----------------------------------------------------------------------------
hl.bind(MOD .. " + Q",              hl.dsp.exec_cmd(apps.terminal),     { description = "Open terminal (kitty)" })
hl.bind(MOD .. " + Return",         hl.dsp.exec_cmd(apps.terminal),     { description = "Open terminal (kitty)" })
hl.bind(MOD .. " + SHIFT + Return", hl.dsp.exec_cmd(apps.alt_terminal), { description = "Open alt terminal (ghostty)" })
hl.bind(MOD .. " + E",              hl.dsp.exec_cmd(apps.file_manager), { description = "Open file manager (nautilus)" })
hl.bind(MOD .. " + SHIFT + E",      hl.dsp.exec_cmd(apps.tui_files),    { description = "Open TUI file manager (yazi)" })
hl.bind(MOD .. " + B",              hl.dsp.exec_cmd(apps.browser),      { description = "Open browser (Chrome)" })
hl.bind(MOD .. " + R",              hl.dsp.exec_cmd(apps.launcher),     { description = "App launcher (wofi)" })
hl.bind(MOD .. " + Space",          hl.dsp.exec_cmd(apps.launcher),     { description = "App launcher (wofi)" })
hl.bind(MOD .. " + Escape",         hl.dsp.exec_cmd(apps.powermenu),    { description = "Power menu (wofi)" })
hl.bind(MOD .. " + M",              hl.dsp.exec_cmd(apps.powermenu),    { description = "Power menu (wofi)" })
hl.bind(MOD .. " + slash",          hl.dsp.exec_cmd(apps.keybinds),     { description = "Keybinds cheatsheet" })

-- -----------------------------------------------------------------------------
-- Window Management
-- -----------------------------------------------------------------------------
hl.bind(MOD .. " + C",         hl.dsp.window.close(),                          { description = "Close active window" })
hl.bind(MOD .. " + SHIFT + C", hl.dsp.window.kill(),                           { description = "Force kill active window" })
hl.bind(MOD .. " + V",         hl.dsp.window.float({ action = "toggle" }),     { description = "Toggle floating" })
hl.bind(MOD .. " + SHIFT + V", hl.dsp.window.center(),                         { description = "Center floating window" })
hl.bind(MOD .. " + F",         hl.dsp.window.fullscreen(0),                    { description = "Toggle fullscreen" })
hl.bind(MOD .. " + SHIFT + F", hl.dsp.window.fullscreen(1),                    { description = "Toggle maximize (keep bar)" })
hl.bind(MOD .. " + P",         hl.dsp.window.pseudo(),                         { description = "Toggle pseudotile" })
hl.bind(MOD .. " + SHIFT + P", hl.dsp.window.pin(),                            { description = "Pin floating window" })
hl.bind(MOD .. " + T",         hl.dsp.layout("togglesplit"),                   { description = "Toggle dwindle split direction" })

-- Tabbed Window Groups
hl.bind(MOD .. " + G",            hl.dsp.group.toggle(), { description = "Toggle tabbed window group" })
hl.bind(MOD .. " + bracketright", hl.dsp.group.next(),   { description = "Next window in group" })
hl.bind(MOD .. " + bracketleft",  hl.dsp.group.prev(),   { description = "Previous window in group" })

-- -----------------------------------------------------------------------------
-- Focus, Swap & Resize (Arrows + Vim H/J/K/L)
-- Seamlessly navigates vertically between Main Monitor (top) and Laptop (bottom)
-- -----------------------------------------------------------------------------
local dirs = {
    { key = "left",  vim = "H", dir = "left",  dx = -40, dy = 0   },
    { key = "right", vim = "L", dir = "right", dx = 40,  dy = 0   },
    { key = "up",    vim = "K", dir = "up",    dx = 0,   dy = -40 },
    { key = "down",  vim = "J", dir = "down",  dx = 0,   dy = 40  },
}

for _, d in ipairs(dirs) do
    -- Move focus
    hl.bind(MOD .. " + " .. d.key, hl.dsp.focus({ direction = d.dir }), { description = "Focus " .. d.dir })
    hl.bind(MOD .. " + " .. d.vim, hl.dsp.focus({ direction = d.dir }), { description = "Focus " .. d.dir })

    -- Swap windows
    hl.bind(MOD .. " + SHIFT + " .. d.key, hl.dsp.window.swap({ direction = d.dir }), { description = "Swap window " .. d.dir })
    hl.bind(MOD .. " + SHIFT + " .. d.vim, hl.dsp.window.swap({ direction = d.dir }), { description = "Swap window " .. d.dir })

    -- Resize active window
    hl.bind(MOD .. " + CTRL + " .. d.key, hl.dsp.window.resize({ x = d.dx, y = d.dy }), { repeating = true, description = "Resize " .. d.dir })
    hl.bind(MOD .. " + CTRL + " .. d.vim, hl.dsp.window.resize({ x = d.dx, y = d.dy }), { repeating = true, description = "Resize " .. d.dir })
end

-- Dedicated Resize Submap (SUPER + ALT + R, exit with Escape or Return)
hl.bind(MOD .. " + ALT + R", function()
    hl.dispatch(hl.dsp.submap("resize"))
    toast("Resize Mode: Arrows / HJKL to resize, Esc to exit", c.mauve, 3000)
end, { description = "Enter resize submap" })

hl.define_submap("resize", "reset", function()
    for _, d in ipairs(dirs) do
        hl.bind(d.key, hl.dsp.window.resize({ x = d.dx, y = d.dy }), { repeating = true })
        hl.bind(d.vim, hl.dsp.window.resize({ x = d.dx, y = d.dy }), { repeating = true })
    end
    hl.bind("Escape", function()
        hl.dispatch(hl.dsp.submap("reset"))
        toast("Resize Mode: OFF", c.subtext0, 1200)
    end)
    hl.bind("Return", function()
        hl.dispatch(hl.dsp.submap("reset"))
        toast("Resize Mode: OFF", c.subtext0, 1200)
    end)
end)

-- -----------------------------------------------------------------------------
-- Dual-Monitor Controls (Main Top: HDMI-A-3  |  Laptop Bottom: eDP-1)
-- -----------------------------------------------------------------------------
local function other_monitor_name()
    local active = hl.get_active_monitor()
    return (active and active.name == MAIN) and LAP or MAIN
end

local function toggle_monitor_focus()
    hl.dispatch(hl.dsp.focus({ monitor = other_monitor_name() }))
end

hl.bind(MOD .. " + O",   toggle_monitor_focus, { description = "Jump focus to other monitor" })
hl.bind(MOD .. " + Tab", toggle_monitor_focus, { description = "Jump focus to other monitor" })

hl.bind(MOD .. " + SHIFT + O", function()
    local target = other_monitor_name()
    hl.dispatch(hl.dsp.window.move({ monitor = target }))
    hl.dispatch(hl.dsp.focus({ monitor = target }))
end, { description = "Move active window to other monitor" })

hl.bind(MOD .. " + ALT + up",   hl.dsp.focus({ monitor = MAIN }), { description = "Focus main monitor (top)" })
hl.bind(MOD .. " + ALT + K",    hl.dsp.focus({ monitor = MAIN }), { description = "Focus main monitor (top)" })
hl.bind(MOD .. " + ALT + down", hl.dsp.focus({ monitor = LAP }),  { description = "Focus laptop monitor (bottom)" })
hl.bind(MOD .. " + ALT + J",    hl.dsp.focus({ monitor = LAP }),  { description = "Focus laptop monitor (bottom)" })

hl.bind(MOD .. " + ALT + SHIFT + up",   hl.dsp.workspace.move({ monitor = MAIN }), { description = "Move workspace to main monitor" })
hl.bind(MOD .. " + ALT + SHIFT + down", hl.dsp.workspace.move({ monitor = LAP }),  { description = "Move workspace to laptop monitor" })

hl.bind(MOD .. " + ALT + S", function()
    hl.dispatch(hl.dsp.workspace.swap_monitors({ a = MAIN, b = LAP }))
    toast("Swapped workspaces between Main & Laptop", c.sky, 1600)
end, { description = "Swap active workspaces between monitors" })

-- -----------------------------------------------------------------------------
-- Workspaces (1-5 + 10 on Main Monitor, 6-9 on Laptop Monitor)
-- -----------------------------------------------------------------------------
for i = 1, 10 do
    local key = tostring(i % 10)
    hl.bind(MOD .. " + " .. key,                hl.dsp.focus({ workspace = i }),                         { description = "Switch to workspace " .. i })
    hl.bind(MOD .. " + SHIFT + " .. key,        hl.dsp.window.move({ workspace = i }),                   { description = "Move window to workspace " .. i })
    hl.bind(MOD .. " + CTRL + SHIFT + " .. key, hl.dsp.window.move({ workspace = i, silent = true }),    { description = "Silently move window to workspace " .. i })
end

-- Scratchpads (special workspaces)
hl.bind(MOD .. " + S",         hl.dsp.workspace.toggle_special("magic"),           { description = "Toggle magic scratchpad" })
hl.bind(MOD .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }), { description = "Send window to magic scratchpad" })

hl.bind(MOD .. " + grave", function()
    local wins = hl.get_windows({ workspace = "special:terminal" })
    if #wins == 0 then
        hl.exec_cmd("kitty --class dropterm", { workspace = "special:terminal" })
        hl.timer(function()
            local special = hl.get_active_special_workspace()
            if not special or special.name ~= "special:terminal" then
                hl.dispatch(hl.dsp.workspace.toggle_special("terminal"))
            end
        end, { timeout = 220, type = "oneshot" })
    else
        hl.dispatch(hl.dsp.workspace.toggle_special("terminal"))
    end
end, { description = "Toggle drop-down terminal scratchpad" })

-- Mouse workspace scroll & window drag/resize
hl.bind(MOD .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }),  { description = "Next workspace on monitor" })
hl.bind(MOD .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }),  { description = "Previous workspace on monitor" })
hl.bind(MOD .. " + mouse:272",  hl.dsp.window.drag(),                 { mouse = true, description = "Drag window" })
hl.bind(MOD .. " + mouse:273",  hl.dsp.window.resize(),               { mouse = true, description = "Resize window" })

-- -----------------------------------------------------------------------------
-- Rice, Bar & Performance Toggles
-- -----------------------------------------------------------------------------
hl.bind(MOD .. " + SHIFT + R", function()
    hl.exec_cmd(apps.waybar)
    toast("Hyprland & Waybar reloaded", c.green, 2000)
    hl.dispatch(hl.dsp.reload_config())
end, { description = "Reload Hyprland config & Waybar" })

hl.bind(MOD .. " + SHIFT + W", hl.dsp.exec_cmd("pkill -SIGUSR1 '^(\\.)?waybar(-wrapped)?$' || " .. apps.waybar), {
    description = "Toggle Waybar visibility",
})

-- Gaming / Performance Mode (SUPER + F12)
local game_mode = false
hl.bind(MOD .. " + F12", function()
    game_mode = not game_mode
    if game_mode then
        hl.config({
            animations = { enabled = false },
            general    = { gaps_in = 0, gaps_out = 0, border_size = 1 },
            decoration = {
                rounding         = 0,
                active_opacity   = 1.0,
                inactive_opacity = 1.0,
                dim_inactive     = false,
                blur             = { enabled = false },
                shadow           = { enabled = false },
                glow             = { enabled = false },
            },
            render = { direct_scanout = 1 },
        })
        toast("Performance / Gaming Mode: ON", c.peach, 2500)
    else
        toast("Performance / Gaming Mode: OFF (Visuals Restored)", c.green, 2500)
        hl.dispatch(hl.dsp.reload_config())
    end
end, { description = "Toggle Gaming / Performance mode" })

-- Zen / No-Gaps Toggle (SUPER + Z)
local zen_mode = false
hl.bind(MOD .. " + Z", function()
    zen_mode = not zen_mode
    if zen_mode then
        hl.config({
            general    = { gaps_in = 0, gaps_out = 0, border_size = 1 },
            decoration = { rounding = 0 },
        })
        toast("Zen Mode: Gaps & Rounding OFF", c.sky, 1800)
    else
        hl.config({
            general    = { gaps_in = 5, gaps_out = 10, border_size = 2 },
            decoration = { rounding = 12 },
        })
        toast("Zen Mode: Restored", c.lavender, 1800)
    end
end, { description = "Toggle Zen (no-gaps) mode" })

-- -----------------------------------------------------------------------------
-- Laptop Hardware Multimedia & Brightness Keys (with live HUD)
-- -----------------------------------------------------------------------------
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd(apps.volume .. " up"),     { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd(apps.volume .. " down"),   { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd(apps.volume .. " mute"),   { locked = true })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd(apps.volume .. " mic"),    { locked = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd(apps.brightness .. " up"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(apps.brightness .. " down"), { locked = true, repeating = true })
