{ pkgs, ... }:
{
  packages = with pkgs; [
    # Development
    just
    prek

    # Nix
    deadnix
    nixfmt
    statix

    # Shell
    shellcheck
    shfmt

    # Formatting
    prettier
    tombi
  ];
}
