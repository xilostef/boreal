# Boreal

A lean, private browser built on Firefox (Gecko).

**[Download for Windows](https://github.com/xilostef/boreal/releases/latest)**: installer or portable zip.
Not code-signed yet, so Windows SmartScreen will warn on first run ("More info" -> "Run anyway").

## Features

- **Boreal AI** in the sidebar: free cloud AI chat with [Duck.ai](https://duck.ai) by default (no account, anonymised).
  Claude, ChatGPT, Gemini and Le Chat are one click away. Nothing runs on your computer: on-device AI features are off.
- **No telemetry, no promotions**: telemetry upload, health report, crash reporter and studies are compiled out;
  every remaining data-collection setting is locked off. No sponsored content, Pocket, VPN/Relay promos or installer pings.
- **Strong tracker blocking**: Strict tracking protection with fingerprinting protection, HTTPS-first, and
  [uBlock Origin](https://github.com/gorhill/uBlock) (GPLv3, unmodified, signed by Mozilla) preinstalled.
- **Lighter**: Memory Saver unloads tabs you haven't viewed for 10 minutes (`boreal.tabs.unloadAfterMinutes`
  in about:config; 0 turns it off; never the current tab, media, calls or private tabs), capped caches,
  one process per site, no updater or background services. Compare with `scripts\measure-memory.ps1`.
- **Own identity**: polar-night interface with aurora accents, vertical tab rail, custom icons, trimmed settings, no fox mascots.
- **Full web compatibility**: the Gecko engine is unchanged.

## Goals

- High browsing performance: optimised release build with link-time optimisation.
- Low RAM and CPU use: fewer content processes, earlier tab unloading, harder background-tab throttling.
- No browser telemetry: telemetry, crash reporting, studies and data reporting are removed at build time and disabled in prefs.
- No background processes: no updater, maintenance service or default-browser agent.
- No promotions: no sponsored tiles or suggestions, no Pocket, VPN or Relay promotions, no AI chatbot sidebar, no Mozilla account integration by default.
- Full web compatibility: the Gecko engine is unchanged.
- Its own identity: Boreal name, icons and a polar-night interface with an aurora accent.

## Layout

| Path | What it is |
|---|---|
| `mozconfig` | Build configuration, copied to the Firefox checkout as `.mozconfig` |
| `prefs/boreal.js` | Boreal's default preferences, appended to Firefox's defaults |
| `ui/boreal.css` | The Boreal interface stylesheet |
| `branding/` | Name strings, about dialog and installer text |
| `scripts/make_icons.py` | Draws the logo and writes every icon size |
| `scripts/apply.sh` | Copies everything above into the Firefox checkout |
| `scripts/build.ps1` | Applies, builds and packages Boreal |

The Firefox source lives in `C:\boreal\firefox`, because the Firefox build fails on paths that contain spaces.
This folder is the source of truth: never edit the checkout directly; edit here and re-run `apply.sh`.

## Building

```powershell
.\scripts\build.ps1            # apply + full build
.\scripts\build.ps1 -Run       # apply + build + launch
.\scripts\build.ps1 -UiOnly    # apply + fast rebuild of the interface only
.\scripts\build.ps1 -Package   # also build the installer and portable zip (obj-boreal\dist)
```

## Updating to a new Firefox release

Boreal has no auto-updater, so security fixes arrive only when you rebuild.
Firefox ships security releases roughly every four weeks; rebuild each time:

```powershell
.\scripts\update-firefox.ps1   # fetch the newest release tag, re-apply Boreal, rebuild
```

## Extensions

Boreal uses Firefox's engine, so it runs Firefox extensions, not Chrome Web Store ones.
The extensions panel's **Get extensions** button opens addons.mozilla.org; installed extensions are
managed in Settings > Extensions and themes. Bundled extensions live in `extensions/` and are
installed into every new profile.

## Trademarks

Boreal is not affiliated with Mozilla. Firefox's name and logo are Mozilla trademarks and are not used in Boreal's branding.
The source code is under the Mozilla Public License 2.0.

## What Boreal connects to on its own

Measured on a fresh profile idling on `about:blank` (DNS log, 60 s). No telemetry, studies, sponsored-tile or location endpoints are contacted.

| Host | Why | Turn off with |
|---|---|---|
| `firefox.settings.services.mozilla.com` (+ signature/attachment CDNs) | Certificate revocation, malware and add-on blocklists | Not recommended: security |
| `aus5.mozilla.org`, `ciscobinary.openh264.org`, `update.googleapis.com`, `edgedl.me.gvt1.com` | Downloads OpenH264 (video calls) and Widevine (Netflix, Spotify) | `media.gmp-provider.enabled` = false, breaks DRM video |
| `services.addons.mozilla.org` | Add-on updates | `extensions.update.enabled` = false |
| `push.services.mozilla.com` | Web push notifications | `dom.push.enabled` = false |

## Installer

`build.ps1 -Package` produces, in `C:\boreal\firefox\obj-boreal\dist`:

- `boreal-<version>.en-US.win64.installer.exe`: Windows installer (Start menu entry, uninstaller, set-as-default support).
- `boreal-<version>.en-US.win64.zip`: portable copy; unzip anywhere and run `boreal.exe`.

The installer carries Boreal's own name, publisher, version and icon, registers under `Software\Mozilla\Boreal`
(so it never touches an installed Firefox), and its install and uninstall telemetry pings are removed (patch 0003).
It is not code-signed, so Windows SmartScreen will warn the first time you run it.
