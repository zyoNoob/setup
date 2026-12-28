#!/bin/bash

# Toggle the Discord scratchpad with whichever client is installed.
# Discord wins when both are present. Each client's binary name doubles as its
# X11 window class, which scratchpad.sh uses to find an existing window.

SCRATCHPAD="$HOME/.config/scripts/scratchpad.sh"

for client in discord vesktop; do
    if command -v "$client" >/dev/null 2>&1; then
        exec "$SCRATCHPAD" "$client" --gui "$client"
    fi
done

notify-send "Discord" "Neither Discord nor Vesktop is installed" 2>/dev/null
exit 1
