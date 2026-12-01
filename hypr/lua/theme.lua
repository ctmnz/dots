-- =============================================================================
-- Theme & Shared Defaults (OLED Obsidian / Catppuccin Mocha)
-- Single source of truth for Hyprland Lua modules
-- =============================================================================

local M = {}

M.font = {
    main = "Hurmit Nerd Font",
    mono = "FiraCode Nerd Font",
    size = 11,
}

local HOME = os.getenv("HOME") or "/home/daniel"
local SCRIPTS = HOME .. "/.config/hypr/scripts"

M.apps = {
    terminal     = "ghostty",
    alt_terminal = "kitty",
    dropterm     = "ghostty --gtk-single-instance=false --class=com.hypr.dropterm",
    file_manager = "nautilus",
    tui_files    = "ghostty -e yazi",
    browser      = "google-chrome-stable",
    launcher     = SCRIPTS .. "/wofi-launcher.sh",
    powermenu    = SCRIPTS .. "/powermenu.sh",
    keybinds     = SCRIPTS .. "/keybinds-help.sh",
    waybar       = SCRIPTS .. "/waybar-launch.sh",
    volume       = SCRIPTS .. "/volume.sh",
    brightness   = SCRIPTS .. "/brightness.sh",
}

M.monitors = {
    main   = "HDMI-A-3", -- Top: ASUS ROG Strix XG27ACDNG (2560x1440 QD-OLED)
    laptop = "eDP-1",    -- Bottom: Built-in 15.6" 1920x1080@144Hz (centered below)
}

-- Catppuccin Mocha tuned for deep OLED contrast
M.colors = {
    -- Surfaces
    oled_bg  = "0b0c12",
    crust    = "11111b",
    mantle   = "181825",
    base     = "1e1e2e",
    surface0 = "313244",
    surface1 = "45475a",
    surface2 = "585b70",

    -- Text
    text     = "cdd6f4",
    subtext1 = "bac2de",
    subtext0 = "a6adc8",
    overlay0 = "6c7086",

    -- Accents
    lavender = "b4befe",
    blue     = "89b4fa",
    sapphire = "74c7ec",
    sky      = "89dceb",
    teal     = "94e2d5",
    mauve    = "cba6f7",
    pink     = "f5c2e7",
    green    = "a6e3a1",
    yellow   = "f9e2af",
    peach    = "fab387",
    red      = "f38ba8",
}

function M.rgba(hex, alpha)
    return "rgba(" .. hex .. (alpha or "ff") .. ")"
end

function M.rgb(hex)
    return "rgb(" .. hex .. ")"
end

return M
