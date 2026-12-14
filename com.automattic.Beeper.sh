#!/bin/bash

# Set `gnome-libsecret` so that Chromium/Electron only use Secret Service, not
# KWallet.
exec zypak-wrapper /app/extra/beepertexts --password-store=gnome-libsecret "$@"
