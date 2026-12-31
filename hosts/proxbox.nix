{ ... }: {

  config = { pkgs, ... }: {

    networking.hostName = "proxbox";
    nixpkgs.hostPlatform = "x86_64-linux";
    system.stateVersion = "26.11";

    modules = {
      networking.enable = true;
      networking.tailscale.enable = false;
      networking.mDNS.enable = false;
      development.enable = true;
    };

    users.users.cody = {
      isNormalUser = true;
      description = "cody";
      extraGroups = [ "networkmanager" "wheel" ];
      shell = pkgs.fish;
    };

    home-manager.users.cody = {
      home.stateVersion = "26.11";
      modules = {
        neovim.enable = true;
      };
    };

    boot.kernelPackages = pkgs.linuxPackages_latest;

    boot.initrd.availableKernelModules = [
      "ata_piix"
      "uhci_hcd"
      "virtio_net"
      "virtio_pci"
      "virtio_mmio"
      "virtio_blk"
      "virtio_scsi"
      "9p"
      "9pnet_virtio"
      "usbhid"
      "sd_mod"
    ];
    boot.initrd.kernelModules = [
      "virtio_balloon"
      "virtio_console"
      "virtio_rng"
      "virtio_gpu"
    ];
    boot.kernelModules = [ ];
    boot.extraModulePackages = [ ];

    boot.loader.grub = {
      enable = true;
      devices = [ "/dev/sda" ];
      efiSupport = true;
      efiInstallAsRemovable = true;
    };

    hardware.enableRedistributableFirmware = true;

    fileSystems = {
      "/" = {
        device = "/dev/disk/by-uuid/43b2f019-9a08-482f-acae-1dfa3029f3f0";
        fsType = "ext4";
      };
      "/boot" = {
        device = "/dev/disk/by-uuid/C5D0-40E5";
        fsType = "vfat";
        options = [ "fmask=0077" "dmask=0077" ];
      };
    };

    swapDevices = [ ];

  };

}
