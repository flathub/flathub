#!/bin/sh
# Runs once at install (and at each update) inside the sandbox: unpacks the release tarball that
# Flatpak downloaded from solidso.com (extra-data) and keeps only the program.
set -eu
tar -xJf solidso.tar.xz
mkdir -p bin
mv solidso-*-linux-x86_64/usr/bin/solidso bin/solidso
mkdir -p doc
cp -R solidso-*-linux-x86_64/usr/share/doc/solidso/. doc/
rm -rf solidso.tar.xz solidso-*-linux-x86_64
