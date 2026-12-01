-- =============================================================================
-- Dual-Monitor Stacked Layout & Workspace Pinning
--
-- Physical arrangement:
--     ┌──────────────────────────────────────┐
--     │   HDMI-A-3 (ASUS XG27ACDNG OLED)     │  0x0       (2560x1440 @ 180Hz)
--     └──────┬────────────────────────┬──────┘
--            │   eDP-1 (Laptop)       │         320x1440  (1920x1080 @ 144Hz)
--            └────────────────────────┘
--   Horizontal center offset: (2560 - 1920) / 2 = 320
-- =============================================================================

local theme = require("lua.theme")
local MAIN   = theme.monitors.main
local LAPTOP = theme.monitors.laptop

-- Top / Main Monitor: ASUS ROG Strix XG27ACDNG (27" 1440p QD-OLED)
-- Note: Using 179.96Hz for reliable HDMI bandwidth; change to "2560x1440@359.98"
--       if your HDMI 2.1 cable/port runs full 360Hz cleanly.
hl.monitor({
    output   = MAIN,
    mode     = "2560x1440@179.96",
    position = "0x0",
    scale    = 1,
})

-- Bottom / Laptop Monitor: AU Optronics 15.6" 1080p 144Hz (VRR capable)
hl.monitor({
    output   = LAPTOP,
    mode     = "1920x1080@144",
    position = "320x1440",
    scale    = 1,
    vrr      = 1, -- VRR in fullscreen
})

-- Fallback for any other external display plugged in on the go
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = 1,
})

-- -----------------------------------------------------------------------------
-- Workspace Pinning & Persistence
--   Workspaces 1-5 + 10 -> Main monitor (top)
--   Workspaces 6-9      -> Laptop monitor (bottom)
-- -----------------------------------------------------------------------------
for ws = 1, 5 do
    hl.workspace_rule({
        workspace  = tostring(ws),
        monitor    = MAIN,
        default    = (ws == 1),
        persistent = true,
    })
end

for ws = 6, 9 do
    hl.workspace_rule({
        workspace  = tostring(ws),
        monitor    = LAPTOP,
        default    = (ws == 6),
        persistent = true,
    })
end

hl.workspace_rule({
    workspace = "10",
    monitor   = MAIN,
})

-- -----------------------------------------------------------------------------
-- Laptop Lid Switch Handling
-- Clamshell mode: if external monitor is connected when lid closes, turn off eDP-1.
-- Re-enable eDP-1 in its centered bottom position when lid opens.
-- -----------------------------------------------------------------------------
hl.bind("switch:on:Lid Switch", function()
    local monitors = hl.get_monitors()
    if #monitors > 1 then
        hl.monitor({ output = LAPTOP, disabled = true })
    end
end, { locked = true })

hl.bind("switch:off:Lid Switch", function()
    hl.monitor({
        output   = LAPTOP,
        mode     = "1920x1080@144",
        position = "320x1440",
        scale    = 1,
        vrr      = 1,
    })
end, { locked = true })
