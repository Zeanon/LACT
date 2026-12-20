#!/bin/sh
# Builds LACT as a .deb into ./bin and installs it (reinstalls if the version is unchanged).
set -e
cd "$(dirname "$0")"

mkdir -p bin
rm -f bin/lact_*_amd64.deb
OUT="$PWD/bin" debian/build-deb.sh
sudo apt install --reinstall "$PWD"/bin/lact_*_amd64.deb
