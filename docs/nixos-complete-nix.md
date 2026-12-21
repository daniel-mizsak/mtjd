# Complete NixOS setup using Nix

Download and install [NixOS](https://nixos.org/download.html)\
Be careful to choose the right CPU architecture.

Enable **Nix Flakes** in `~/.config/nix/nix.conf`:

```bash
mkdir -p ~/.config/nix
cat <<EOF > ~/.config/nix/nix.conf
experimental-features = nix-command flakes
EOF
```

Open a shell with **Git** and **Just**:

```bash
nix-shell --packages git just
```

**Clone** the repository:

```bash
git clone https://github.com/daniel-mizsak/mtjd.git ~/mtjd
cd ~/mtjd
```

Apply the **NixOS** configuration:

```bash
just nixos-rebuild
```

## Maintenance

Run the Just recipes from `~/mtjd`.

Update the flake inputs and apply the configuration:

```bash
just flake-update
just nixos-rebuild
```

List system generations:

```bash
sudo nixos-rebuild list-generations
```

Roll back to the previous generation:

```bash
just rollback
```
