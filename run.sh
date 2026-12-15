
#!/bin/bash
set -e

APP_NAME="Mine-imator"
SOURCE="/app/opt/Mine-imator"
DEST="$XDG_DATA_HOME/Mine-imator"

# Ensure the writable data directory exists.
mkdir -p "$XDG_DATA_HOME"

# Update the writable copy when the packaged version changes.
VERSION_FILE="$DEST/.flatpak-version"
NEW_VERSION="2.1-pre-release-1"

if [ ! -x "$DEST/Mine-imator" ] || \
   [ ! -f "$VERSION_FILE" ] || \
   [ "$(cat "$VERSION_FILE")" != "$NEW_VERSION" ]; then

    echo "Installing/updating Mine-imator..."

    TEMP="$XDG_DATA_HOME/Mine-imator-new"
    rm -rf "$TEMP"
    mkdir -p "$TEMP"

    cp -a "$SOURCE/." "$TEMP/"

    echo "$NEW_VERSION" > "$TEMP/.flatpak-version"

    # Replace the previous installation.
    rm -rf "$DEST"
    mv "$TEMP" "$DEST"
fi

# Launch Mine-imator from its writable location.
cd "$DEST"
exec "$DEST/Mine-imator" "$@"

