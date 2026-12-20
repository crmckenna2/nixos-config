{ lib, config, pkgs, ... }: let

  sshKeys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICh7Kr1zXCNu+SzbFwwwMDrI1gZoJIRMV0dG9CUU9Lxm cody@alienix"
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFs7lM01b/MzT0P6tkcPSaozMJn+CxDCDUeNdg7MbXqg cody@nixps"
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGoDs8QVTmyE8odxvUZpbvy1gzxjQydRRYueR335ntXq cody@nixberry"
  ];

in {

  options.modules.networking = {
    enable = lib.mkEnableOption "general networking including wifi management and a mesh VPN.";
    tailscale.enable = lib.mkEnableOption "mesh VPN.";
    openssh-server.enable = lib.mkEnableOption "host an openssh server.";
    mDNS.enable = lib.mkEnableOption "Avahi multicast DNS resolution for devices on the local network.";
    wakeOnLan.client.enable = lib.mkEnableOption "the ability to turn on the machine by recieving a magic packet from the LAN.";
    wakeOnLan.server.enable = lib.mkEnableOption "the ability to send magic packets to machines on the LAN.";
  };

  config = lib.mkMerge [

    (lib.mkIf config.modules.networking.enable {

      networking.networkmanager.enable = true;
      networking.nameservers = [ "9.9.9.9" "149.112.112.112" "193.138.219.74" "193.138.218.74" ];
      services.resolved.enable = true;

      modules.networking = {
        tailscale.enable = lib.mkDefault true;
        openssh-server.enable = lib.mkDefault true;
        mDNS.enable = lib.mkDefault true;
      };

    })

    (lib.mkIf config.modules.networking.tailscale.enable {
      services.tailscale = {
        enable = true;
        openFirewall = true;
        extraSetFlags = [
          "--ssh"
        ];
      };
    })

    (lib.mkIf config.modules.networking.openssh-server.enable {
      services.openssh = {
        enable = true;
        settings.PasswordAuthentication = false;
      };
      users.users.cody.openssh.authorizedKeys.keys = sshKeys;
    })

    (lib.mkIf config.modules.networking.mDNS.enable {
      services.avahi = {
        enable = true;
        nssmdns4= true;
      };
    })

    (lib.mkIf config.modules.networking.wakeOnLan.client.enable {
      networking.interfaces.enp6s0.wakeOnLan = {
        enable = true;
        policy = [ "magic" ];
      };
    })

    (lib.mkIf config.modules.networking.wakeOnLan.server.enable {
      environment.systemPackages = [ pkgs.wakeOnLan ];
    })

  ];

}
