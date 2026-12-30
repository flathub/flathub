#!/bin/sh
set -e
# Notes from before the rename stay where they are: inside the sandbox the two folders are separate mounts
if [ -e "${HOME}/NoteRecall/noterecall.db" ] && [ ! -e "${HOME}/NoteHandoff/noterecall.db" ]; then
  export NOTERECALL_DATA="${HOME}/NoteRecall"
else
  export NOTERECALL_DATA="${HOME}/NoteHandoff"
fi
# Font rules that work inside the sandbox; without them Chinese text loses its top (see fonts.conf)
export FONTCONFIG_FILE=/app/share/noterecall/fonts.conf
export NOTERECALL_HOME="${XDG_CONFIG_HOME:-$HOME/.config}/noterecall"
export WEBKIT_DISABLE_DMABUF_RENDERER="${WEBKIT_DISABLE_DMABUF_RENDERER:-1}"
exec /app/desktop/usr/bin/noterecall-desktop "$@"
