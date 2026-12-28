
{ pkgs, ... }:

let
  sddmGreeterConfig = pkgs.writeText "sddm-sway.conf" ''
    ${builtins.readFile ./sddm/sway.conf}
  '';

  sddmSwayCompositor = pkgs.writeShellScript "sddm-sway-compositor" ''
    export WLR_RENDERER=pixman
    export WLR_DRM_NO_ATOMIC=1

    exec ${pkgs.sway}/bin/sway \
      --config ${sddmGreeterConfig} \
      "$@"
  '';

  sddmNixoraTheme = pkgs.stdenvNoCC.mkDerivation {
    pname = "sddm-nixora-theme";
    version = "0.1.0";

    src = ./sddm/03-nixora;
    dontUnpack = true;
    dontBuild = true;

    installPhase = ''
      themeDir="$out/share/sddm/themes/03-nixora"
      mkdir -p "$themeDir"

      cp -r "$src"/. "$themeDir"/

      rm "$themeDir/theme.conf"

      printf '%s\n' \
        '[General]' \
        'background=${./wallpaper/gruvforest-4k.png}' \
        > "$themeDir/theme.conf"
  '';
  };
in
{
  programs.sway = {
    enable = true;

    xwayland.enable = true;

    extraPackages = with pkgs; [
      rofi
      libnotify
      pavucontrol
      foot
      swaylock
      swayidle
      swaybg
      wdisplays
      grim
      slurp
      wl-clipboard
      thunar
      imv
      networkmanagerapplet
      playerctl
      brightnessctl
      xdg-desktop-portal
      xdg-desktop-portal-wlr
      xdg-desktop-portal-gtk
      power-profiles-daemon
    ];
  };

  xdg.portal.wlr.settings = {
    screencast = {
      chooser_type = "dmenu";
      chooser_cmd = "${pkgs.rofi}/bin/rofi -dmenu -i -p 'Share screen'";
    };
  };

  services.displayManager.sessionPackages = [
    pkgs.sway
  ];

  environment.systemPackages = [
    sddmNixoraTheme
  ];

  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;

    settings = {
      General = {
        DisplayServer = "wayland";
        GreeterEnvironment = "QT_WAYLAND_SHELL_INTEGRATION=xdg-shell";
      };

      Wayland = {
        CompositorCommand = "${sddmSwayCompositor}";
      };

      Theme = {
        Current = "03-nixora";
        CursorTheme = "Adwaita";
        CursorSize = 24;
      };
    };
  };

  services.power-profiles-daemon.enable = true;

  security.rtkit.enable = true;
}

