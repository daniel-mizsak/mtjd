#Requires -Version 7.2

param([switch]$Upgrade)

$ErrorActionPreference = 'Stop'

& "$PSScriptRoot\packages.ps1" -Upgrade:$Upgrade
& "$PSScriptRoot\symlinks.ps1"
