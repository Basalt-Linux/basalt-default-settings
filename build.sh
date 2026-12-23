#!/bin/sh
set -e
cd "$(dirname "$0")"
dpkg-buildpackage -us -uc -b
mkdir -p debs
mv -f ../basalt-default-settings_*.deb debs/ 2>/dev/null || true
