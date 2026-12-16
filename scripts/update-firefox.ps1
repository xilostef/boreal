# Moves the Firefox checkout to the newest release, re-applies Boreal and rebuilds.
# Run this whenever Firefox ships a release (about every 4 weeks, plus security point releases).
param([string]$Firefox = 'C:\boreal\firefox', [switch]$NoBuild)
$ErrorActionPreference = 'Stop'

$before = (Get-Content "$Firefox\browser\config\version_display.txt").Trim()
git -C $Firefox checkout -q -- .
git -C $Firefox fetch --depth 1 origin release
if ($LASTEXITCODE -ne 0) { throw 'git fetch failed' }
git -C $Firefox reset -q --hard FETCH_HEAD
$after = (Get-Content "$Firefox\browser\config\version_display.txt").Trim()
Write-Host "[boreal] Firefox $before -> $after"

if (-not $NoBuild) { & (Join-Path $PSScriptRoot 'build.ps1') -Firefox $Firefox }
