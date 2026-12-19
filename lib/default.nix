{ inputs, ... }: let

  lib = inputs.nixpkgs.lib;
  inherit (inputs) import-tree home-manager;

  utils = {

    mkHost = { builder ? lib.nixosSystem, config, ... }: builder {
      specialArgs = { inherit inputs utils; };
      modules = [
        (import-tree ../modules/nixos)
        home-manager.nixosModules.home-manager
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            extraSpecialArgs = { inherit inputs utils; };
            sharedModules = [ (inputs.import-tree ../modules/home) ];
          };
        }
        config
      ];
    };

  };

in
utils
