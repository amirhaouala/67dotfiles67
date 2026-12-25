#!/bin/sh
# Applied to the running Hyprland session after wallust regenerates it.
# Sets Hyprland active border to a 2-color gradient and inactive border.

# Ensure HYPRLAND_INSTANCE_SIGNATURE points to a valid active Hyprland socket
if [ -z "$HYPRLAND_INSTANCE_SIGNATURE" ] || [ ! -S "${XDG_RUNTIME_DIR:-/run/user/$(id -u)}/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket.sock" ]; then
    for s in "${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"/hypr/*/.socket.sock; do
        if [ -S "$s" ]; then
            sig=$(basename "$(dirname "$s")")
            if HYPRLAND_INSTANCE_SIGNATURE="$sig" hyprctl instances >/dev/null 2>&1; then
                export HYPRLAND_INSTANCE_SIGNATURE="$sig"
                break
            fi
        fi
    done
fi

hyprctl eval 'hl.config({ general = { col = { active_border = { colors = { "rgba({{color10 | saturate(1.0) | strip}}ee)", "rgba({{color13 | saturate(1.0) | strip}}ee)" }, angle = 45 }, inactive_border = "rgba({{color10 | blend(color12) | strip}}aa)" } } })' >/dev/null 2>&1
