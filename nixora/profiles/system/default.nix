{ pkgs, ... }:

{
  networking.networkmanager.enable = true;

  security.polkit.enablePkexecWrapper = true;

  services.openssh.enable = true;
  services.flatpak.enable = true;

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

  environment.systemPackages = with pkgs; [
    git
    vim
    wget
  ];
}
