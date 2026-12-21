##### General #####
$env:EDITOR = "nvim"

##### Tools #####
# Bat
# https://github.com/sharkdp/bat
$env:BAT_THEME = "Catppuccin Mocha"

# Direnv
# https://direnv.net
$env:HOME ??= $HOME
$env:DIRENV_BASH = "$env:ProgramFiles\Git\bin\bash.exe"
direnv hook pwsh | Out-String | Invoke-Expression

# Oh-My-Posh
# https://ohmyposh.dev/docs/installation/prompt
oh-my-posh init pwsh --config "$HOME\.config\oh-my-posh\oh-my-posh.toml" | Invoke-Expression

# Uv
# https://docs.astral.sh/uv/getting-started/installation/#shell-autocompletion
uv generate-shell-completion powershell | Out-String | Invoke-Expression

# Zoxide
# https://github.com/ajeetdsouza/zoxide
zoxide init --cmd cd powershell | Out-String | Invoke-Expression

##### Alias #####
Set-Alias -Name cat -Value "bat" -Option AllScope

function Invoke-Eza {
    eza --color=always --all --icons=always @args
}
function Invoke-EzaLong {
    Invoke-Eza --long @args
}
Set-Alias -Name ls -Value Invoke-Eza -Option AllScope
Set-Alias -Name ll -Value Invoke-EzaLong -Option AllScope
