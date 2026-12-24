{ pkgs, ... }:

{
  wayland.windowManager.sway = {
    enable = true;

    # Sway is installed and managed by NixOS.
    package = null;

    # Home Manager manages the Sway systemd session integration.
    systemd = {
      enable = true;
      dbusImplementation = "broker";
    };

    # Home Manager cannot validate without its own Sway package.
    checkConfig = false;

    # Keep XWayland enabled.
    xwayland = true;

    config = {
      modifier = "Mod4";
      terminal = "foot";
      menu = "rofi -terminal 'foot' -show combi -combi-modes drun#run -modes combi";

      # Waybar is managed by its own Home Manager systemd service.
      bars = [];
    };
  };

  programs.waybar = {
    enable = true;
    package = pkgs.waybar;

    settings = [
      (builtins.fromJSON (builtins.readFile ./waybar/config.json))
    ];

    style = ./waybar/style.css;

    systemd = {
      enable = true;
      targets = [ "sway-session.target" ];
    };
  };

  wayland.systemd.target = "sway-session.target";

  services.dunst.enable = true;

  systemd.user.services.dunst.Install.WantedBy = [
    "sway-session.target"
  ];

}
