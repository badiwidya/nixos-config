{ inputs, pkgs, ... }:
let
  # Temporary: pandas-stubs pulls broken PyTables into pdfplumber's tests.
  markitdownPkg = pkgs.python3Packages.markitdown.override {
    pdfplumber = pkgs.python3Packages.pdfplumber.overridePythonAttrs (old: {
      nativeCheckInputs = builtins.filter (p: (p.pname or "") != "pandas-stubs") old.nativeCheckInputs;
    });
  };
  heliumAppImageRunner = pkgs.appimage-run.overrideAttrs (previous: {
    # Expose the Noctalia-managed policy directory inside Helium's FHS environment.
    extraBwrapArgs = (previous.extraBwrapArgs or [ ]) ++ [
      "--ro-bind-try /etc/chromium/policies /etc/chromium/policies"
    ];
  });
in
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
    zathura
    brave-origin
    (writeShellScriptBin "helium" ''
      exec ${heliumAppImageRunner}/bin/appimage-run "$HOME/AppImages/helium.appimage" "$@"
    '')

    # CLI utilities
    bat
    bubblewrap
    btop
    chezmoi
    delta
    eza
    fd
    fzf
    jq
    just
    neovim
    ripgrep
    tmux
    unzip
    wget
    wl-clipboard
    yazi
    yq-go
    zoxide

    # Publishing and document tools
    poppler-utils
    tinymist
    typst
    typstyle
    ((python3Packages.toPythonApplication markitdownPkg).overridePythonAttrs (old: {
      dependencies =
        (old.dependencies or [ ])
        ++ markitdownPkg.optional-dependencies.pdf
        ++ markitdownPkg.optional-dependencies.docx;
    }))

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
    kdePackages.qtdeclarative
    lazygit
    luau
    luau-lsp
    nil
    nixfmt
    prettier
    python3
    ruff
    stylua
    tree-sitter
    typescript-language-server
    uv
    vscode-langservers-extracted
  ];

  virtualisation.docker = {
    enable = true;
  };

  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      glib
      icu
      oniguruma
      sqlite
    ];
  };

  services.envfs.enable = true;
  programs.gnupg.agent.enable = true;

  services.logind.settings.Login = {
    HandlePowerKey = "ignore";
  };
}
