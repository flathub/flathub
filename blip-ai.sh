#!/bin/sh
# Preload Blip's fontconfig shim (see reply to review).
export LD_PRELOAD="/app/main/libblip-fc-preinit.so${LD_PRELOAD:+:$LD_PRELOAD}"
# Electron 37 does not pick Wayland on its own; let it choose Wayland when available, X11 otherwise.
exec zypak-wrapper.sh /app/main/blip-ai --ozone-platform-hint=auto --enable-features=WaylandWindowDecorations "$@"
