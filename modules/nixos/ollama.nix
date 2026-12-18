{ lib, config, pkgs, ... }: {

  options.modules.ollama.enable = lib.mkEnableOption "ollama inference of various ~8B parameter models with CUDA.";

  config = lib.mkIf config.modules.ollama.enable {
    services.ollama = {
      enable = true;
      package = pkgs.ollama-cuda;
      syncModels = true;
      loadModels = [
        "deepseek-r1:8b"
        "huihui_ai/qwen3-vl-abliterated:8b-instruct"
      ];
    };
  };

}
