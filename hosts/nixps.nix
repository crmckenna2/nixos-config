{ ... }: {

  config = { pkgs, ... }: {

    networking.hostName = "nixps";
    nixpkgs.hostPlatform = "x86_64-linux";
    system.stateVersion = "25.11";

    modules = {
      networking.enable = true;
      desktop.enable = true;
      desktop.displayType = "backlight";
      development.enable = true;
      development.agentic.enable = true;
      gaming.enable = true;
      gaming.moonlight.enable = true;
    };

    hardware.graphics.extraPackages = [ pkgs.intel-media-driver ];
    environment.sessionVariables = {
      LIBVA_DRIVER_NAME = "iHD";
    };

    users.users.cody = {
      isNormalUser = true;
      description = "cody";
      extraGroups = [ "networkmanager" "wheel" ];
      shell = pkgs.fish;
    };

    home-manager.users.cody = {
      home.stateVersion = "25.11";
      modules = {
        neovim.enable = true;
        zed.enable = true;
      };
    };

    boot.kernelPackages = pkgs.linuxPackages_latest;

    boot.initrd.availableKernelModules = [
      "xhci_pci"
      "thunderbolt"
      "vmd"
      "nvme"
      "usb_storage"
      "sd_mod"
      "rtsx_pci_sdmmc"
    ];
    boot.initrd.kernelModules = [ ];
    boot.kernelModules = [ "kvm-intel" ];
    boot.extraModulePackages = [ ];

    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;

    hardware.enableRedistributableFirmware = true;
    hardware.cpu.intel.updateMicrocode = true;

    fileSystems = {
      "/" = {
        device = "/dev/disk/by-uuid/947ebe50-f54e-4d85-a2a6-b2fbfcfa228a";
        fsType = "ext4";
      };
      "/boot" = {
        device = "/dev/disk/by-uuid/3767-AEEB";
        fsType = "vfat";
        options = [ "fmask=0077" "dmask=0077" ];
      };
    };

    swapDevices = [ ];

  };

}
