{ config, lib, ... }:

{
  config = lib.mkIf config.nixora.features.openssh.enable {
    services.openssh.enable = true;
  };
}
