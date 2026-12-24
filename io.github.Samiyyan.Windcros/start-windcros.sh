#!/bin/sh
# Windcros Flatpak launcher: Electron's Chromium sandbox is provided by zypak
# inside the Flatpak sandbox.
ZYPAK_BIN="${ZYPAK_BIN:-zypak-wrapper.sh}"
if command -v "$ZYPAK_BIN" >/dev/null 2>&1; then
  exec "$ZYPAK_BIN" /app/windcros/windcros "$@"
else
  exec /app/windcros/windcros --no-sandbox "$@"
fi
