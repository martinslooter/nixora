{ ... }:

{
  imports = [
    ./system.nix
  ];

  home-manager.sharedModules = [
    ./home.nix
    ../../themes/gruvbox-dark
  ];
}
