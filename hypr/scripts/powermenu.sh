#!/usr/bin/env bash
set -euo pipefail

HYPR_DIR="$HOME/.config/hypr"

if pgrep '^(\.)?wofi(-wrapped)?$' >/dev/null 2>&1; then
    pkill '^(\.)?wofi(-wrapped)?$'
    exit 0
fi

CHOICE=$(printf '%s\n' \
    "󰌾  Display Off (DPMS)" \
    "󰤄  Suspend" \
    "󰜉  Reboot" \
    "⏻  Shutdown" \
    "󰍃  Logout (Exit Hyprland)" \
    | wofi \
        --dmenu \
        --prompt "Power Menu" \
        --width 340 \
        --height 275 \
        --cache-file /dev/null \
        --style "$HYPR_DIR/wofi/style.css" || true)

case "$CHOICE" in
    *"Display Off"*)
        sleep 0.3
        hyprctl eval 'hl.dispatch(hl.dsp.dpms("off"))'
        ;;
    *"Suspend"*)
        systemctl suspend
        ;;
    *"Reboot"*)
        systemctl reboot
        ;;
    *"Shutdown"*)
        systemctl poweroff
        ;;
    *"Logout"*)
        hyprctl eval 'hl.dispatch(hl.dsp.exit())'
        ;;
esac
