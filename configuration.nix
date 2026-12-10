{ inputs, pkgs, ... }:
{

  imports = [ ./hardware-configuration.nix ];

  environment.systemPackages = with pkgs; [
    adw-gtk3
    adwaita-icon-theme
    bubblewrap

    nil
    nixfmt

    fzf
    fd
    zoxide
    eza
    ripgrep
    fnm

    tmux
    neovim
    git

    gcc
    gnumake

    foot
    inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
    seahorse
    gearlever

    btop
    dbmate
    jq
    libnotify
    github-cli
    go
    golangci-lint
    gopls
    gofumpt
    gotools
    imv
    mpv
    lazygit
    prettier
    ruff
    libreoffice

    # kalo butuh, ini mah di shell.nix aja jujur
    # typst
    # tinymist
    # typstyle

    tree-sitter
    unzip
    uv
    wget
    yazi
    typescript-language-server
    basedpyright
    vscode-langservers-extracted

    brave-origin
  ];

  fonts.packages = with pkgs; [
    inter
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    noto-fonts-lgc-plus
    liberation_ttf
    corefonts
    vista-fonts
    nerd-fonts.iosevka-term
  ];

  programs.nh = {
    enable = true;
    flake = "/home/badiwidya/NixOS";
    clean = {
      enable = true;
      dates = "*-*-1/3";
      extraArgs = "--keep-since 3d --keep 5";
    };
  };

  programs.umbriel = {
    enable = true;
    package = inputs.umbriel.packages.${pkgs.stdenv.hostPlatform.system}.default;
    portalPackage =
      inputs.umbriel.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-umbriel;
  };

  programs.noctalia = {
    enable = true;
    package = inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default;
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

  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  programs.zsh.enable = true;
  users.users.badiwidya = {
    isNormalUser = true;
    shell = pkgs.zsh;
    extraGroups = [
      "wheel"
      "networkmanager"
    ];
  };

  xdg.portal.extraPortals = [
    inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
    pkgs.xdg-desktop-portal-gtk
  ];

  services.gnome.gnome-keyring.enable = true;

  services.envfs.enable = true;

  services.gvfs.enable = true;

  services.displayManager.noctalia-greeter = {
    enable = true;
    passwordlessSyncUsers = [ "badiwidya" ];
  };

  hardware.bluetooth.enable = true;

  services.tlp = {
    enable = true;
    pd.enable = true;
  };

  services.upower.enable = true;

  programs.gnupg.agent = {
    enable = true;
  };

  services.openssh.enable = true;

  services.keyd = {
    enable = true;
    keyboards.default = {
      ids = [ "*" ];
      settings = {
        main = {
          rightalt = "s";
          capslock = "esc";
          esc = "capslock";
        };
      };
    };
  };

  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nix.settings = {
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };

  nix.settings.auto-optimise-store = true;

  nixpkgs.config.allowUnfree = true;

  zramSwap = {
    enable = true;
    memoryPercent = 100;
  };

  time.timeZone = "Asia/Jakarta";

  boot = {
    loader = {
      systemd-boot = {
        enable = true;
        configurationLimit = 8;
      };

      efi.canTouchEfiVariables = true;
    };

    # blacklistedKernelModules = [ "nouveau" ];
    kernelPackages = pkgs.linuxPackages_latest;
  };

  networking = {
    hostName = "chaldea";
    networkmanager.enable = true;
  };

  fileSystems."/mnt/data" = {
    device = "/dev/disk/by-uuid/31285816-fa65-4e19-8c3d-3dc9b1f3c159";
    fsType = "ext4";
    options = [
      "nofail"
      "x-systemd.automount"
      "x-systemd.device-timeout=5s"
      "noatime"
    ];
  };

  system.stateVersion = "26.11"; # Did you read the comment?

}
