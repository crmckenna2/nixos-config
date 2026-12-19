{ lib, config, pkgs, ... }: {

  options.modules.development.enable = lib.mkEnableOption "Various GUI and CLI tools useful when writing code";
  options.modules.development.agentic.enable = lib.mkEnableOption "Tools for agentic development";

  config = lib.mkMerge [

    (lib.mkIf config.modules.development.enable {
      environment.systemPackages = with pkgs; [
        tmux
        btop
        tree
        ripgrep
        fzf
        fd
        zip
        unzip
      ];
    })

    (lib.mkIf config.modules.development.agentic.enable {
      environment.systemPackages = with pkgs; [
        pi-coding-agent
        graphify
      ];
    })

  ];

}
