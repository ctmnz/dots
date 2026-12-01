#!/usr/bin/env bash
set -euo pipefail

HYPR_DIR="$HOME/.config/hypr"

if pgrep '^(\.)?wofi(-wrapped)?$' >/dev/null 2>&1; then
    pkill '^(\.)?wofi(-wrapped)?$'
    exit 0
fi

cat <<'EOF' | wofi \
    --dmenu \
    --prompt "Hyprland Keybinds" \
    --width 680 \
    --height 520 \
    --cache-file /dev/null \
    --style "$HYPR_DIR/wofi/style.css" >/dev/null || true
SUPER + Q / Return          Open Terminal (Ghostty)
SUPER + SHIFT + Return      Open Alt Terminal (Kitty)
SUPER + Space / R           App Launcher (Wofi)
SUPER + B                   Open Browser (Google Chrome)
SUPER + E                   Open File Manager (Nautilus)
SUPER + SHIFT + E           Open TUI File Manager (Yazi)
SUPER + Esc / M             Power Menu (DPMS, Suspend, Reboot, Shutdown, Logout)
SUPER + /                   Show This Keybinds Cheatsheet

SUPER + C                   Close Active Window
SUPER + SHIFT + C           Force Kill Active Window
SUPER + V                   Toggle Floating Window
SUPER + SHIFT + V           Center Floating Window
SUPER + F                   Toggle Fullscreen
SUPER + SHIFT + F           Toggle Maximize (Keep Waybar)
SUPER + P                   Toggle Pseudotile
SUPER + SHIFT + P           Pin Floating Window
SUPER + T                   Toggle Split Direction
SUPER + G                   Toggle Tabbed Window Group
SUPER + [ / ]               Cycle Tabs in Window Group

SUPER + Arrows / HJKL       Move Focus (Crosses Main Top <-> Laptop Bottom)
SUPER + SHIFT + Arrows/HJKL Swap Windows
SUPER + CTRL + Arrows/HJKL  Resize Active Window
SUPER + ALT + R             Enter Resize Submap (Arrows/HJKL, Esc to Exit)

SUPER + O / Tab             Jump Focus to Other Monitor
SUPER + SHIFT + O           Move Active Window to Other Monitor
SUPER + ALT + Up / K        Focus Main Monitor (HDMI-A-3 Top)
SUPER + ALT + Down / J      Focus Laptop Monitor (eDP-1 Bottom)
SUPER + ALT + SHIFT + Up/Dn Move Active Workspace to Top / Bottom Monitor
SUPER + ALT + S             Swap Active Workspaces Between Monitors

SUPER + 1..5 / 0            Main Monitor Workspaces (1-5, 10)
SUPER + 6..9                Laptop Monitor Workspaces (6-9)
SUPER + SHIFT + 1..0        Move Window to Workspace
SUPER + CTRL + SHIFT + 1..0 Silently Move Window to Workspace
SUPER + S / SHIFT + S       Toggle / Move to Magic Scratchpad
SUPER + ` (Grave)           Toggle Drop-Down Terminal Scratchpad

SUPER + SHIFT + R           Reload Hyprland Config & Restart Waybar
SUPER + SHIFT + W           Toggle Waybar Visibility
SUPER + Z                   Toggle Zen Mode (No Gaps / No Rounding)
SUPER + F12                 Toggle Gaming / Performance Mode
EOF
