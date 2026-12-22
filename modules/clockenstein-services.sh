# Written by: Claude Code
#
# Sourced by the clockenstein-calendar and clockenstein-clocks launchers.
# The systemd user units can't be used from Flatpak, so start the background
# services here, unless another instance already runs them.
_start_service() {
    case "$(gdbus call --session --dest org.freedesktop.DBus \
        --object-path /org/freedesktop/DBus \
        --method org.freedesktop.DBus.NameHasOwner "$1" 2>/dev/null)" in
        *true*) ;;
        *) "$2" </dev/null & ;;
    esac
}
_start_service org.x.clockenstein.Calendar.Service clockenstein-daemon
_start_service org.x.clockenstein.Calendar.NotificationAgent clockenstein-notification-agent
