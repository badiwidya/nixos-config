{ inputs, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Desktop and GUI apps
    adw-gtk3
    adwaita-icon-theme
    foot
    inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
    seahorse
    gearlever
    libnotify
    imv
    mpv
    libreoffice
    brave-origin

    # CLI Utilities
    bubblewrap
    btop
    eza
    fd
    fzf
    jq
    neovim
    ripgrep
    tmux
    unzip
    wget
    yazi
    zoxide

    # Development tools
    basedpyright
    dbmate
    fnm
    gcc
    git
    github-cli
    gnumake
    go
    gofumpt
    golangci-lint
    gopls
    gotools
    lazygit
    nil
    nixfmt
    prettier
    ruff
    tree-sitter
    typescript-language-server
    uv
    vscode-langservers-extracted
  ];

  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      glib
      oniguruma
      icu
      sqlite
    ];
  };

  services.envfs.enable = true;
  programs.gnupg.agent.enable = true;
}
