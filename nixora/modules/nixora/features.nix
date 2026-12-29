{ lib, ... }:

{
  options.nixora.features = {
    flatpak.enable = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Enable Flatpak application management.";
    };

    openssh.enable = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Enable the OpenSSH server.";
    };

    containers.enable = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Enable Podman, Distrobox and the Nixora Toolbox wrapper.";
    };
  };
}
