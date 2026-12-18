{ lib, config, pkgs, ... }: {

  options.modules.desktop = {

    enable = lib.mkEnableOption "a GUI session with a desktop, or to run the machine headless.";
    browsers.enable = lib.mkEnableOption "software to accessibly browse the internet at varying levels of security and privacy";
    audio.enable = lib.mkEnableOption "audio processing for the system.";
    bluetooth.enable = lib.mkEnableOption "bluetooth connections to the system.";

    compositor = lib.mkOption {
      type = lib.types.nullOr (lib.types.enum [ "hyprland" ]);
      default = null;
      description = "Which compositor to use to render the desktop and manage windows.";
    };

    shell = lib.mkOption {
      type = lib.types.nullOr (lib.types.enum [ "quickshell" ]);
      default = null;
      description = "Which desktop shell to use for utilities like launchers, status bars, lockscreens, and more.";
    };

  };

  config = lib.mkMerge [

    (lib.mkIf config.modules.desktop.enable {

      # Enable the desktop submodules
      modules.desktop.audio.enable = lib.mkDefault true;
      modules.desktop.bluetooth.enable = lib.mkDefault true;
      modules.desktop.compositor = lib.mkDefault "hyprland";
      modules.desktop.shell = lib.mkDefault "quickshell";

      # Include desktop-universal packages
      environment.systemPackages = with pkgs; [
        brightnessctl
        foot
        wev
      ];

    })

    (lib.mkIf config.modules.desktop.browsers.enable {
      environment.systemPackages = with pkgs; [
        (qutebrowser.override { enableWideVine = true; })
        librewolf
        tor-browser
      ];
    })


    (lib.mkIf config.modules.desktop.audio.enable {
      environment.systemPackages = [ pkgs.playerctl ];
      security.rtkit.enable = true;
      services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
        wireplumber.enable = true;
      };
    })

    (lib.mkIf config.modules.desktop.bluetooth.enable {
      environment.systemPackages = [ pkgs.bluetui ];
      hardware.bluetooth = {
        enable = true;
        powerOnBoot = true;
        settings = {
          Policy = {
            Experimental = true;
          };
        };
      };
    })

    (lib.mkIf (config.modules.desktop.compositor == "hyprland") {

      # Enable hyprland and its session manager
      programs.hyprland.enable = true;
      programs.hyprland.withUWSM = true;

      # Configure the portals for hyprland
      xdg.portal = {
        enable = true;
        extraPortals = with pkgs; [
          xdg-desktop-portal-hyprland
          xdg-desktop-portal-gtk
        ];
      };

      # Launch hyprland at startup
      services.greetd = {
        enable = true;
        settings = rec {
          initial_session = {
            command = "uwsm start hyprland.desktop";
            user = "cody";
          };
          default_session = initial_session;
        };
      };

      # Include a hyprland-native authenticator
      environment.systemPackages = [ pkgs.hyprpolkitagent ];

      # Set an environment variable reccomendded by hyprland for electron applications
      #environment.sessionVariables.NIXOS_OZONE_WL = "1";

    })

    (lib.mkIf (config.modules.desktop.shell == "quickshell") {
      qt.enable = true;
      environment.systemPackages = with pkgs; [
        qt6.qtwayland
        libsForQt5.qtwayland
        quickshell
        slurp
        grim
        wl-clipboard
        fuzzel
      ];
    })

  ];

}
