{
  user,
  is-darwin,
}:
{
  config,
  pkgs,
  ...
}:
let
  inherit (config.lib.file) mkOutOfStoreSymlink;
  inherit (pkgs.lib) mkIf mkMerge;
  repository = "mtjd";
in
{
  programs = {
    home-manager.enable = true;

    fish = {
      enable = true;
      interactiveShellInit = ''
        source ~/.config/fish/config.fish.manual
      '';
    };

    zsh = {
      enable = true;
      initContent = ''
        source ~/.zshrc.manual
      '';

      plugins = [
        {
          name = "fzf-tab";
          src = pkgs.fetchFromGitHub {
            owner = "Aloxaf";
            repo = "fzf-tab";
            rev = "v1.2.0";
            hash = "sha256-q26XVS/LcyZPRqDNwKKA9exgBByE0muyuNb0Bbar2lY=";
          };
        }
        {
          name = "zsh-autosuggestions";
          src = pkgs.fetchFromGitHub {
            owner = "zsh-users";
            repo = "zsh-autosuggestions";
            rev = "v0.7.1";
            hash = "sha256-vpTyYq9ZgfgdDsWzjxVAE7FZH4MALMNZIFyEOBLm5Qo=";
          };
        }
        {
          name = "zsh-syntax-highlighting";
          src = pkgs.fetchFromGitHub {
            owner = "zsh-users";
            repo = "zsh-syntax-highlighting";
            rev = "0.8.0";
            hash = "sha256-iJdWopZwHpSyYl5/FQXEW7gl/SrKaYDEtTH9cGP7iPo=";
          };
        }
      ];
    };
  };

  home = {
    stateVersion = "24.11";
    username = user;

    file = mkMerge [
      {
        ### Terminal
        # agent-instructions
        ".claude/CLAUDE.md".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/config/agent-instructions/AGENTS.md";
        ".codex/AGENTS.md".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/config/agent-instructions/AGENTS.md";

        # atuin
        ".config/atuin/config.toml".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/config/atuin/config.toml";

        # bat
        ".config/bat/themes/Catppuccin Mocha.tmTheme".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/config/bat/themes/Catppuccin Mocha.tmTheme";

        # btop
        ".config/btop/btop.conf".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/config/btop/btop.conf";
        ".config/btop/themes/catppuccin_mocha.theme".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/config/btop/themes/catppuccin_mocha.theme";

        # direnv
        ".config/direnv/direnv.toml".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/config/direnv/direnv.toml";

        # fastfetch
        ".config/fastfetch/config.jsonc".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/config/fastfetch/config.jsonc";

        # fish
        ".config/fish/config.fish.manual".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/shell/fish/config.fish";

        # ghostty
        ".config/ghostty/config".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/config/ghostty/config";

        # git
        ".gitconfig".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/git/.gitconfig";
        ".gitignore_global".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/git/.gitignore_global";
        ".gitmessage".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/git/.gitmessage";

        # neovim
        ".config/nvim".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/config/nvim";

        # oh-my-posh
        ".config/oh-my-posh/oh-my-posh.toml".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/config/oh-my-posh/oh-my-posh.toml";

        # ssh
        ".ssh/config".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/ssh/config";
        ".ssh/config.d/github".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/ssh/config.d/github";
        ".ssh/config.d/nixos".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/ssh/config.d/nixos";
        ".ssh/config.d/vps".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/ssh/config.d/vps";

        # tmux
        ".config/tmux/tmux.conf".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/config/tmux/.tmux.conf";
        ".tmux/plugins/tpm".source = pkgs.fetchFromGitHub {
          owner = "tmux-plugins";
          repo = "tpm";
          rev = "v3.1.0";
          sha256 = "sha256-CeI9Wq6tHqV68woE11lIY4cLoNY8XWyXyMHTDmFKJKI=";
        };

        # tombi
        ".config/tombi/config.toml".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/config/tombi/config.toml";

        # yazi
        ".config/yazi".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/config/yazi";

        # zsh
        ".zshrc.manual".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/shell/zsh/.zshrc";
      }

      (mkIf is-darwin {
        # alacritty
        ".config/alacritty/catppuccin-mocha.toml".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/config/alacritty/catppuccin-mocha.toml";
        ".config/alacritty/alacritty.toml".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/config/alacritty/alacritty.toml";

        # karabiner
        # https://github.com/pqrs-org/Karabiner-Elements/issues/3248
        ".config/karabiner".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/config/karabiner";

        # podman
        ".config/containers/containers.conf".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/config/containers/containers.conf";

        # sublime
        "/Users/${user}/Library/Application Support/Sublime Text/Packages/User/Preferences.sublime-settings".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/sublime/Preferences.sublime-settings";

        # vscode
        "/Users/${user}/Library/Application Support/Code/User/settings.json".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/vscode/settings.json";

        # wezterm
        ".config/wezterm/wezterm.lua".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/config/wezterm/wezterm.lua";

        # zed
        ".config/zed/keymap.json".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/config/zed/keymap.jsonc";
        ".config/zed/settings.json".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/config/zed/settings.jsonc";
      })

      (mkIf (!is-darwin) {
        # vscode
        "${config.xdg.configHome}/Code/User/settings.json".source =
          mkOutOfStoreSymlink "${config.home.homeDirectory}/${repository}/dotfiles/vscode/settings.json";
      })
    ];
    activation = {
      # These will run in alphabetical order!
      # batCache = "${pkgs.bat}/bin/bat cache --build";

      installDotnetTools = ''
        ${pkgs.dotnetCorePackages.sdk_10_0-bin}/bin/dotnet tool install csharpier --version 1.4.3 --global --ignore-failed-sources > /dev/null
        ${pkgs.dotnetCorePackages.sdk_10_0-bin}/bin/dotnet tool install GitVersion.Tool --version 6.8.2 --global --ignore-failed-sources > /dev/null
        ${pkgs.dotnetCorePackages.sdk_10_0-bin}/bin/dotnet tool install MarkdownSnippets.Tool --version 31.0.0 --global --ignore-failed-sources > /dev/null
        ${pkgs.dotnetCorePackages.sdk_10_0-bin}/bin/dotnet tool install Microsoft.Artifacts.CredentialProvider.NuGet.Tool --version 2.0.5 --global --ignore-failed-sources > /dev/null
      '';

      # yazi = "${pkgs.bat}/yazi/ya pkg add yazi-rs/flavors:catppuccin-mocha";
    };
  };
}
