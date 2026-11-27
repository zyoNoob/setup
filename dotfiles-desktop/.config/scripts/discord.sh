#!/bin/bash

# Toggle the Discord scratchpad with whichever client is installed.
# Vesktop wins when both are present. Each client's binary name doubles as its
# X11 window class, which scratchpad.sh uses to find an existing window.

SCRATCHPAD="$HOME/.config/scripts/scratchpad.sh"

for client in vesktop discord; do
    if command -v "$client" >/dev/null 2>&1; then
        exec "$SCRATCHPAD" "$client" --gui "$client"
    fi
done

notify-send "Discord" "Neither Vesktop nor Discord is installed" 2>/dev/null
exit 1
