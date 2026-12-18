{ lib, config, pkgs, ... }: {

  options.modules.zed.enable = lib.mkEnableOption "a GPU based IDE.";

  config = lib.mkIf config.modules.zed.enable {

    programs.zed-editor = {
      enable = true;
      extensions = [ "nix" "lua" "csharp" ];

      extraPackages = with pkgs; [
        nixd
        nixfmt-rfc-style
        lua-language-server
        roslyn-ls
        dotnet-sdk
      ];

      userSettings = {
        hour_format = "hour24";
        vim_mode = true;

        languages = {
          Nix = {
            language_servers = [ "nixd" "!nil" ];
          };
        };

        lsp = {
          nixd = {
            binary = {
              path = lib.getExe pkgs.nixd;
            };
          };
          lua-language-server = {
            binary = {
              path = lib.getExe pkgs.lua-language-server;
            };
          };
          roslyn = {
            binary = {
              path = lib.getExe pkgs.roslyn-ls;
              arguments = [ "--stdio" "--autoLoadProjects" ];
            };
          };
        };
      };
    };

  };

}
