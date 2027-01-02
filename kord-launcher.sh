#!/usr/bin/env bash
set -euo pipefail
APP_HOME="/app/share/kord"
JAVA_BIN="/app/jre/bin/java"
cd "$APP_HOME"
exec "$JAVA_BIN" \
  -Dkord.home="$APP_HOME" \
  -Djava.awt.headless=false \
  -XX:+UseZGC \
  -Xms512m \
  -Xmx2048m \
  -cp "$APP_HOME/lib/*" \
  com.buddha.kord.MainKt "$@"
