{ inputs, pkgs, ... }:
let
  androidBuildToolsVersion = "37.0.0";
  androidSdk =
    (pkgs.androidenv.composeAndroidPackages {
      platformVersions = [
        "36"
        "37.0"
        "37.2"
      ];
      buildToolsVersions = [
        "36.0.0"
        androidBuildToolsVersion
      ];
      toolsVersion = null; # Skip the obsolete SDK Tools package.
      includeCmake = false;
      includeEmulator = true;
      includeSystemImages = true;
      systemImageTypes = [ "default" ];
      abiVersions = [ "x86_64" ];
    }).androidsdk;
  androidHome = "${androidSdk}/libexec/android-sdk";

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

    # Android development and device testing
    androidSdk
    (lib.hiPrio android-cli)
    (gradle_9.override { java = jdk21; })
    maestro
    scrcpy
    kotlin-language-server
    ktlint
  ];

  nixpkgs.config.android_sdk.accept_license = true;

  programs.java = {
    enable = true;
    package = pkgs.jdk21;
  };

  environment.variables = {
    ANDROID_HOME = androidHome;
    # Use the Nix-patched AAPT2 binary for Android Gradle builds.
    GRADLE_OPTS = "-Dorg.gradle.project.android.aapt2FromMavenOverride=${androidHome}/build-tools/${androidBuildToolsVersion}/aapt2";
  };

  services.flatpak.enable = true;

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
