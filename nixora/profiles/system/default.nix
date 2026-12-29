{ pkgs, ... }:

{
  imports = [
    ../features/flatpak
    ../features/openssh
    ../features/containers
  ];

  networking.networkmanager.enable = true;

  security.polkit.enablePkexecWrapper = true;

  environment.systemPackages = with pkgs; [
    git
    vim
    wget
  ];
}
