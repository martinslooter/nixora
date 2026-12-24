{ config, lib, ... }:

let
  inherit (lib) mkOption types;

  nixoraUsers = config.nixora.users;

  normalUsers = lib.filterAttrs
    (_: user: user.isNormalUser or false)
    nixoraUsers;

  homeConfigurations = lib.mapAttrs
    (name: user: {
      imports = [
        ../../profiles/home
      ];

      home.username = name;
      home.homeDirectory = user.home or "/home/${name}";
    })
    normalUsers;
in
{
  options.nixora.users = mkOption {
    type = types.attrsOf (types.attrsOf types.unspecified);
    default = {};
    description = "User accounts managed by Nixora.";
  };

  config = {
    users.users = nixoraUsers;

    home-manager.useGlobalPkgs = true;
    home-manager.useUserPackages = true;
    home-manager.users = homeConfigurations;
  };
}
