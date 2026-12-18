{ lib, config, ... }: {

  options.modules.networking = {
    enable = lib.mkEnableOption "general networking including wifi management and a mesh VPN.";
    tailscale.enable = lib.mkEnableOption "mesh VPN.";
    mDNS.enable = lib.mkEnableOption "Avahi multicast DNS resolution for devices on the local network.";
  };

  config = lib.mkMerge [

    (lib.mkIf config.modules.networking.enable {

      networking.networkmanager.enable = true;
      networking.nameservers = [ "9.9.9.9" "149.112.112.112" "193.138.219.74" "193.138.218.74" ];
      services.resolved.enable = true;

      modules.networking.tailscale.enable = lib.mkDefault true;
      modules.networking.mDNS.enable = lib.mkDefault true;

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

    (lib.mkIf config.modules.networking.mDNS.enable {
      services.avahi = {
        enable = true;
        nssmdns4= true;
      };
    })

  ];

}
