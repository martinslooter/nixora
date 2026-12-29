{ config, pkgs, ... }:

let
  theme = import ../../themes/gruvbox-dark/palette.nix;
in

{
  home.file."screenshots/.keep".text = "";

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

    extraConfig = ''
      workspace number 1

      output * bg ${./wallpaper/gruvforest-4k.png} fill

      default_border pixel 1
      default_floating_border pixel 1

      titlebar_border_thickness 2
      titlebar_padding 4 2

      gaps inner 2
      gaps outer 0

      hide_edge_borders none

      bindsym Mod4+Ctrl+Escape exec ${pkgs.swaylock}/bin/swaylock -f -c 000000

      # Make screenshots, save them and copy them to the clipboard.
      set $shotdir ~/screenshots
      bindsym Mod4+p exec sh -c 'f=$shotdir/screenshot-$(date +%Y%m%d-%H%M%S).png; grim -g "$(slurp)" "$f" && wl-copy < "$f"'

      # Inhibit idle handling while an application is fullscreen.
      for_window [app_id=".*"] inhibit_idle fullscreen

      # Standard multimedia keys.
      bindsym XF86AudioRaiseVolume exec wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 2%+
      bindsym XF86AudioLowerVolume exec wpctl set-volume @DEFAULT_AUDIO_SINK@ 2%-
      bindsym XF86AudioMute exec wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle
      bindsym XF86AudioMicMute exec wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle

      bindsym XF86AudioPlay exec playerctl play-pause
      bindsym XF86AudioNext exec playerctl next
      bindsym XF86AudioPrev exec playerctl previous
    '';

    config = {
      modifier = "Mod4";
      terminal = "foot";
      menu = "rofi -terminal 'foot' -show combi -combi-modes drun#run -modes combi";

      # Waybar is managed by its own Home Manager systemd service.
      bars = [];

      colors = {
        focused = {
          border = theme.focusedBorder;
          background = theme.bg1;
          text = theme.fg;
          indicator = theme.yellow;
          childBorder = theme.focusedBorder;
        };

        focusedInactive = {
          border = theme.bg3;
          background = theme.bg1;
          text = theme.fg4;
          indicator = theme.bg3;
          childBorder = theme.bg3;
        };

        unfocused = {
          border = theme.bg2;
          background = theme.bg;
          text = theme.fg4;
          indicator = theme.bg2;
          childBorder = theme.bg2;
        };

        urgent = {
          border = theme.red;
          background = theme.red;
          text = theme.fg;
          indicator = theme.orange;
          childBorder = theme.red;
        };

        placeholder = {
          border = theme.bg2;
          background = theme.bg;
          text = theme.fg4;
          indicator = theme.bg2;
          childBorder = theme.bg2;
        };

        background = theme.bg;
      };
    };
  };

  programs.waybar = {
    enable = true;
    package = pkgs.waybar;

    settings = [
      (builtins.fromJSON (builtins.readFile ./waybar/config.json))
    ];

    style = builtins.replaceStrings (map (name: "@${name}@") (builtins.attrNames theme)) (builtins.attrValues theme) (builtins.readFile ./waybar/style.css);

    systemd = {
      enable = true;
      targets = [ "sway-session.target" ];
    };
  };

  programs.foot = {
    enable = true;
    settings = {
      main = {
        term = "xterm-256color";
        font = "0xProto Nerd Font:size=14";
        pad = "12x12";
      };

      csd = {
        preferred = "none";
      };

      colors-dark = {
        alpha = "0.95";
        background = builtins.substring 1 6 theme.bg;
        foreground = builtins.substring 1 6 theme.fg;

        regular0 = builtins.substring 1 6 theme.bg;
        regular1 = builtins.substring 1 6 theme.red;
        regular2 = builtins.substring 1 6 theme.green;
        regular3 = builtins.substring 1 6 theme.yellow;
        regular4 = builtins.substring 1 6 theme.blue;
        regular5 = builtins.substring 1 6 theme.purple;
        regular6 = builtins.substring 1 6 theme.aqua;
        regular7 = builtins.substring 1 6 theme.fg4;

        bright0 = "928374";
        bright1 = "fb4934";
        bright2 = "b8bb26";
        bright3 = "fabd2f";
        bright4 = "83a598";
        bright5 = "d3869b";
        bright6 = "8ec07c";
        bright7 = builtins.substring 1 6 theme.fg;

        selection-background = builtins.substring 1 6 theme.bg2;
        selection-foreground = builtins.substring 1 6 theme.fg;
      };
    };
  };

  wayland.systemd.target = "sway-session.target";

  # Automatically configure displays when monitor connections change.
  services.kanshi = {
    enable = true;

    settings = [
      {
        include = "${config.home.homeDirectory}/.config/kanshi/wdisplays.conf";
      }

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

  xdg.dataFile."applications/network.cycles.wdisplays.desktop".text = ''
    [Desktop Entry]
    Type=Application
    Name=Displays
    Comment=Configure displays
    Exec=env WDISPLAYS_KANSHI_CONFIG=${config.home.homeDirectory}/.config/kanshi/wdisplays.conf wdisplays
    Terminal=false
    Categories=Settings;
  '';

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

  programs.swaylock = {
    enable = true;
    settings = {
      image = "${./wallpaper/gruvforest-4k.png}";
      scaling = "fill";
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
