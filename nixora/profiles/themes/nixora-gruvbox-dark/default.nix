{ pkgs }:

pkgs.runCommand "nixora-gruvbox-dark" { } ''
  mkdir -p $out/share/themes

  cp -r \
    ${pkgs.gruvbox-gtk-theme}/share/themes/Gruvbox-Dark \
    $out/share/themes/Nixora-Gruvbox-Dark

  chmod -R u+w $out/share/themes/Nixora-Gruvbox-Dark

  cp ${./gtk-3.0/gtk.css} \
    $out/share/themes/Nixora-Gruvbox-Dark/gtk-3.0/gtk.css

  cp ${./gtk-3.0/gtk-dark.css} \
    $out/share/themes/Nixora-Gruvbox-Dark/gtk-3.0/gtk-dark.css

  substituteInPlace \
    $out/share/themes/Nixora-Gruvbox-Dark/index.theme \
    --replace-fail 'Name=Gruvbox-Dark' 'Name=Nixora-Gruvbox-Dark' \
    --replace-fail 'GtkTheme=Gruvbox-Dark' 'GtkTheme=Nixora-Gruvbox-Dark' \
    --replace-fail 'MetacityTheme=Gruvbox-Dark' 'MetacityTheme=Nixora-Gruvbox-Dark'
''
