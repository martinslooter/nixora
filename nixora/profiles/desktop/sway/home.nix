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

  # Automatically configure displays when monitor connections change.
  services.kanshi = {
    enable = true;

    settings = [
      {
        profile = {
          name = "default";
          outputs = [
            {
              criteria = "*";
            }
          ];
        };
      }
    ];
  };

  services.dunst.enable = true;

  systemd.user.services.dunst.Install.WantedBy = [
    "sway-session.target"
  ];

  # Manage idle locking and display power with the Sway session.
  services.swayidle = {
    enable = true;

    timeouts = [
      {
        timeout = 300;
        command = "${pkgs.swaylock}/bin/swaylock -f -c 000000";
      }
      {
        timeout = 600;
        command = "${pkgs.sway}/bin/swaymsg 'output * power off'";
        resumeCommand = "${pkgs.sway}/bin/swaymsg 'output * power on'";
      }
    ];

    events = {
      before-sleep = "${pkgs.swaylock}/bin/swaylock -f -c 000000";
    };
  };

  # Graphical PolicyKit authentication agent, matching Fedora Sway Atomic.
  systemd.user.services.lxqt-policykit-agent = {
    Unit = {
      Description = "LXQt PolicyKit Authentication Agent";
      After = [ "sway-session.target" ];
      PartOf = [ "sway-session.target" ];
    };

    Service = {
      ExecStart = "${pkgs.lxqt.lxqt-policykit}/bin/lxqt-policykit-agent";
      Restart = "on-failure";
    };

    Install = {
      WantedBy = [ "sway-session.target" ];
    };
  };
}
