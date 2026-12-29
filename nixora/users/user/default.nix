{ pkgs, ... }:

{
  nixora.users.user = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];

    packages = with pkgs; [
      tree
    ];
  };

  nixora.home.users.user = ./home.nix;
}
