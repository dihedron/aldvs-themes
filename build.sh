#!/bin/sh
# Rebuild themes/*.zip from source/*/v*/ and themes.json. Needs aldvs >= 0.16.
# A released version is immutable: add a new vX.Y.Z directory, never edit an old one.
set -eu
BASE=${BASE_URL:-https://raw.githubusercontent.com/dihedron/aldvs-themes/main/themes}
rm -f themes/*.zip
for d in source/*/v*/; do aldvs theme pack "$d" -d themes; done
aldvs theme index build themes -o themes.json --base-url "$BASE" -F
aldvs theme index check -i themes.json --verify-files
