[windows]
set shell := ["pwsh", "-NoProfile", "-Command"]

@_:
    just --list --unsorted

[group("lifecycle")]
[unix]
clean:
    rm -rf \
        megalinter-reports
    find . -type f -name ".DS_Store" -delete

[group("lifecycle")]
[unix]
flake-update:
    nix flake update --flake "./nix"

[group("lifecycle")]
[unix]
devenv-update:
    devenv update

[group("qa")]
megalinter:
    npx mega-linter-runner --flavor ci_light --env "MEGALINTER_CONFIG=.github/linters/.megalinter.yml"

[group("qa")]
prek:
    prek run --all-files

[group("run")]
[macos]
darwin-rebuild:
    sudo darwin-rebuild switch --impure --flake "./nix#macos"

[group("run")]
[macos]
rollback:
    sudo darwin-rebuild --rollback

[group("run")]
[linux]
nixos-rebuild:
    sudo nixos-rebuild switch --impure --flake "./nix#nixos"

[group("run")]
[linux]
rollback:
    # Skip the nixos-rebuild self-update to avoid evaluating the default configuration.
    sudo nixos-rebuild switch --rollback --no-reexec

[group("run")]
[windows]
windows-rebuild:
    ./windows/setup.ps1

[group("run")]
[windows]
windows-update:
    ./windows/packages.ps1 -Upgrade
