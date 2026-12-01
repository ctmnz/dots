-- =============================================================================
-- High-Refresh Animations & Physics Curves (Tuned for 144Hz / 180Hz)
-- =============================================================================

hl.config({
    animations = {
        enabled              = true,
        workspace_wraparound = false,
    },
})

-- Bezier curves
hl.curve("easeOutQuint",  { type = "bezier", points = { { 0.23, 1.00 }, { 0.32, 1.00 } } })
hl.curve("smoothOut",     { type = "bezier", points = { { 0.36, 0.00 }, { 0.66, -0.56 } } })
hl.curve("smoothIn",      { type = "bezier", points = { { 0.25, 1.00 }, { 0.50, 1.00 } } })
hl.curve("overshot",      { type = "bezier", points = { { 0.05, 0.90 }, { 0.10, 1.05 } } })
hl.curve("fluent",        { type = "bezier", points = { { 0.10, 0.90 }, { 0.10, 1.00 } } })
hl.curve("linear",        { type = "bezier", points = { { 0.00, 0.00 }, { 1.00, 1.00 } } })
hl.curve("quick",         { type = "bezier", points = { { 0.15, 0.00 }, { 0.10, 1.00 } } })

-- Spring physics
hl.curve("snappySpring",  { type = "spring", mass = 1.0, stiffness = 320.0, damping = 28.0 })
hl.curve("softSpring",    { type = "spring", mass = 1.0, stiffness = 240.0, damping = 25.0 })

-- Window & Border animations
hl.animation({ leaf = "global",        enabled = true, speed = 8,    bezier = "easeOutQuint" })
hl.animation({ leaf = "border",        enabled = true, speed = 5,    bezier = "easeOutQuint" })
hl.animation({ leaf = "borderangle",   enabled = true, speed = 60,   bezier = "linear",       style = "loop" })

hl.animation({ leaf = "windows",       enabled = true, speed = 4.5,  spring = "snappySpring" })
hl.animation({ leaf = "windowsIn",     enabled = true, speed = 4.0,  spring = "snappySpring", style = "popin 84%" })
hl.animation({ leaf = "windowsOut",    enabled = true, speed = 2.2,  bezier = "smoothOut",    style = "popin 84%" })
hl.animation({ leaf = "windowsMove",   enabled = true, speed = 4.5,  spring = "softSpring" })

-- Fade animations
hl.animation({ leaf = "fade",          enabled = true, speed = 3.0,  bezier = "quick" })
hl.animation({ leaf = "fadeIn",        enabled = true, speed = 2.0,  bezier = "smoothIn" })
hl.animation({ leaf = "fadeOut",       enabled = true, speed = 1.8,  bezier = "smoothOut" })
hl.animation({ leaf = "fadeDim",       enabled = true, speed = 3.0,  bezier = "quick" })

-- Layer animations (Waybar, Wofi, overlays)
hl.animation({ leaf = "layers",        enabled = true, speed = 3.5,  bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true, speed = 3.2,  bezier = "overshot",     style = "popin 88%" })
hl.animation({ leaf = "layersOut",     enabled = true, speed = 1.8,  bezier = "smoothOut",    style = "popin 88%" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 2.0,  bezier = "smoothIn" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.5,  bezier = "smoothOut" })

-- Workspace animations
hl.animation({ leaf = "workspaces",        enabled = true, speed = 4.0, bezier = "fluent",       style = "slide" })
hl.animation({ leaf = "workspacesIn",      enabled = true, speed = 3.5, bezier = "fluent",       style = "slide" })
hl.animation({ leaf = "workspacesOut",     enabled = true, speed = 3.5, bezier = "fluent",       style = "slide" })
hl.animation({ leaf = "specialWorkspace",  enabled = true, speed = 4.0, bezier = "easeOutQuint", style = "slidevert" })

hl.animation({ leaf = "zoomFactor",        enabled = true, speed = 6.0, bezier = "quick" })
