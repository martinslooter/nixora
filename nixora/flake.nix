{
  description = "Nixora Linux";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, ... }: {
    nixosConfigurations.workstation = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      modules = [
        ({ ... }: {
           nixpkgs.overlays = [
              (import ./overlays/sddm.nix)
           ];
        })

        ./hosts/workstation/default.nix

        home-manager.nixosModules.home-manager

        ./modules/home-manager
      ];
    };
  };
}
