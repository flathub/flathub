#!/usr/bin/env bash
set -euo pipefail
export TMPDIR="${XDG_RUNTIME_DIR}/app/${FLATPAK_ID:-world.scalix.Desktop}"
exec zypak-wrapper /app/scalix/scalix "$@"
