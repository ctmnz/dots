#!/usr/bin/env bash
set -euo pipefail

HYPR_DIR="$HOME/.config/hypr"

# Stop any running waybar instances cleanly (handles NixOS .waybar-wrapped comm)
pkill '^(\.)?waybar(-wrapped)?$' 2>/dev/null || true
for _ in 1 2 3 4 5; do
    pgrep '^(\.)?waybar(-wrapped)?$' >/dev/null 2>&1 || break
    sleep 0.1
done

setsid -d waybar \
    -c "$HYPR_DIR/waybar/config.jsonc" \
    -s "$HYPR_DIR/waybar/style.css" \
    </dev/null >/tmp/waybar.log 2>&1 &
