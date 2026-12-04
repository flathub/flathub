#!/bin/sh

export CHROME_DESKTOP=fr.lecturecitoyenne.LectureCitoyenne.desktop

exec zypak-wrapper /app/lecture-citoyenne/lecture-citoyenne \
  --ozone-platform-hint=auto \
  --enable-wayland-ime \
  "$@"
