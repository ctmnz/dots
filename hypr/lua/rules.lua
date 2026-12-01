-- =============================================================================
-- Window Rules & Layer Rules
-- =============================================================================

-- Ignore unsolicited maximize requests from apps
hl.window_rule({
    name           = "suppress-maximize-events",
    match          = { class = ".*" },
    suppress_event = "maximize",
})

-- Fix XWayland empty dragging tooltips/ghosts
hl.window_rule({
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_focus = true,
})

-- Hyprland-run floating helper
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },
    move  = "20 monitor_h-120",
    float = true,
})

-- -----------------------------------------------------------------------------
-- Clarity, Opacity & Idle-Inhibit Rules
-- Terminals get subtle glassmorphism; browsers, video & games stay crisp opaque
-- -----------------------------------------------------------------------------
hl.window_rule({
    name    = "terminal-glass",
    match   = { class = "^(com\\.mitchellh\\.ghostty|kitty|com\\.hypr\\.dropterm|com\\.hypr\\.floating-tui)$" },
    opacity = "0.93 override 0.85 override",
})

hl.window_rule({
    name         = "browsers-opaque",
    match        = { class = "^(google-chrome|firefox|[Bb]rave-browser)$" },
    opacity      = "1.0 override 0.96 override",
    idle_inhibit = "fullscreen",
})

hl.window_rule({
    name    = "editors-crisp",
    match   = { class = "^([Cc]ode|code-url-handler|jetbrains-.*|obsidian|antigravity)$" },
    opacity = "0.98 override 0.94 override",
})

hl.window_rule({
    name         = "media-and-games-opaque",
    match        = { class = "^(mpv|vlc|steam_app_.*|gamescope|Godot)$" },
    opacity      = "1.0 override 1.0 override",
    idle_inhibit = "fullscreen",
})

-- -----------------------------------------------------------------------------
-- Drop-Down Terminal & Floating TUI Popups (from Waybar / Keybinds)
-- -----------------------------------------------------------------------------
hl.window_rule({
    name   = "dropdown-terminal",
    match  = { class = "^(com\\.hypr\\.dropterm|dropterm)$" },
    float  = true,
    center = true,
    size   = "78% 65%",
})

hl.window_rule({
    name   = "floating-tui-popups",
    match  = { class = "^(com\\.hypr\\.floating-tui|floating-tui)$" },
    float  = true,
    center = true,
    size   = "960 640",
})

-- -----------------------------------------------------------------------------
-- Floating Utilities, Dialogs & Picture-in-Picture
-- -----------------------------------------------------------------------------
hl.window_rule({
    name              = "picture-in-picture",
    match             = { title = "^(Picture[- ]in[- ]Picture)$" },
    float             = true,
    pin               = true,
    keep_aspect_ratio = true,
    size              = "640 360",
    move              = "monitor_w-660 monitor_h-380",
    opacity           = "1.0 override 1.0 override",
})

hl.window_rule({
    name   = "float-system-utilities",
    match  = { class = "^(nwg-look|hyprland-share-picker|xdg-desktop-portal-gtk|org\\.gnome\\.clocks|org\\.gnome\\.Snapshot)$" },
    float  = true,
    center = true,
})

hl.window_rule({
    name   = "float-file-dialogs",
    match  = { title = "^(Open File|Open Folder|Save File|Save As|Select Files|Choose Files|File Upload|Confirm to replace files|File Operation Progress).*$" },
    float  = true,
    center = true,
    size   = "920 620",
})

-- -----------------------------------------------------------------------------
-- Layer Rules (Frosted glass blur on Waybar & Wofi)
-- -----------------------------------------------------------------------------
hl.layer_rule({
    name         = "waybar-glass",
    match        = { namespace = "^waybar$" },
    blur         = true,
    ignore_alpha = 0.25,
})

hl.layer_rule({
    name         = "wofi-glass",
    match        = { namespace = "^wofi$" },
    blur         = true,
    ignore_alpha = 0.25,
    dim_around   = true,
})
