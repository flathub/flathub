#!/bin/sh
# Flatpak launcher. Arbora is a file manager: it uses the user's real XDG
# directories (the same settings, applications and MIME defaults as a native
# install), not the per-app ones under ~/.var/app, and a temporary directory
# the host's tools can also read at the same path.
export XDG_CONFIG_HOME="${HOST_XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_DATA_HOME="${HOST_XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_CACHE_HOME="${HOST_XDG_CACHE_HOME:-$HOME/.cache}"
export XDG_STATE_HOME="${HOST_XDG_STATE_HOME:-$HOME/.local/state}"
export TMPDIR="$XDG_CACHE_HOME/arbora/tmp"
# The runtime's fonts without web fonts, which hang WebKit (see fonts.conf).
export FONTCONFIG_FILE="${FONTCONFIG_FILE:-/app/etc/fonts/arbora.conf}"
mkdir -p "$TMPDIR"
exec /app/libexec/arbora "$@"
