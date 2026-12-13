{ pkgs, inputs, ... }:
{
  environment.systemPackages = with pkgs; [
    rocmPackages.rocminfo
    rocmPackages.rocm-smi
    rocmPackages.rocm-core
    lact
    btop-rocm
    rocmPackages.rccl
    alpaca
    opencode
  ];

  nixpkgs.config.rocmSupport = true;

  services.ollama = {
    enable = true;
    home = "/media/crucial/ollama-models";
    modelsDir = "/media/crucial/ollama-models";
    loadModels = [ "qwen4" ];
    environmentVariables = {
      OLLAMA_CONTEXT_LENGTH = "65536";
    };
    package = inputs.nixpkgs-ollama.legacyPackages.${pkgs.stdenv.hostPlatform.system}.ollama-vulkan;
  };

  systemd.services.ollama = {
    unitConfig.RequiresMountsFor = [ "/media/crucial/ollama-models" ];

    serviceConfig.ExecStartPre = [
      "+${pkgs.coreutils}/bin/install -d -o ollama -g ollama -m 0750 /media/crucial/ollama-models"
    ];
  };
}
