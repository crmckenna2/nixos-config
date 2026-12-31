{

  description = "A flake describing configurations for my machines.";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-26.11";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    nixos-raspberrypi.url = "github:nvmd/nixos-raspberrypi/main";
    import-tree.url = "github:vic/import-tree";
  };

  outputs = inputs: let
    inherit (inputs) import-tree;
    lib = inputs.nixpkgs.lib;
    helpers = import ./lib { inherit inputs; };
  in {

    nixosConfigurations = {
      alienix = helpers.mkHost ((import ./hosts/alienix.nix) { inherit inputs lib; });
      nixps = helpers.mkHost ((import ./hosts/nixps.nix) { inherit inputs lib; });
      nixberry = helpers.mkHost ((import ./hosts/nixberry.nix) { inherit inputs lib; });
      proxbox = helpers.mkHost ((import ./hosts/proxbox.nix) { inherit inputs lib; });
    };

    nixosModules.default = import-tree ./modules/nixos;
    homeModules.default = import-tree ./modules/home;

  };
 
}
