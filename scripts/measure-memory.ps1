# Measures a browser's memory with the same set of sites open, in a throwaway profile.
# Reports the sum of "private working set" (what Task Manager's Memory column shows).
#   .\measure-memory.ps1 -Browser boreal [-Exe 'C:\Program Files\Boreal\boreal.exe'] [-UserJs 'pref lines']
#   .\measure-memory.ps1 -Browser brave
param(
  [ValidateSet('boreal', 'brave')] [string]$Browser = 'boreal',
  [string]$Exe,
  [string]$UserJs,
  [int]$Settle = 45,
  [switch]$Detail,
  [string[]]$Urls = @(
    'https://en.wikipedia.org/wiki/Aurora',
    'https://github.com/xilostef/boreal',
    'https://www.youtube.com/',
    'https://www.bbc.com/news',
    'https://www.reddit.com/r/firefox/'
  )
)

$tmp = Join-Path $env:TEMP "boreal-memtest-$Browser"
Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue
New-Item -ItemType Directory $tmp -Force | Out-Null

if ($Browser -eq 'boreal') {
  if (-not $Exe) { $Exe = 'C:\Program Files\Boreal\boreal.exe' }
  if ($UserJs) { Set-Content (Join-Path $tmp 'user.js') $UserJs -Encoding ascii }
  $argv = @('-profile', $tmp, '-no-remote') + $Urls
} else {
  if (-not $Exe) {
    $Exe = @("$env:LOCALAPPDATA\BraveSoftware\Brave-Browser\Application\brave.exe",
             "$env:ProgramFiles\BraveSoftware\Brave-Browser\Application\brave.exe") |
      Where-Object { Test-Path $_ } | Select-Object -First 1
  }
  $argv = @("--user-data-dir=$tmp", '--no-first-run', '--no-default-browser-check') + $Urls
}

if (-not $Exe -or -not (Test-Path $Exe)) { throw "Browser not found: $Exe" }
$exeName = [System.IO.Path]::GetFileName($Exe)
# Firefox-based browsers start through a launcher process that exits at once, so the
# test instance is identified as this executable's processes started from now on.
$before = @{}; Get-CimInstance Win32_Process | Where-Object Name -eq $exeName | ForEach-Object { $before[[int]$_.ProcessId] = 1 }
$t0 = Get-Date
Start-Process $Exe -ArgumentList $argv -ErrorAction Stop
Start-Sleep $Settle

$procs = Get-CimInstance Win32_Process |
  Where-Object { $_.Name -eq $exeName -and $_.CreationDate -ge $t0 -and -not $before.ContainsKey([int]$_.ProcessId) }
if (-not $procs) { throw "No $exeName processes found for the test instance" }
$perf = @{}
Get-CimInstance Win32_PerfFormattedData_PerfProc_Process | ForEach-Object { $perf[[int]$_.IDProcess] = $_.WorkingSetPrivate }
$rows = $procs | ForEach-Object {
  $c = "$($_.CommandLine)".Trim()
  $type = if ($c -match '--type=(\S+)') { $Matches[1] } elseif ($c -match '-parentPid') { ($c -split '\s+')[-1] } else { 'main' }
  [pscustomobject]@{ MB = [math]::Round($perf[[int]$_.ProcessId] / 1MB); Type = $type }
}
"{0}: {1} processes, {2:N0} MB private working set, {3} tabs" -f $Browser, $rows.Count, ($rows | Measure-Object MB -Sum).Sum, $Urls.Count
if ($Detail) { $rows | Sort-Object MB -Descending | Format-Table -AutoSize | Out-String }

$procs | ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }
Start-Sleep 3
Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue
