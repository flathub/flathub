#!/bin/sh
# Flatpak entry point: zypak keeps the Chromium sandbox working inside the
# Flatpak sandbox, and Electron looks for its app in /app/main/resources/app.
export TMPDIR="$XDG_RUNTIME_DIR/app/$FLATPAK_ID"
exec zypak-wrapper /app/main/electron "$@"
