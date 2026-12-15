#!/bin/sh
set -e
export NOTERECALL_DATA="${HOME}/NoteRecall"
export NOTERECALL_HOME="${XDG_CONFIG_HOME:-$HOME/.config}/noterecall"
export WEBKIT_DISABLE_DMABUF_RENDERER="${WEBKIT_DISABLE_DMABUF_RENDERER:-1}"
exec /app/extra/usr/bin/noterecall-desktop "$@"
