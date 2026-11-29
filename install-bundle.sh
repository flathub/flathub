#!/usr/bin/env bash
set -euo pipefail

bundle_dir="$1"
metadata_dir="$2"
icon_path="$3"
license_path="$4"
app_id=org.canokeys.console

mkdir -p /app/bin /app/canokey-console
cp -a "$bundle_dir/." /app/canokey-console/
ln -s ../canokey-console/canokey-console /app/bin/canokey-console
install -Dm644 "$metadata_dir/$app_id.desktop" "/app/share/applications/$app_id.desktop"
install -Dm644 "$metadata_dir/$app_id.metainfo.xml" "/app/share/metainfo/$app_id.metainfo.xml"
install -Dm644 "$icon_path" "/app/share/icons/hicolor/256x256/apps/$app_id.png"
install -Dm644 "$license_path" "/app/share/licenses/$app_id/LICENSE"
