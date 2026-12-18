{ lib, config, pkgs, ... } : {

  options.modules.browsers.enable = lib.mkEnableOption "Software to accessibly browse the internet at varying levels of security and privacy";

  config = lib.mkIf config.modules.browsers.enable {
    environment.systemPackages = with pkgs; [
      (qutebrowser.override { enableWideVine = true; })
      librewolf
      tor-browser
    ];
  };

}
