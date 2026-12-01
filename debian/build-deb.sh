#!/bin/sh
# Builds the .deb from the sources in this repository.
# Output directory can be changed with OUT (default: parent directory of the repo).
set -e
cd "$(dirname "$0")/.."

make build-release

# pkg-root/usr is generated, only pkg-root/DEBIAN is kept in git
rm -rf debian/pkg-root/usr
make install DESTDIR="$PWD/debian/pkg-root" PREFIX=/usr

version=$(sed -n 's/^Version: //p' debian/pkg-root/DEBIAN/control)
dpkg-deb --root-owner-group --build debian/pkg-root "${OUT:-..}/lact_${version}_amd64.deb"
