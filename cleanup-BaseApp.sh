#!/bin/sh
set -eu

rm -rf /app/include/wpe-webkit-2.0
rm -f /app/lib/pkgconfig/wpe-webkit-2.0.pc \
      /app/lib/pkgconfig/wpe-web-process-extension-2.0.pc \
      /app/lib/pkgconfig/wpe-platform-2.0.pc \
      /app/lib/pkgconfig/wpe-platform-headless-2.0.pc
rm -f /app/cleanup-BaseApp.sh
