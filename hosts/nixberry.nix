{ inputs, ... }: {

  builder = inputs.nixos-raspberrypi.lib.nixosSystem;
  extraBuilderArgs = { inherit (inputs) nixpkgs; };
  extraSpecialArgs = inputs;

  config = { config, pkgs, ... }: {

    imports = with inputs.nixos-raspberrypi.nixosModules; [
      raspberry-pi-5.base
      raspberry-pi-5.bluetooth
    ];

    system.nixos.tags = [
      "raspberry-pi-${config.boot.loader.raspberry-pi.variant}"
      config.boot.loader.raspberry-pi.bootloader
      config.boot.kernelPackages.kernel.version
    ];

    networking.hostName = "nixberry";
    nixpkgs.hostPlatform = "aarch64-linux";
    system.stateVersion = "26.05";

    modules = {
      networking.enable = true;
      networking.wakeOnLan.server.enable = true;
      development.enable = true;
    };

    users.users.cody = {
      isNormalUser = true;
      description = "cody";
      extraGroups = [ "networkmanager" "wheel" ];
      shell = pkgs.fish;
    };

    home-manager.users.cody = {
      home.stateVersion = "26.05";
      modules = {
        neovim.enable = true;
      };
    };

    boot.loader.raspberry-pi.bootloader = "kernel";

    nix.settings = {
      substituters = [
        "https://nixos-raspberrypi.cachix.org"
      ];
      trusted-public-keys = [
        "nixos-raspberrypi.cachix.org-1:4iMO9LXa8BqhU+Rpg6LQKiGa2lsNh/j2oiYLNOQ5sPI="
      ];
    };

    fileSystems = {
      "/boot/firmware" = {
        device = "/dev/disk/by-label/FIRMWARE";
        fsType = "vfat";
        options = [
          "noatime"
          "noauto"
          "x-systemd.automount"
          "x-systemd.idle-timeout=1min"
        ];
      };
     "/" = {
      device = "/dev/disk/by-label/NIXOS_SD";
      fsType = "ext4";
      options = [ "noatime" ];
      };
    };

  };

}
