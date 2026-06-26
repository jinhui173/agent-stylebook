param(
    [string]$TargetRoot = $(if ($env:CODEX_HOME) { Join-Path $env:CODEX_HOME "skills" } else { Join-Path $HOME ".codex\skills" })
)

$ErrorActionPreference = "Stop"

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$sourceRoot = Split-Path -Parent $scriptDir
$targetDir = Join-Path $TargetRoot "agent-stylebook"
$backupDir = $null

New-Item -ItemType Directory -Force -Path $TargetRoot | Out-Null

if (Test-Path $targetDir) {
    $localProfiles = @(
        Get-ChildItem -LiteralPath $targetDir -Force -File | Where-Object {
        $_.Name -eq "profile.local.md" -or
        $_.Name -eq "profile.work.md" -or
        $_.Name -eq "profile.personal.md" -or
        $_.Name -like "*.local.md"
        }
    )
    if ($localProfiles.Count -gt 0) {
        $backupDir = Join-Path ([System.IO.Path]::GetTempPath()) ("agent-stylebook-local-" + [System.Guid]::NewGuid().ToString("N"))
        New-Item -ItemType Directory -Force -Path $backupDir | Out-Null
        $localProfiles | ForEach-Object {
            Copy-Item -LiteralPath $_.FullName -Destination $backupDir -Force
        }
    }

    Remove-Item -Recurse -Force $targetDir
}

New-Item -ItemType Directory -Force -Path $targetDir | Out-Null

Get-ChildItem -LiteralPath $sourceRoot -Force | Where-Object {
    $_.Name -ne "profile.local.md" -and
    $_.Name -ne "profile.work.md" -and
    $_.Name -ne "profile.personal.md" -and
    $_.Name -ne ".git" -and
    $_.Name -ne ".idea" -and
    $_.Name -ne "dist" -and
    $_.Name -notlike "*.local.md"
} | ForEach-Object {
    Copy-Item -LiteralPath $_.FullName -Destination $targetDir -Recurse -Force
}

if ($backupDir -and (Test-Path $backupDir)) {
    Get-ChildItem -LiteralPath $backupDir -Force -File | ForEach-Object {
        Copy-Item -LiteralPath $_.FullName -Destination $targetDir -Force
    }
    Remove-Item -Recurse -Force $backupDir
}

Write-Host "Installed agent-stylebook to $targetDir"
