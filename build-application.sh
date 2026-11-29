#!/usr/bin/env bash
set -euo pipefail

build_dir="$PWD"
dependencies="$build_dir/dependencies"
flutter="$dependencies/flutter"
export PUB_CACHE="$dependencies/pub-cache"
export CARGO_HOME="$build_dir/cargo"
export RUSTUP_HOME="$dependencies/rustup"
export RUSTUP_DIST_SERVER="file://$dependencies/rust-server"
export CARGO_NET_OFFLINE=true
export FLUTTER_SUPPRESS_ANALYTICS=true
export PATH="$flutter/bin:$CARGO_HOME/bin:$PATH"
case "$(uname -m)" in
  x86_64) arch=x64 ;;
  aarch64) arch=arm64 ;;
  *) echo "Unsupported Flutter architecture" >&2; exit 1 ;;
esac

chmod +x "$dependencies/rust-dist/rustup-init"
"$dependencies/rust-dist/rustup-init" -y --no-modify-path --default-toolchain none
rustup toolchain install 1.98.1 --profile minimal --component rust-src --no-self-update
rustup default 1.98.1
sed -i "s@directory = \"cargo/vendor\"@directory = \"$CARGO_HOME/vendor\"@" "$CARGO_HOME/config"
mv "$CARGO_HOME/config" "$CARGO_HOME/config.toml"

cd "$flutter"
cp bin/internal/engine.version bin/cache/engine-dart-sdk.stamp
cp bin/internal/material_fonts.version bin/cache/material_fonts.stamp
cp bin/internal/gradle_wrapper.version bin/cache/gradle_wrapper.stamp
for stamp in engine_stamp flutter_sdk font-subset linux-sdk; do
  cp bin/internal/engine.version "bin/cache/$stamp.stamp"
done
sed -i 's/pub upgrade --suppress-analytics/pub get --offline --enforce-lockfile --suppress-analytics/' bin/internal/shared.sh
install -m644 "$build_dir/flutter-tool.pubspec.lock" packages/flutter_tools/pubspec.lock

plugin_cache="$PUB_CACHE/hosted/pub.dev/flutter_webrtc-1.6.1/third_party/downloads"
install -Dm644 "/app/share/canokey-build/libwebrtc-linux-$arch-release.zip" "$plugin_cache/libwebrtc-linux-$arch-release.zip"
git -C "$PUB_CACHE/hosted/pub.dev/flutter_webrtc-1.6.1" apply "$build_dir/flutter-webrtc-linux-capture-frame.patch"
# Clang 23 diagnoses a global used only by the plugin's Windows texture path.
sed -i '/^apply_standard_settings(${PLUGIN_NAME})/a target_compile_options(${PLUGIN_NAME} PRIVATE -Wno-error=unused-but-set-global)' \
  "$PUB_CACHE/hosted/pub.dev/flutter_webrtc-1.6.1/linux/CMakeLists.txt"

cd "$build_dir/source"
export CARGOKIT_LOCKFILE="$build_dir/cargokit-runner.pubspec.lock"
sed -i '/^# Run pub get if needed\./i sed -e "s@path: \\"../build_tool\\"@path: \\"$BUILD_TOOL_PKG_DIR\\"@" -e "s@relative: true@relative: false@" "$CARGOKIT_LOCKFILE" > pubspec.lock' \
  rust_builder/cargokit/run_build_tool.sh
sed -i 's/pub get --no-precompile/pub get --offline --enforce-lockfile --no-precompile/g' rust_builder/cargokit/run_build_tool.sh

cargo metadata --manifest-path rust/Cargo.toml --locked --offline --format-version 1 > /dev/null
flutter pub get --offline --enforce-lockfile
flutter build linux --release --no-pub
bash "$build_dir/install-bundle.sh" "build/linux/$arch/release/bundle" \
  "$build_dir" macos/Runner/Assets.xcassets/AppIcon.appiconset/icon-256.png LICENSE
