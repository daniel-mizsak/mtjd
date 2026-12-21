#Requires -Version 7.2

param([switch]$Upgrade)

$ErrorActionPreference = 'Stop'

if (-not $IsWindows) {
    throw 'Run this script on Windows using PowerShell 7.'
}

$wingetArgs = @('import', '--import-file', "$PSScriptRoot\winget.json", '--accept-source-agreements')
if ($Upgrade) {
    Write-Output 'Installing and upgrading WinGet packages.'
} else {
    Write-Output 'Installing missing WinGet packages.'
    $wingetArgs += '--no-upgrade'
}

winget @wingetArgs
if ($LASTEXITCODE -ne 0) {
    throw "WinGet import failed with exit code $LASTEXITCODE. Resolve the errors and rerun the script."
}
