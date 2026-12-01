-- =============================================================================
-- Look & Feel, Decorations, Layouts, Cursor & Rendering
-- =============================================================================

local theme = require("lua.theme")
local c = theme.colors

hl.config({
    general = {
        gaps_in         = 5,
        gaps_out        = 10,
        gaps_workspaces = 20,
        border_size     = 2,

        col = {
            active_border = {
                colors = {
                    theme.rgba(c.lavender, "ff"),
                    theme.rgba(c.sky,      "ff"),
                    theme.rgba(c.mauve,    "ff"),
                },
                angle = 45,
            },
            inactive_border       = theme.rgba(c.surface0, "aa"),
            nogroup_border_active = theme.rgba(c.peach,    "ff"),
            nogroup_border        = theme.rgba(c.surface0, "aa"),
        },

        resize_on_border         = true,
        extend_border_grab_area  = 14,
        hover_icon_on_border     = true,
        allow_tearing            = false,
        layout                   = "dwindle",

        snap = {
            enabled        = true,
            window_gap     = 10,
            monitor_gap    = 10,
            border_overlap = false,
            respect_gaps   = true,
        },
    },

    decoration = {
        rounding       = 12,
        rounding_power = 2.5,

        active_opacity     = 0.98,
        inactive_opacity   = 0.90,
        fullscreen_opacity = 1.0,

        dim_inactive = true,
        dim_strength = 0.08,
        dim_special  = 0.35,

        shadow = {
            enabled        = true,
            range          = 18,
            render_power   = 3,
            sharp          = false,
            color          = theme.rgba(c.oled_bg, "cc"),
            color_inactive = theme.rgba(c.oled_bg, "88"),
            offset         = { 0, 4 },
            scale          = 0.98,
        },

        glow = {
            enabled        = true,
            range          = 14,
            render_power   = 3,
            color          = theme.rgba(c.lavender, "44"),
            color_inactive = theme.rgba(c.surface0, "00"),
        },

        blur = {
            enabled           = true,
            size              = 6,
            passes            = 3,
            new_optimizations = true,
            ignore_opacity    = true,
            xray              = false,
            noise             = 0.015,
            contrast          = 0.95,
            brightness        = 0.85,
            vibrancy          = 0.22,
            vibrancy_darkness = 0.10,
            special           = true,
            popups            = true,
            popups_ignorealpha = 0.2,
        },
    },

    group = {
        insert_after_current = true,
        focus_removed_window = true,
        col = {
            border_active          = theme.rgba(c.mauve,    "ee"),
            border_inactive        = theme.rgba(c.surface0, "aa"),
            border_locked_active   = theme.rgba(c.peach,    "ee"),
            border_locked_inactive = theme.rgba(c.surface1, "aa"),
        },
        groupbar = {
            enabled             = true,
            disable_when_only   = true,
            font_family         = theme.font.main,
            font_size           = 10,
            height              = 20,
            rounding            = 6,
            gradients           = true,
            gradient_rounding   = 6,
            render_titles       = true,
            indicator_height    = 0,
            gaps_in             = 3,
            gaps_out            = 4,
            text_color          = theme.rgba(c.oled_bg, "ff"),
            text_color_inactive = theme.rgba(c.subtext0, "ee"),
            col = {
                active          = theme.rgba(c.lavender, "ee"),
                inactive        = theme.rgba(c.base,     "cc"),
                locked_active   = theme.rgba(c.peach,    "ee"),
                locked_inactive = theme.rgba(c.mantle,   "cc"),
            },
        },
    },

    dwindle = {
        preserve_split       = true,
        smart_split          = false,
        smart_resizing       = true,
        special_scale_factor = 0.88,
    },

    master = {
        new_status           = "slave",
        mfact                = 0.55,
        smart_resizing       = true,
        special_scale_factor = 0.88,
    },

    scrolling = {
        fullscreen_on_one_column = true,
    },

    misc = {
        force_default_wallpaper      = 0,
        disable_hyprland_logo        = true,
        disable_splash_rendering     = true,
        background_color             = theme.rgb(c.oled_bg),
        font_family                  = theme.font.main,
        splash_font_family           = theme.font.main,
        vrr                          = 1,
        mouse_move_enables_dpms      = true,
        key_press_enables_dpms       = true,
        animate_manual_resizes       = true,
        animate_mouse_windowdragging = true,
        focus_on_activate            = true,
        mouse_move_focuses_monitor   = true,
        close_special_on_empty       = true,
        enable_swallow               = false,
        middle_click_paste           = false,
        new_float_force_onscreen     = 1,
    },

    layers = {
        allow_new_top_layers_over_existing_fullscreen = true,
    },

    binds = {
        workspace_back_and_forth          = true,
        allow_workspace_cycles            = true,
        hide_special_on_workspace_change  = true,
        window_direction_monitor_fallback = true,
    },

    cursor = {
        default_monitor          = theme.monitors.main,
        enable_hyprcursor        = true,
        no_hardware_cursors      = 2, -- Auto-disable hardware cursors on NVIDIA
        sync_gsettings_theme     = true,
        inactive_timeout         = 6,
        warp_on_change_workspace = 1,
        warp_on_monitor_change   = 1,
    },

    opengl = {
        nvidia_anti_flicker = true,
    },

    xwayland = {
        enabled            = true,
        force_zero_scaling = true,
    },

    ecosystem = {
        no_update_news  = true,
        no_donation_nag = true,
    },
})
