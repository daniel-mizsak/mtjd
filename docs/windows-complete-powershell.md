# Complete Windows setup using PowerShell

> [!WARNING]
> This solution is not very well maintained.\
> It is also limited compared to other solutions.\
> Honestly, I recommend not using Windows unless absolutely necessary.

Definitely do not **activate Windows** using something like [massgrave.dev](https://massgrave.dev/).

In Windows 11 Settings, enable [Developer Mode](https://learn.microsoft.com/en-us/windows/advanced-settings/developer-mode).
This allows PowerShell to create symbolic links without administrator privileges.

Open **Windows PowerShell** and allow script execution:

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser -Force
```

Optionally **debloat Windows** using [Win11Debloat](https://github.com/Raphire/Win11Debloat) (review the [available options](https://github.com/Raphire/Win11Debloat/wiki/Command%E2%80%90line-Interface)):

```powershell
& ([scriptblock]::Create((Invoke-RestMethod "https://debloat.raphi.re/"))) `
    -RunDefaults -RemoveGamingApps -ShowHiddenFolders `
    -RevertContextMenu -Silent
```

Install **Git**, **PowerShell 7**, and **Just** using [WinGet](https://learn.microsoft.com/en-us/windows/package-manager/winget/):

```powershell
winget install --id Git.Git --exact --source winget
winget install --id Microsoft.PowerShell --exact --source winget
winget install --id Casey.Just --exact --source winget
```

Close the terminal and open **PowerShell 7**.

**Clone** the repository:

```powershell
git clone https://github.com/daniel-mizsak/mtjd.git "$HOME\mtjd"
Set-Location "$HOME\mtjd"
```

Run the Windows setup in the same terminal:

```powershell
just windows-rebuild
```

Open a new PowerShell 7 window.

Install the **Meslo Nerd Font** and build the **Bat** theme cache:

```powershell
oh-my-posh font install meslo
bat cache --build
```

Sign in with **GitHub CLI**:

```powershell
gh auth login
```

Open PowerShell as administrator and install [WSL](https://learn.microsoft.com/en-us/windows/wsl/install):

```powershell
wsl --install --no-distribution
```

Optionally install [Podman Desktop](https://podman-desktop.io/docs/installation/windows-install).

## Package updates

Install or upgrade the packages listed in `windows/winget.json`:

```powershell
Set-Location "$HOME\mtjd"
just windows-update
```
