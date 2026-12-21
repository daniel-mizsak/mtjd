# Complete macOS setup using Nix-Darwin

On **macOS**, install the Xcode Command Line Tools:

```bash
xcode-select --install
```

Install [Nix](https://nixos.org/download/):

```bash
sh <(curl --proto '=https' --tlsv1.2 -L https://nixos.org/nix/install)
```

Sign in to **Apple Account**.

Enable `Full Disk Access` for **Terminal** in `System Preferences > Privacy & Security > Full Disk Access > Terminal.app`.

**Clone** the repository:

```bash
git clone https://github.com/daniel-mizsak/mtjd.git ~/mtjd
```

Run [Nix-Darwin](https://github.com/nix-darwin/nix-darwin):

```bash
sudo nix run nix-darwin --extra-experimental-features 'nix-command flakes' -- switch --impure --flake ~/mtjd/nix#macos
```

Sometimes it is necessary to move some existing files. Last time these were: `/etc/nix/nix.conf`, `/etc/bashrc`, and `/etc/zshrc`.

[Apply manual settings.](macos-manual.md)

## Maintenance

The initial setup installs **Just**. Run the recipes from `~/mtjd`.

Update the flake inputs and apply the configuration:

```bash
just flake-update
just darwin-rebuild
```

List system generations:

```bash
sudo darwin-rebuild --list-generations
```

Roll back to the previous generation:

```bash
just rollback
```
