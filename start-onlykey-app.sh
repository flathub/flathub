#!/bin/sh
# desktopBg.cjs polls tray-command.json, use the first dir we can write to
case " $* " in
  *" --hidden "*) ;;
  *)
    cmd="$(printf '{"command":"show","ts":%s}' "$(date +%s%3N)")"
    for dir in "${HOME}/.config/OnlyKey/app-tmp" "${TMPDIR:-/tmp}/onlykey-app"; do
      if mkdir -p "$dir" 2>/dev/null && printf '%s\n' "$cmd" > "$dir/tray-command.json" 2>/dev/null; then
        break
      fi
    done
    ;;
esac
# On a Wayland session, start NW.js on Wayland rather than through XWayland
if [ -n "$WAYLAND_DISPLAY" ]; then
  set -- --ozone-platform=wayland "$@"
fi
exec zypak-wrapper /app/lib/onlykey/nw /app/lib/onlykey "$@"
