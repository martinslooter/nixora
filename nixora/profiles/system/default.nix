{ config, lib, pkgs, ... }:

let
  cfg = config.nixora.system.flatpak.autoUpdate;
in
{
  options.nixora.system.flatpak.autoUpdate.enable =
    lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Enable automatic system-wide Flatpak updates.";
    };

  config = {
    networking.networkmanager.enable = true;

    security.polkit.enablePkexecWrapper = true;

    services.openssh.enable = true;
    services.flatpak.enable = true;

    virtualisation.podman = {
      enable = true;
      dockerCompat = false;
      dockerSocket.enable = false;
    };

    # Keep Podman rootless; do not activate the system-level API socket.
    systemd.sockets.podman.wantedBy = lib.mkForce [];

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

    systemd.services.flatpak-update = lib.mkIf cfg.enable {
      description = "Update system-wide Flatpak applications";

      after = [ "network-online.target" ];
      wants = [ "network-online.target" ];

      path = [ pkgs.flatpak ];

      serviceConfig.Type = "oneshot";

      script = ''
        flatpak update --system --noninteractive --assumeyes
      '';
    };

    systemd.timers.flatpak-update = lib.mkIf cfg.enable {
      description = "Daily system-wide Flatpak updates";

      wantedBy = [ "timers.target" ];

      timerConfig = {
        OnCalendar = "daily";
        RandomizedDelaySec = "1h";
        Persistent = true;
        Unit = "flatpak-update.service";
      };
    };

    environment.systemPackages = with pkgs; [
      git
      vim
      wget
      distrobox
    ];
  };
  imports = [
    ./toolbox.nix
  ];
}
