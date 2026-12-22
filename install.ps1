# Install the apat-media skills for Claude Code on Windows (PowerShell).
# Each skill folder is linked into %USERPROFILE%\.claude\skills with a directory junction
# (no admin rights needed), so `git pull` in this folder updates them.
# usage:  powershell -ExecutionPolicy Bypass -File install.ps1            (install)
#         powershell -ExecutionPolicy Bypass -File install.ps1 -Uninstall
param([switch]$Uninstall)
$src = Join-Path $PSScriptRoot 'skills'
$dst = Join-Path $env:USERPROFILE '.claude\skills'
New-Item -ItemType Directory -Force -Path $dst | Out-Null
Get-ChildItem -Directory $src | ForEach-Object {
  $t = Join-Path $dst $_.Name
  $isLink = (Test-Path $t) -and ((Get-Item $t -Force).Attributes -band [IO.FileAttributes]::ReparsePoint)
  if ($Uninstall) { if ($isLink) { (Get-Item $t -Force).Delete(); "removed $($_.Name)" }; return }
  if ((Test-Path $t) -and -not $isLink) { "skip $($_.Name): $t exists and is not a link (move it away first)"; return }
  if ($isLink) { (Get-Item $t -Force).Delete() }
  New-Item -ItemType Junction -Path $t -Target $_.FullName | Out-Null
  "linked $($_.Name)"
}
if (-not $Uninstall) { 'Done. Open a new Claude Code session and type /setup-apat-media' }
