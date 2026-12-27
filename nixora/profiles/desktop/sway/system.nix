{ pkgs, ... }:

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

  services.power-profiles-daemon.enable = true;

  # Realtime scheduling support for PipeWire.
  security.rtkit.enable = true;
}
