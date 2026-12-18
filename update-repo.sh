#!/bin/sh
# Regenerates the repo index. Run this inside the repo folder after adding/changing any .deb in debs/.
# Needs dpkg-scanpackages (Linux: apt install dpkg-dev | Mac: brew install dpkg) and bzip2.
cd "$(dirname "$0")"
dpkg-scanpackages -m debs /dev/null > Packages
gzip -9c Packages > Packages.gz
bzip2 -9kf Packages
cat > Release <<REL
Origin: daidtech
Label: daidtech
Suite: stable
Version: 1.0
Codename: ios
Architectures: iphoneos-arm
Components: main
Description: Fixes for the old iOS 6 Wikipedia app
REL
echo "Repo index updated."
