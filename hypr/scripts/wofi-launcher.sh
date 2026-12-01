#!/usr/bin/env bash
set -euo pipefail

HYPR_DIR="$HOME/.config/hypr"

if pgrep '^(\.)?wofi(-wrapped)?$' >/dev/null 2>&1; then
    pkill '^(\.)?wofi(-wrapped)?$'
    exit 0
fi

exec wofi \
    --show drun \
    --conf "$HYPR_DIR/wofi/config" \
    --style "$HYPR_DIR/wofi/style.css"
