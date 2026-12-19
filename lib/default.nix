{ inputs, ... }: let

  lib = inputs.nixpkgs.lib;
  inherit (inputs) import-tree home-manager;

  helpers = {

    mkHost = { builder ? lib.nixosSystem, config, ... }: builder {
      specialArgs = { inherit inputs helpers; };
      modules = [
        (import-tree ../modules/nixos)
        home-manager.nixosModules.home-manager
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            extraSpecialArgs = { inherit inputs helpers; };
            sharedModules = [ (inputs.import-tree ../modules/home) ];
          };
        }
        config
      ];
    };

  };

in
helpers
