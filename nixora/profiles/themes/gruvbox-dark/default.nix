{ pkgs, ... }:

let
  nixoraGruvboxDark = import ../nixora-gruvbox-dark {
    inherit pkgs;
  };
in
{
  gtk = {
    enable = true;

    theme = {
      name = "Nixora-Gruvbox-Dark";
      package = nixoraGruvboxDark;
    };

    iconTheme = {
      name = "Gruvbox-Plus-Dark";
      package = pkgs.gruvbox-plus-icons;
    };

    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = true;
    };

    gtk4.extraConfig = {
      gtk-application-prefer-dark-theme = true;
    };
  };

  dconf = {
    enable = true;

    settings."org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
    };
  };

  home.file.".themes/Nixora-Gruvbox-Dark".source =
    "${nixoraGruvboxDark}/share/themes/Nixora-Gruvbox-Dark";
}
