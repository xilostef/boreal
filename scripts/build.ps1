# Builds Boreal: applies this project to the Firefox checkout, then runs mach.
#   .\scripts\build.ps1            apply + full build
#   .\scripts\build.ps1 -UiOnly    apply + quick rebuild of front-end files (CSS/JS/prefs)
#   .\scripts\build.ps1 -Run       also launch Boreal afterwards
#   .\scripts\build.ps1 -Package   also create the installer and zip in obj-boreal\dist
param(
    [switch]$UiOnly,
    [switch]$Run,
    [switch]$Package,
    [switch]$NoApply,
    [string]$Firefox = 'C:\boreal\firefox'
)
$ErrorActionPreference = 'Stop'

$env:MOZILLABUILD = 'C:\mozilla-build\'
$bash = 'C:\mozilla-build\msys2\usr\bin\bash.exe'
if (-not (Test-Path $bash)) { throw 'MozillaBuild is not installed at C:\mozilla-build' }

function ConvertTo-MsysPath([string]$p) {
    $full = (Resolve-Path $p).Path
    '/' + $full.Substring(0, 1).ToLower() + $full.Substring(2).Replace('\', '/')
}

$project = ConvertTo-MsysPath (Join-Path $PSScriptRoot '..')
$ff = ConvertTo-MsysPath $Firefox

$steps = @()
if (-not $NoApply) { $steps += "bash '$project/scripts/apply.sh' '$ff'" }
if ($UiOnly) { $steps += './mach build faster' } else { $steps += './mach build' }
if ($Package) { $steps += './mach package'; $steps += "bash '$project/scripts/make-installer.sh' '$ff'" }
if ($Run) { $steps += './mach run' }

$cmd = "set -e; cd '$ff'; " + ($steps -join '; ')
Write-Host "[boreal] $cmd"
# MozillaBuild's login shell writes harmless noise to stderr; don't let PowerShell treat it as fatal.
$ErrorActionPreference = 'Continue'
& $bash -l -c "$cmd 2>&1"
if ($LASTEXITCODE -ne 0) { throw "Boreal build failed (exit $LASTEXITCODE)" }
