#!/usr/bin/env bash
set -euo pipefail

ACTION="${1:-up}"
STEP_PCT=5

make_bar() {
    local pct="$1"
    local filled=$(( (pct + 5) / 10 ))
    [[ "$filled" -gt 10 ]] && filled=10
    [[ "$filled" -lt 0 ]] && filled=0
    local empty=$(( 10 - filled ))
    local bar=""
    for ((i = 0; i < filled; i++)); do bar+="━"; done
    for ((i = 0; i < empty; i++)); do bar+="─"; done
    printf '%s' "$bar"
}

# Find backlight device (defaults to nvidia_wmi_ec_backlight on this laptop)
BL_DIR=""
if [[ -d /sys/class/backlight/nvidia_wmi_ec_backlight ]]; then
    BL_DIR="/sys/class/backlight/nvidia_wmi_ec_backlight"
else
    BL_DIR=$(find /sys/class/backlight -mindepth 1 -maxdepth 1 2>/dev/null | head -n 1 || true)
fi

if [[ -z "$BL_DIR" ]]; then
    exit 0
fi

BL_DEV=$(basename "$BL_DIR")
CUR=$(cat "$BL_DIR/brightness")
MAX=$(cat "$BL_DIR/max_brightness")
STEP=$(( (MAX * STEP_PCT + 50) / 100 ))
[[ "$STEP" -lt 1 ]] && STEP=1

if [[ "$ACTION" == "up" ]]; then
    NEW=$(( CUR + STEP ))
    [[ "$NEW" -gt "$MAX" ]] && NEW="$MAX"
else
    NEW=$(( CUR - STEP ))
    MIN=$(( MAX / 50 ))
    [[ "$MIN" -lt 1 ]] && MIN=1
    [[ "$NEW" -lt "$MIN" ]] && NEW="$MIN"
fi

if command -v brightnessctl >/dev/null 2>&1; then
    brightnessctl -d "$BL_DEV" set "$NEW" >/dev/null
else
    busctl call org.freedesktop.login1 \
        /org/freedesktop/login1/session/auto \
        org.freedesktop.login1.Session SetBrightness \
        ssu backlight "$BL_DEV" "$NEW" >/dev/null
fi

PCT=$(( (NEW * 100 + MAX / 2) / MAX ))
BAR=$(make_bar "$PCT")
hyprctl dismissnotify 1 >/dev/null 2>&1 || true
hyprctl notify -1 1400 "rgba(f9e2afff)" "󰃠  Brightness  ${BAR}  ${PCT}%" >/dev/null
