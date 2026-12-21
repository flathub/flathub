#!/bin/sh
# Electron 37 does not pick Wayland on its own; let it choose Wayland when available, X11 otherwise.
exec zypak-wrapper.sh /app/main/blip-ai --ozone-platform-hint=auto --enable-features=WaylandWindowDecorations "$@"
