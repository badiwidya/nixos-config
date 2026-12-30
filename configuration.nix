{ pkgs, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./desktop.nix
    ./software.nix
  ];

  boot = {
    loader = {
      systemd-boot = {
        enable = true;
        configurationLimit = 8;
      };
      efi.canTouchEfiVariables = true;
    };

    tmp = {
      useTmpfs = false;
      cleanOnBoot = true;
    };

    # blacklistedKernelModules = [ "nouveau" ];
    kernelPackages = pkgs.linuxPackages_latest;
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

  zramSwap = {
    enable = true;
    memoryPercent = 100;
  };

  networking = {
    hostName = "chaldea";
    networkmanager.enable = true;
  };

  services.openssh.enable = false;
  time.timeZone = "Asia/Jakarta";

  programs.zsh.enable = true;
  users.users.badiwidya = {
    isNormalUser = true;
    shell = pkgs.zsh;
    extraGroups = [
      "wheel"
      "networkmanager"
      "docker"
    ];
  };

  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    auto-optimise-store = true;
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };

  nixpkgs.config.allowUnfree = true;

  programs.nh = {
    enable = true;
    flake = "/home/badiwidya/NixOS";
    clean = {
      enable = true;
      dates = "*-*-1/3";
      extraArgs = "--keep-since 3d --keep 5";
    };
  };

  system.stateVersion = "26.11";
}
