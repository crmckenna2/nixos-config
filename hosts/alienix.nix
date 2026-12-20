{ ... }: {

  config = { config, pkgs, ... }: {

    networking.hostName = "alienix";
    nixpkgs.hostPlatform = "x86_64-linux";
    system.stateVersion = "26.05";

    modules = {
      networking.enable = true;
      networking.wakeOnLan.client.enable = true;
      desktop.enable = true;
      desktop.displayType = "monitor";
      development.enable = true;
      development.agentic.enable = true;
      ollama.enable = true;
      gaming.enable = true;
      gaming.sunshine.enable = true;
    };

    services.sunshine.package = pkgs.sunshine.override { cudaSupport = true; };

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
        zed.enable = true;
      };
    };
    
    boot.binfmt.emulatedSystems = [ "aarch64-linux" ];

    boot.kernelPackages = pkgs.linuxPackages_latest;
    
    boot.initrd.availableKernelModules = [ "xhci_pci" "ahci" "nvme" "usbhid" "usb_storage" "sd_mod" ];
    boot.initrd.kernelModules = [ "nvidia" "nvidia-modeset" "nvidia-uvm" "nvidia-drm" ];
    boot.kernelParams = [ "gather_data_sampling=off" ];
    boot.kernelModules = [ "kvm-intel" ];
    boot.extraModulePackages = [ ];

    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;

    services.xserver.videoDrivers = [ "nvidia" ];
    hardware.nvidia = {
      modesetting.enable = true;
      powerManagement.enable = true;
      open = true;
      nvidiaSettings = true;
      package = config.boot.kernelPackages.nvidiaPackages.latest;
    };

    systemd.settings.Manager = {
      DefaultTimeoutStopSec = "15s";
      RebootWatchdogSec = "2min";
      RuntimeWatchdogSec = "30s";
    };
    systemd.user.extraConfig = ''
      DefaultTimeoutStopSec=15s
    '';

    hardware.enableRedistributableFirmware = true;
    hardware.cpu.intel.updateMicrocode = true;

    nix.settings = {
      substituters = [
        "https://cache.nixos-cuda.org"
      ];
      trusted-public-keys = [
        "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
      ];
    };

    fileSystems = {
      "/" = { 
        device = "/dev/disk/by-uuid/4da8a858-38d8-4bd7-b982-ecad997c5588";
        fsType = "ext4";
      };
      "/boot" = { 
        device = "/dev/disk/by-uuid/BA84-9990";
        fsType = "vfat";
        options = [ "fmask=0077" "dmask=0077" ];
      };
    };

    swapDevices = [ ];

  };

}
