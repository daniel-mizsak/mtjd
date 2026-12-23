{
  pkgs,
  unstable,
  llm-agents,
  is-darwin,
  ...
}:
{
  # Fonts
  fonts.packages = with pkgs; [
    nerd-fonts.meslo-lg
  ];

  # Nix
  environment = {
    variables = {
      EDITOR = "nvim";
      SUDO_EDITOR = "nvim";
      TERMINAL = "ghostty";

      DOTNET_ROOT = "${pkgs.dotnetCorePackages.sdk_10_0-bin}/share/dotnet";
    };

    systemPackages = with pkgs; [
      # Terminal
      _1password-cli
      age
      atuin
      azure-cli
      bat
      btop
      llm-agents.claude-code
      llm-agents.codex
      curl
      delta
      devenv
      direnv
      (if is-darwin then docker else docker-client)
      (dotnetCorePackages.combinePackages [
        dotnetCorePackages.sdk_8_0-bin
        dotnetCorePackages.sdk_10_0-bin
      ])
      dust
      eza
      fastfetch
      fd
      ffmpeg
      fish
      fossil
      fzf
      gcc
      gh
      git
      gnumake
      gnutar
      go
      golangci-lint
      hadolint
      htop
      hugo
      hunk
      hyperfine
      icu
      imagemagick
      jq
      just
      just-lsp
      kubectl
      lazygit
      mise
      neovim
      # ngrok
      nixfmt
      nodejs_24
      oh-my-posh # Sometimes bugs out. To fix run: `rm -f ~/.cache/oh-my-posh/init.*`
      openssl
      pinact
      pnpm
      powershell
      unstable.prek
      prettier
      rclone
      ripgrep
      ruff
      rustup
      shellcheck
      shfmt
      stripe-cli
      statix
      texliveFull
      tlrc
      tmux
      tokei
      tombi
      tree
      tree-sitter
      ty
      unstable.uv
      wget
      yazi
      yt-dlp
      zizmor
      zoxide
      zsh
    ];
  };
}
