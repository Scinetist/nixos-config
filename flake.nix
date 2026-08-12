{
  description = "a thing";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
    home-manager.url = "github:nix-community/home-manager";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, home-manager, flake-utils, ... }:
    flake-utils.lib.eachSystem [ "x86_64-linux" ] (system:
      let
        pkgs = import nixpkgs { inherit system; };
      in
      {
        nixosConfigurations.nixosAtHome = pkgs.lib.nixosSystem {
          system = system;
          modules = [
            ./configuration.nix
            home-manager.nixosModules.home-manager
          ];
          specialArgs = { inherit pkgs; };
        };

        homeConfigurations.scinetist = home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          username = "scinetist";
          homeDirectory = "/home/scinetist";
          configuration = ./home.nix;
        };
      });
}
