{ pkgs, ... }:

{
  networking.networkmanager.enable = true;

  services.openssh.enable = true;

  environment.systemPackages = with pkgs; [
    git
    vim
    wget
  ];
}
