{ config, lib, pkgs, ... }:

{
  imports = [
    ./toolbox.nix
  ];

  config = lib.mkIf config.nixora.features.containers.enable {
    virtualisation.podman = {
      enable = true;
      dockerCompat = false;
      dockerSocket.enable = false;
    };

    # Keep Podman rootless; do not activate the system-level API socket.
    systemd.sockets.podman.wantedBy = lib.mkForce [];

    environment.systemPackages = [
      pkgs.distrobox
    ];
  };
}
