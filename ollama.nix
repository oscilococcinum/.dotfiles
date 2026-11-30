{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    rocmPackages.rocminfo
    rocmPackages.rocm-smi
    rocmPackages.rocm-core
    lact
    btop-rocm
    rocmPackages.rccl
    alpaca
  ];

  nixpkgs.config.rocmSupport = true;

  services.ollama = {
    enable = true;
    models = "~/.ollama-models";
    package = pkgs.ollama-rocm;
  };
}
