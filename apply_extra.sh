#!/bin/sh
set -eu

# Flatpak runs this at installation time; only /app/extra is writable.
cd /app/extra
tar --extract --gzip --file=BandBinder-linux-x64.tar.gz --no-same-owner
rm -- BandBinder-linux-x64.tar.gz
