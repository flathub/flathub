#!/usr/bin/env bash
set -euo pipefail

build_dir="$PWD"
case "$(uname -m)" in
  x86_64) arch=x64 ;;
  aarch64) arch=arm64 ;;
  *) echo "Unsupported WebRTC architecture" >&2; exit 1 ;;
esac

cd src
mkdir -p libwebrtc out-flatpak
cp -r ../wrapper/{include,src,patches,BUILD.gn,LICENSE,test} libwebrtc/
for patch in custom_audio_source_m150 add_libwebrtc_build_target fix_desktop_capture_compile; do
  git apply --ignore-space-change --ignore-whitespace --whitespace=nowarn "libwebrtc/patches/$patch.patch"
done

cat > out-flatpak/args.gn <<GN
is_debug=false
target_os="linux"
target_cpu="$arch"
clang_base_path="/usr/lib/sdk/llvm23"
clang_use_chrome_plugins=false
enable_rust=false
rtc_rust=false
rtc_enable_protobuf=false
treat_warnings_as_errors=false
use_llvm_libatomic=false
use_custom_libcxx=true
use_custom_libcxx_for_host=true
use_clang_modules=false
rtc_include_tests=true
rtc_build_tools=false
rtc_build_examples=false
rtc_libvpx_build_vp9=true
enable_libaom=true
is_component_build=false
enable_stripping=true
ffmpeg_branding="Chrome"
rtc_use_h264=true
rtc_use_h265=true
rtc_use_pipewire=true
symbol_level=0
enable_iterator_debugging=false
use_rtti=true
rtc_use_x11=true
GN
"$build_dir/gn/gn" gen out-flatpak
ninja -C out-flatpak -j "${FLATPAK_BUILDER_N_JOBS:-4}" libwebrtc

mkdir -p "$build_dir/plugin-archive/libwebrtc/lib"
cp out-flatpak/libwebrtc.so "$build_dir/plugin-archive/libwebrtc/lib/"
cp -r libwebrtc/include libwebrtc/LICENSE "$build_dir/plugin-archive/libwebrtc/"
cd "$build_dir/plugin-archive"
install -d /app/share/canokey-build
cmake -E tar cf "/app/share/canokey-build/libwebrtc-linux-$arch-release.zip" --format=zip -- libwebrtc
