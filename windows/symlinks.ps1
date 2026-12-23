#Requires -Version 7.2

$ErrorActionPreference = 'Stop'

if (-not $IsWindows) {
    throw 'Run this script on Windows using PowerShell 7.'
}

function New-DotfileLink {
    param([string]$Path, [string]$Target)

    if (-not (Test-Path -LiteralPath $Target)) {
        throw "Missing dotfile: $Target"
    }

    $item = Get-Item -LiteralPath $Path -Force -ErrorAction SilentlyContinue
    if ($item) {
        if ($item.LinkTarget -ne $Target) {
            Write-Warning "Skipping existing path: $Path"
        }
        return
    }

    $parent = Split-Path -LiteralPath $Path
    New-Item -ItemType Directory -Path $parent -Force | Out-Null
    New-Item -ItemType SymbolicLink -Path $Path -Target $Target | Out-Null
}

Write-Output 'Linking dotfiles.'
$dotfiles = Join-Path (Split-Path -Parent $PSScriptRoot) 'dotfiles'
$links = [ordered]@{
    "$env:APPDATA\alacritty\alacritty.toml" = 'config\alacritty\alacritty_win.toml'
    "$env:APPDATA\alacritty\catppuccin-mocha.toml" = 'config\alacritty\catppuccin-mocha.toml'
    "$env:APPDATA\bat" = 'config\bat'
    "$HOME\.config\direnv\direnv.toml" = 'config\direnv\direnv.toml'
    "$HOME\.gitconfig" = 'git\.gitconfig'
    "$HOME\.gitignore_global" = 'git\.gitignore_global'
    "$env:LOCALAPPDATA\nvim" = 'config\nvim'
    "$HOME\.config\oh-my-posh\oh-my-posh.toml" = 'config\oh-my-posh\oh-my-posh.toml'
    $PROFILE.CurrentUserCurrentHost = 'shell\powershell\Microsoft.PowerShell_profile.ps1'
    "$env:APPDATA\Code\User\settings.json" = 'vscode\settings.json'
    "$HOME\.wezterm.lua" = 'config\wezterm\wezterm_win.lua'
}

foreach ($link in $links.GetEnumerator()) {
    New-DotfileLink -Path $link.Key -Target (Join-Path $dotfiles $link.Value)
}
