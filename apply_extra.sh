#!/bin/bash
set -euo pipefail

bsdtar -xOf coccoc.deb data.tar.xz |
  bsdtar -xf - --strip-components=4 \
    --exclude='./opt/coccoc/browser/chrome-sandbox' \
    ./opt/coccoc/browser
test -x browser
install -m755 /app/bin/coccoc-sandbox-stub chrome-sandbox
rm coccoc.deb
