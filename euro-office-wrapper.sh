#!/bin/sh
set -eu

# The vendor launcher shipped in the .tar.xz hardcodes its install prefix as
# /opt/euro-office/euro-office. So recreate the prefix as a symlink and run
# that launcher unchanged. The payload on disk is not modified.

mkdir -p /opt/euro-office
ln -sfn /app/euro-office /opt/euro-office/euro-office

# Run the vendor's launcher unmodified.
exec /bin/sh /app/bin/euro-office-euro-office "$@"
