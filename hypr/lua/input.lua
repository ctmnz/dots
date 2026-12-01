-- =============================================================================
-- Input, Touchpad, Mouse & Gestures
-- =============================================================================

hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        numlock_by_default = true,
        repeat_rate        = 35,
        repeat_delay       = 250,

        follow_mouse       = 1,
        mouse_refocus      = true,
        sensitivity        = 0,
        accel_profile      = "flat",

        touchpad = {
            natural_scroll       = true,
            disable_while_typing = true,
            tap_to_click         = true,
            tap_and_drag         = true,
            clickfinger_behavior = true,
            scroll_factor        = 0.6,
        },
    },

    gestures = {
        workspace_swipe_distance     = 260,
        workspace_swipe_cancel_ratio = 0.3,
        workspace_swipe_create_new   = true,
    },
})

-- 3-finger horizontal swipe to switch workspaces on laptop touchpad
hl.gesture({
    fingers   = 3,
    direction = "horizontal",
    action    = "workspace",
})

-- Per-device tuning for Logitech MX Master 3 (standard mouse scroll)
hl.device({
    name           = "logitech-mx-master-3-for-mac-1",
    sensitivity    = 0,
    accel_profile  = "flat",
    natural_scroll = false,
})
