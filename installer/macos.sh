#!/bin/bash
# Packs the release build into a disk image: installer/macos.sh <version>
set -euo pipefail
cd "$(dirname "$0")/.."
app=build/macos/Build/Products/Release/Aupa.app
out="dist/Aupa-$1-macos.dmg"

folder=$(mktemp -d)
trap 'rm -rf "$folder"' EXIT
ditto "$app" "$folder/Aupa.app"
ln -s /Applications "$folder/Applications"
mkdir -p dist
hdiutil create -quiet -volname Aupa -srcfolder "$folder" -format UDZO -ov "$out"
codesign --verify --deep --strict "$folder/Aupa.app"
echo "$out"
