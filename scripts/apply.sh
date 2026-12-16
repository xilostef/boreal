#!/usr/bin/env bash
# Applies Boreal (branding, prefs, interface, patches, build config) to the Firefox checkout.
# Safe to re-run: it first resets every file it touches.
# Usage: scripts/apply.sh [firefox-checkout]   (default /c/boreal/firefox)
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
FF="${1:-/c/boreal/firefox}"
PY="${BOREAL_PYTHON:-/c/boreal/venv/Scripts/python.exe}"
cd "$FF"

echo "[boreal] resetting checkout to pristine Firefox (build output is kept)"
git checkout -q -- .
rm -rf browser/branding/boreal browser/app/profile/boreal.js browser/themes/shared/boreal.css

echo "[boreal] build config"
cp "$ROOT/mozconfig" .mozconfig

echo "[boreal] branding"
cp -r browser/branding/unofficial browser/branding/boreal
B=browser/branding/boreal
rm -f $B/*.icns $B/Assets.car $B/dsstore
"$PY" "$ROOT/scripts/make_icons.py" "$B"
rm -f $B/boreal-logo-512.png
cp "$ROOT/branding/content/about-logo.svg" $B/content/about-logo.svg
cp "$ROOT/branding/content/about-wordmark.svg" $B/content/about-wordmark.svg
cp "$ROOT/branding/content/about-wordmark.svg" $B/content/firefox-wordmark.svg
cp "$ROOT/branding/locales/en-US/"* $B/locales/en-US/
cat > $B/configure.sh <<'EOF'
MOZ_APP_DISPLAYNAME=Boreal
MOZ_MACBUNDLE_ID=boreal
EOF
sed -i \
  -e 's/^!define BrandFullNameInternal .*/!define BrandFullNameInternal "Boreal"/' \
  -e 's/^!define BrandFullName .*/!define BrandFullName         "Boreal"/' \
  -e 's/^!define CompanyName .*/!define CompanyName           "Boreal"/' \
  -e 's|^!define URLInfoAbout .*|!define URLInfoAbout          "about:blank"|' \
  -e 's|^!define HelpLink .*|!define HelpLink              "about:blank"|' \
  -e 's/^!define Channel .*/!define Channel "release"/' \
  -e 's/^!define COMMON_BACKGROUND_COLOR .*/!define COMMON_BACKGROUND_COLOR 0x080C1A/' \
  $B/branding.nsi
sed -i \
  -e 's|"https://nightly.mozilla.org"|""|g' \
  $B/pref/firefox-branding.js
cat "$ROOT/branding/content/aboutDialog-boreal.css" >> $B/content/aboutDialog.css

echo "[boreal] default preferences"
cp "$ROOT/prefs/boreal.js" browser/app/profile/boreal.js
printf '\n// Boreal defaults (override everything above)\n#include boreal.js\n' >> browser/app/profile/firefox.js

echo "[boreal] interface"
cp "$ROOT/ui/boreal.css" browser/themes/shared/boreal.css
sed -i 's|^\(  skin/classic/browser/browser-shared.css .*\)$|\1\n  skin/classic/browser/boreal.css                              (../shared/boreal.css)|' \
  browser/themes/shared/jar.inc.mn
grep -q 'boreal.css' browser/themes/shared/jar.inc.mn
"$PY" - <<'EOF2'
import pathlib
p = pathlib.Path("browser/base/content/browser.xhtml")
s = p.read_text(encoding="utf-8")
anchor = 'href="chrome://global/content/resistfingerprinting/letterboxing.css"\n  />\n'
assert anchor in s, "stylesheet anchor not found in browser.xhtml"
s = s.replace(anchor, anchor + '  <link rel="stylesheet" href="chrome://browser/skin/boreal.css" />\n', 1)
p.write_text(s, encoding="utf-8", newline="\n")
EOF2
grep -q 'skin/boreal.css' browser/base/content/browser.xhtml

echo "[boreal] installer wrapper (name, version, icon)"
"$PY" "$ROOT/scripts/rebrand_sfx.py" \
  "$(cygpath -m "$FF/other-licenses/7zstub/firefox/7zSD.Win32.sfx")" \
  "$(cygpath -m "$FF/$B/firefox.ico")" \
  "$(tr -d '[:space:]' < browser/config/version_display.txt)" \
  "$(cygpath -m "$HOME/.mozbuild/clang/bin/llvm-rc.exe")"

shopt -s nullglob
for patch in "$ROOT"/patches/*.patch; do
  echo "[boreal] patch $(basename "$patch")"
  git apply --whitespace=nowarn "$patch"
done

# Executable version resources are generated once and don't track module.ver: force regeneration.
rm -f obj-boreal/browser/app/*.exe.rc obj-boreal/browser/app/*.exe.res \
      obj-boreal/browser/app/pbproxy/*.exe.rc obj-boreal/browser/app/pbproxy/*.exe.res \
      obj-boreal/ipc/app/*.exe.rc obj-boreal/ipc/app/*.exe.res

echo "[boreal] applied to $FF"
