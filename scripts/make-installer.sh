#!/usr/bin/env bash
# Builds the Boreal Windows installer from the package zip made by `./mach package`.
# Usage: scripts/make-installer.sh [firefox-checkout]
set -euo pipefail
FF="${1:-/c/boreal/firefox}"
OBJ="$FF/obj-boreal"
export PATH="$HOME/.mozbuild/mozmake:$HOME/.mozbuild/nsis/bin:$HOME/.mozbuild/7zz:$PATH"

ZIP="$(ls -t "$OBJ"/dist/boreal-*.win64.zip | head -1)"
echo "[boreal] installer from $(basename "$ZIP")"
cd "$OBJ/browser/installer/windows"
mozmake installer ZIP_IN="$(cygpath -m "$ZIP")"
ls -la "$OBJ"/dist/boreal-*.installer.exe
