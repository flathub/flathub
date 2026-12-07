#!/usr/bin/env sh
set -eu
export LD_LIBRARY_PATH="/app/extra/sora:${LD_LIBRARY_PATH:-}"
exec /app/extra/sora/sora-app --no-sandbox --no-zygote "$@"
