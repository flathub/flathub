#!/bin/sh
# The Flatpak's command: the app as the .deb installs it (build/flatpak/com.selectpdf.Editor.yml puts it in /app/lib).
# Each start of a Flatpak has a /tmp of its own; the app's runs find each other (one window, the others hand it their files:
# PdfEditor.Ui/Platform/InstanceChannel.cs) through .NET's pipes and mutexes in the temporary folder, so it is the folder
# Flatpak shares between all runs of the app.
if [ -n "${XDG_RUNTIME_DIR:-}" ] && [ -d "$XDG_RUNTIME_DIR/app/${FLATPAK_ID:-com.selectpdf.Editor}" ]; then
  export TMPDIR="$XDG_RUNTIME_DIR/app/${FLATPAK_ID:-com.selectpdf.Editor}"
fi
exec /app/lib/selectpdf-editor/SelectPdfEditor "$@"
