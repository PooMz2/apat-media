# Install the apat-media skills on Windows (PowerShell). Each skill folder is linked with a directory junction
# (no admin rights needed), so `git pull` in this folder updates them.
# usage:  powershell -ExecutionPolicy Bypass -File install.ps1 [-Codex] [-Cursor] [-Uninstall]
#   no switch: Claude Code (%USERPROFILE%\.claude\skills); -Codex adds .codex\skills; -Cursor adds .cursor\skills
param([switch]$Uninstall, [switch]$Codex, [switch]$Cursor)
$src = Join-Path $PSScriptRoot 'skills'
$dsts = @(Join-Path $env:USERPROFILE '.claude\skills')
if ($Codex) { $dsts += Join-Path $env:USERPROFILE '.codex\skills' }
if ($Cursor) { $dsts += Join-Path $env:USERPROFILE '.cursor\skills' }
foreach ($dst in $dsts) {
  New-Item -ItemType Directory -Force -Path $dst | Out-Null
  "== $dst"
  Get-ChildItem -Directory $src | ForEach-Object {
    $t = Join-Path $dst $_.Name
    $isLink = (Test-Path $t) -and ((Get-Item $t -Force).Attributes -band [IO.FileAttributes]::ReparsePoint)
    if ($Uninstall) { if ($isLink) { (Get-Item $t -Force).Delete(); "removed $($_.Name)" }; return }
    if ((Test-Path $t) -and -not $isLink) { "skip $($_.Name): $t exists and is not a link (move it away first)"; return }
    if ($isLink) { (Get-Item $t -Force).Delete() }
    New-Item -ItemType Junction -Path $t -Target $_.FullName | Out-Null
    "linked $($_.Name)"
  }
}
if (-not $Uninstall) { 'Done. Open a new session and run /setup-apat-media (in Codex: $setup-apat-media)' }
