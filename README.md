# Boreal

A lean, private browser built on Firefox (Gecko).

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
.\scripts\build.ps1 -Package   # also produce an installer/zip in obj-boreal\dist
```

## Updating to a new Firefox release

Boreal has no auto-updater, so security fixes arrive only when you rebuild.
Firefox ships security releases roughly every four weeks; rebuild each time:

```powershell
.\scripts\update-firefox.ps1   # fetch the newest release tag, re-apply Boreal, rebuild
```

## Trademarks

Boreal is not affiliated with Mozilla. Firefox's name and logo are Mozilla trademarks and are not used in Boreal's branding.
The source code is under the Mozilla Public License 2.0.
