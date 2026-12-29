{ config, lib, ... }:

let
  inherit (lib) mkOption types;

  nixoraUsers = config.nixora.users;
  homeUserModules = config.nixora.home.users;

  normalUsers = lib.filterAttrs
    (_: user: user.isNormalUser or false)
    nixoraUsers;

  homeConfigurations = lib.mapAttrs
    (name: user:
      let
        homeUserModule = lib.attrByPath [ name ] null homeUserModules;
      in
      {
        imports = [
          ../../profiles/home
        ] ++ lib.optional (homeUserModule != null) homeUserModule;

        home.username = name;
        home.homeDirectory = user.home or "/home/${name}";
      })
    normalUsers;
in
{
  options.nixora = {
    users = mkOption {
      type = types.attrsOf (types.attrsOf types.unspecified);
      default = {};
      description = "NixOS user accounts managed by Nixora.";
    };

    home.users = mkOption {
      type = types.attrsOf types.deferredModule;
      default = {};
      description = "User-specific Home Manager modules managed by Nixora.";
    };
  };

  config = {
    users.users = nixoraUsers;

    home-manager.useGlobalPkgs = true;
    home-manager.useUserPackages = true;
    home-manager.users = homeConfigurations;
  };
}
