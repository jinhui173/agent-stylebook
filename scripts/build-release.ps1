param(
    [string]$OutputRoot = ".\dist"
)

$ErrorActionPreference = "Stop"

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$sourceRoot = Split-Path -Parent $scriptDir
$outputRootPath = Join-Path $sourceRoot $OutputRoot
$releaseDir = Join-Path $outputRootPath "agent-stylebook"

if (Test-Path $releaseDir) {
    Remove-Item -Recurse -Force $releaseDir
}

New-Item -ItemType Directory -Force -Path $releaseDir | Out-Null

Get-ChildItem -LiteralPath $sourceRoot -Force | Where-Object {
    $_.Name -notin @("profile.local.md", "profile.work.md", "profile.personal.md", ".git", "dist", ".idea") -and $_.Name -notlike "*.local.md"
} | ForEach-Object {
    Copy-Item -LiteralPath $_.FullName -Destination $releaseDir -Recurse -Force
}

Write-Host "Built public release at $releaseDir"
