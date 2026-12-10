{ inputs, pkgs, ... }:
let
  system = pkgs.stdenv.hostPlatform.system;
in
{
  programs.umbriel = {
    enable = true;
    package = inputs.umbriel.packages.${system}.default;
    portalPackage = inputs.umbriel.packages.${system}.xdg-desktop-portal-umbriel;
  };

  programs.noctalia = {
    enable = true;
    package = inputs.noctalia.packages.${system}.default;
  };

  # Noctalia updates this policy whenever the palette changes.
  systemd.tmpfiles.settings."10-noctalia-chromium" = {
    "/etc/chromium/policies/managed/noctalia-color.json".f = {
      user = "badiwidya";
      group = "users";
      mode = "0644";
      argument = "{}";
    };
  };

  services.displayManager.noctalia-greeter = {
    enable = true;
    passwordlessSyncUsers = [ "badiwidya" ];
  };

  xdg.portal.extraPortals = [
    inputs.luciole.packages.${system}.default
    pkgs.xdg-desktop-portal-gtk
  ];

  fonts = {
    enableDefaultPackages = false;

    packages = with pkgs; [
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

    fontconfig.defaultFonts = {
      sansSerif = [ "Inter" ];
      serif = [ "Liberation Serif" ];
      monospace = [ "IosevkaTerm Nerd Font Mono" ];
      emoji = [ "Noto Color Emoji" ];
    };
  };

  services.gnome.gnome-keyring.enable = true;
  services.gvfs.enable = true;

  hardware.bluetooth.enable = true;
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  services.tlp = {
    enable = true;
    pd.enable = true;
  };
  services.upower.enable = true;

  services.keyd = {
    enable = true;
    keyboards.default = {
      ids = [ "*" ];
      settings.main = {
        rightalt = "s";
        capslock = "esc";
        esc = "capslock";
      };
    };
  };
}
