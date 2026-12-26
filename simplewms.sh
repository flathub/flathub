#!/bin/sh
set -eu

# Flatpak manages application updates; disable built-in self-updater inside the sandbox.
export AutoUpdate__Enabled=false

DATA_ROOT="${XDG_DATA_HOME:-$HOME/.local/share}/Beetech/SimpleWms"
mkdir -p "$DATA_ROOT/Data" "$DATA_ROOT/Logs" "$DATA_ROOT/Reports"

if [ "${1:-}" = "--configure" ]; then
    shift
    exec /app/extra/install-simplewms.sh "$@"
fi

cd /app/extra
exec /app/extra/Beetech.SimpleWms.Desktop "$@"
