#!/bin/sh

set -eu

bsdtar -Oxf cliq.deb data.tar.xz | bsdtar --no-same-owner -xf -
mv opt/Cliq .
rm -f Cliq/chrome-sandbox
FLATPAK_ID=com.zoho.cliq patch-electron-desktop-filename Cliq/resources/app.asar
chmod -R a-s,go+rX,go-w Cliq
rm -rf cliq.deb opt usr
