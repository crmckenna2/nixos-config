{ config, inputs, pkgs, ... }: {

  config = {
    
    # Nix settings
    nix.settings.experimental-features = [ "nix-command" "flakes" ];
    nix.settings.use-xdg-base-directories = true;
    programs.direnv = {
      enable = true;
      nix-direnv.enable = true;
    };

    # Nixpkgs options
    nixpkgs.config.allowUnfree = true;
    nixpkgs.overlays = [
      ( final: prev: {
        stable = import inputs.nixpkgs-stable {
          inherit (prev.stdenv.hostPlatform) system;
          config.allowUnfree = config.nixpkgs.config.allowUnfree;
        };
      })
    ];

    # Home manager setup and configuration
    home-manager.useGlobalPkgs = true;
    home-manager.useUserPackages = true;

    # Essential packages
    programs.fish.enable = true;
    environment.systemPackages = with pkgs; [
      git
      nix-index
      comma
      nh
    ];

    # Locale settings
    services.xserver.xkb.layout = "us";
    i18n.defaultLocale = "en_US.UTF-8";
    time.timeZone = "America/Chicago";

    # Security
    security.sudo.wheelNeedsPassword = false; 
    nix.settings.trusted-users = [ "root" "@wheel" ];

    # Yet to categorize
    fonts.packages = with pkgs; [
      cascadia-code
    ];

  };

}
