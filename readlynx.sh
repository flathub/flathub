#!/bin/sh
# Flatpak entry point — installed as /app/bin/readlynx, the manifest's
# `command`.
#
# zypak (from org.electronjs.Electron2.BaseApp) redirects Chromium's sandbox
# calls into the Flatpak sandbox itself: a sandboxed app cannot ship the
# setuid chrome-sandbox helper Electron would otherwise require at startup.
#
# TMPDIR keeps Electron's scratch files in the per-app runtime dir instead of
# the shared /tmp.
export TMPDIR="$XDG_RUNTIME_DIR/app/$FLATPAK_ID"
exec zypak-wrapper.sh /app/lib/io.github.regestea.ReadLynx/readlynx "$@"
