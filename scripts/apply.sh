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
git clean -fdq -- browser toolkit ipc other-licenses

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

echo "[boreal] icon set and artwork"
mkdir -p browser/themes/shared/boreal/icons
cp "$ROOT"/ui/icons/*.svg browser/themes/shared/boreal/icons/
cp "$ROOT"/ui/art/*.svg browser/themes/shared/boreal/
jarlines=""
for f in "$ROOT"/ui/icons/*.svg; do
  n=$(basename "$f")
  jarlines+="  skin/classic/browser/boreal/icons/$n (../shared/boreal/icons/$n)\n"
done
sed -i "s|^\(  skin/classic/browser/boreal.css .*\)$|\1\n${jarlines%\\n}|" browser/themes/shared/jar.inc.mn

echo "[boreal] replace fox and mascot artwork"
"$PY" "$ROOT/scripts/replace_foxes.py" "$(cygpath -m "$FF")" "$(cygpath -m "$ROOT/ui/art")" "$(cygpath -m "$FF/$B/default256.png")"

cp "$ROOT/ui/art/shield-check.svg" "$ROOT/ui/art/shield-alert.svg" toolkit/themes/shared/illustrations/

echo "[boreal] palette for all built-in pages"
cat "$ROOT/ui/boreal-tokens.css" >> toolkit/themes/shared/design-system/dist/tokens-shared.css

echo "[boreal] settings page"
cat "$ROOT/ui/boreal-prefs.css" >> browser/themes/shared/preferences/preferences.css

echo "[boreal] new tab page"
NT=browser/extensions/newtab
cp "$ROOT/ui/boreal-newtab.css" $NT/data/content/boreal-newtab.css
sed -i 's|^\(  builtin-addons/newtab/data/content/bundled-renderer.css .*\)$|\1\n  builtin-addons/newtab/data/content/boreal-newtab.css (./data/content/boreal-newtab.css)|' $NT/addon-jar.mn
for html in $NT/prerendered/*.html $NT/data/content/*.html; do
  "$PY" - "$html" <<'EOF3'
import sys, pathlib, re
p = pathlib.Path(sys.argv[1]); s = p.read_text(encoding="utf-8")
link = '\n    <link rel="stylesheet" href="chrome://newtab/content/content/boreal-newtab.css" />'
s2 = re.sub(r'(</head>)', link + r'\n  \1', s, count=1)
if s2 != s:
    p.write_text(s2, encoding="utf-8", newline="\n")
EOF3
done
cat "$ROOT/ui/boreal-newtab.css" >> $NT/data/content/bundled-renderer.css

echo "[boreal] bundled extensions (installed into every new profile)"
mkdir -p browser/app/distribution/extensions
cp "$ROOT"/extensions/*.xpi browser/app/distribution/extensions/
{
  echo ""
  echo "# Boreal: extensions bundled with the browser"
  echo "FINAL_TARGET_FILES.distribution.extensions += ["
  for x in "$ROOT"/extensions/*.xpi; do echo "    \"extensions/$(basename "$x")\","; done
  echo "]"
} >> browser/app/distribution/moz.build

echo "[boreal] wording"
L=browser/locales/en-US/browser
sed -i -E '/^\s*#/!{s/Firefox Home/Boreal Home/g; s/Firefox View/Boreal View/g; s/Firefox Translations/Boreal Translations/g; s/Firefox Screenshots/Boreal Screenshots/g}' $(grep -rlE 'Firefox (Home|View|Translations|Screenshots)' $L browser/branding/boreal toolkit/locales/en-US --include=*.ftl)
sed -i "s/= Account and sync$/= General/" $L/preferences/preferences.ftl
sed -i -E 's/an AI Chatbot/Boreal AI/g; s/AI [Cc]hatbot/Boreal AI/g' $L/sidebar.ftl $L/genai.ftl
sed -i "s/Choose a chatbot/Choose an AI/g" $L/genai.ftl
# Extensions panel: its button opens the add-on store; managing is in Settings.
sed -i -E \
  -e '/^unified-extensions-manage-extensions =/{n;s/= Manage extensions/= Get extensions/}' \
  -e 's/^(unified-extensions-empty-reason-zero-extensions-onboarding2 =).*/\1 No extensions yet/' \
  -e 's/^(unified-extensions-empty-content-explain-extensions-onboarding2 =).*/\1 Get ad blockers, password managers and more from the add-on store. Manage them in Settings, under Extensions and themes./' \
  -e 's/^(unified-extensions-empty-content-explain-manage2 =).*/\1 Manage them in Settings, under Extensions and themes./' \
  -e 's/^(unified-extensions-empty-content-explain-enable2 =).*/\1 Enable them in Settings, under Extensions and themes./' \
  $L/unifiedExtensions.ftl
# Add-ons page: the "Recommended" badge tooltip and intro hard-code "Firefox".
sed -i -E \
  -e 's/^(  \.title = )Firefox only recommends extensions that meet standards for security and performance$/\1Recommended extension: reviewed for security and performance/' \
  -e 's/a selection Firefox <a/a selection the add-on store <a/' \
  toolkit/locales/en-US/toolkit/about/aboutAddons.ftl
# No "Mozilla Firefox" folder of Mozilla links in new profiles' bookmarks.
sed -i '/^#ifndef NIGHTLY_BUILD$/,/^#endif$/d' browser/base/content/default-bookmarks.html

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
