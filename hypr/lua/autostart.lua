-- =============================================================================
-- Autostart Services
-- =============================================================================

local theme = require("lua.theme")

hl.on("hyprland.start", function()
    hl.exec_cmd(theme.apps.waybar)
end)
