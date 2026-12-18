{ lib, config, pkgs, ... } : {
  
  options.modules.neovim.enable = lib.mkEnableOption "the Neovim editor with a customized setup.";

  config = lib.mkIf config.modules.neovim.enable {

    programs.neovim = {

      enable = true;
      defaultEditor = true;
      viAlias = true;
      vimAlias = true;

      extraPackages = with pkgs; [

        # Search tools for telescope
        ripgrep
        fd

        # Treesitter CLI
        tree-sitter

        # LSPs
        nixd
        lua-language-server
        kdePackages.qtdeclarative
        rust-analyzer

      ];

      plugins = with pkgs.stable.vimPlugins; [

        # LSP config
        nvim-lspconfig

        # Treesitter and its parsers
        (nvim-treesitter.withPlugins ( plugins : with plugins; [
          
          # Programming languages
          nix
          lua
          qmljs
          rust

          # Other utilities
          markdown
          json
          csv

        ]))

        # Icons for other plugins
        nvim-web-devicons

        # Telescope
        telescope-nvim

        # Oil
        oil-nvim

        # Aesthetic plugins
        lualine-nvim
        nvim-colorizer-lua
        mini-base16

      ];

      # Include my non-nix managed neovim config
      initLua = ''require("init")'';

      # Prevent nixps from yelling at me
      withPython3 = false;
      withRuby = false;

    };

    # Symlink lua files to the neovim config
    home.file.".config/nvim/lua" = {
      source = ./lua;
      recursive = true;
      force = true;
    };
    home.file.".config/nvim/.luarc.json" = {
      source = ./.luarc.json;
      force = true;
    };

  };

}
