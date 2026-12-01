#!/usr/bin/env bash
set -euo pipefail

ACTION="${1:-up}"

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

case "$ACTION" in
    up)
        wpctl set-mute @DEFAULT_AUDIO_SINK@ 0
        wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+
        ;;
    down)
        wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-
        ;;
    mute)
        wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle
        ;;
    mic)
        wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle
        MIC_STATE=$(wpctl get-volume @DEFAULT_AUDIO_SOURCE@)
        hyprctl dismissnotify 1 >/dev/null 2>&1 || true
        if [[ "$MIC_STATE" == *"[MUTED]"* ]]; then
            hyprctl notify -1 1400 "rgba(f38ba8ff)" "󰍭  Microphone Muted" >/dev/null
        else
            hyprctl notify -1 1400 "rgba(a6e3a1ff)" "󰍬  Microphone Active" >/dev/null
        fi
        exit 0
        ;;
esac

VOL_LINE=$(wpctl get-volume @DEFAULT_AUDIO_SINK@)
VOL_PCT=$(awk '{printf "%d", $2 * 100 + 0.5}' <<< "$VOL_LINE")
BAR=$(make_bar "$VOL_PCT")

hyprctl dismissnotify 1 >/dev/null 2>&1 || true
if [[ "$VOL_LINE" == *"[MUTED]"* ]]; then
    hyprctl notify -1 1400 "rgba(f38ba8ff)" "󰖁  Muted   ${BAR}  ${VOL_PCT}%" >/dev/null
else
    hyprctl notify -1 1400 "rgba(89b4faff)" "󰕾  Volume  ${BAR}  ${VOL_PCT}%" >/dev/null
fi
