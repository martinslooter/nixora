{ config, lib, pkgs, ... }:

let
  cfg = config.nixora.features.flatpak;
in
{
  options.nixora.features.flatpak.autoUpdate.enable =
    lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Enable automatic system-wide Flatpak updates.";
    };

  config = lib.mkIf cfg.enable {
    services.flatpak.enable = true;

    xdg.portal = {
      enable = true;
      config.common.default = "gtk";
      extraPortals = [
        pkgs.xdg-desktop-portal-gtk
      ];
    };

    systemd.services.flatpak-flathub = {
      description = "Configure the Flathub Flatpak remote";

      wantedBy = [ "multi-user.target" ];
      after = [ "network-online.target" ];
      wants = [ "network-online.target" ];

      path = [ pkgs.flatpak ];

      serviceConfig = {
        Type = "oneshot";
        RemainAfterExit = true;
      };

      script = ''
        flatpak remote-add --if-not-exists --system \
          flathub https://dl.flathub.org/repo/flathub.flatpakrepo
      '';
    };

    systemd.services.flatpak-update = lib.mkIf cfg.autoUpdate.enable {
      description = "Update system-wide Flatpak applications";

      after = [ "network-online.target" ];
      wants = [ "network-online.target" ];

      path = [ pkgs.flatpak ];

      serviceConfig.Type = "oneshot";

      script = ''
        flatpak update --system --noninteractive --assumeyes
      '';
    };

    systemd.timers.flatpak-update = lib.mkIf cfg.autoUpdate.enable {
      description = "Daily system-wide Flatpak updates";

      wantedBy = [ "timers.target" ];

      timerConfig = {
        OnCalendar = "daily";
        RandomizedDelaySec = "1h";
        Persistent = true;
        Unit = "flatpak-update.service";
      };
    };
  };
}
