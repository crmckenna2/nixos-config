{ lib, config, pkgs, ... }: {

  options.modules.gaming = {
    enable = lib.mkEnableOption "a full gaming setup.";
    steam.enable = lib.mkEnableOption "a PC video game store and library, Steam.";
    minecraft.enable = lib.mkEnableOption "a FOSS launcher for minecraft.";
    homm3.enable = lib.mkEnableOption "the software required to run the homm3 binaries.";
    sunshine.enable = lib.mkEnableOption "software for hosting desktop streaming and remote desktop.";
    moonlight.enable = lib.mkEnableOption "a client for desktop streaming.";
  };

  config = lib.mkMerge [

    (lib.mkIf config.modules.gaming.enable {
      modules.gaming = {
        steam.enable = lib.mkDefault true;
        minecraft.enable = lib.mkDefault true;
        homm3.enable = lib.mkDefault true;
      };
    })

    (lib.mkIf config.modules.gaming.steam.enable {
      programs.steam.enable = true;
    })

    (lib.mkIf config.modules.gaming.minecraft.enable {
      hardware.graphics.extraPackages = [ pkgs.ocl-icd ];
      environment.systemPackages = with pkgs; [
        (prismlauncher.override {
          jdks = [ jdk25 ];
          additionalLibs = [ ocl-icd ];
        })
      ];
    })

    (lib.mkIf config.modules.gaming.homm3.enable {
      environment.systemPackages = with pkgs; [
        wineWow64Packages.full
        xvfb-run
      ];
    })

    (lib.mkIf config.modules.gaming.sunshine.enable {
      users.users.cody.extraGroups = [ "uinput" ];
      services.sunshine = {
        enable = true;
        autoStart = true;
        capSysAdmin = true;
        openFirewall = true;
        settings = {
          capture = "kms";
          csrf_allowed_origins = "https://alienix:47990,https://alienix.local:47990";
        };
      };
    })

    (lib.mkIf config.modules.gaming.moonlight.enable {
      programs.moonlight-qt.enable = true;
    })

  ];
  
}
