#!/bin/sh
exec zypak-wrapper /app/stoat-desktop/stoat-desktop \
  --enable-features=WebRtcPipeWireCamera \
  "$@"
