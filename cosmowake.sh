#!/usr/bin/env sh
set -eu

exec zypak-wrapper /app/extra/cosmowake/cosmowake-desktop \
  --enable-features=UseOzonePlatform \
  --ozone-platform-hint=auto \
  "$@"
