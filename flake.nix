{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-ollama.url = "github:NixOS/nixpkgs/d3d550465a802ddf2b705591c5bbf4d291dbaee3";
    nixvim-module.url = "github:oscilococcinum/nixvim";
    freecad-nix.url = "github:oscilococcinum/freecad-nix";
    zen-browser-nix.url = "github:oscilococcinum/zen-browser-nix";
    solidcraft-nix.url = "github:oscilococcinum/solidcraft-nix";
    fieldcraft-nix.url = "github:oscilococcinum/fieldcraft-nix";
    openhantek-nix.url = "github:oscilococcinum/openhantek6022-nix";
  };

  outputs =
    {
      self,
      nixpkgs,
      nixvim-module,
      ...
    }@inputs:
    {
      nixosConfigurations = {
        oscilo-pc = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = { inherit inputs; };
          modules = [
            nixvim-module.nixosModules.default
            ./devices.nix
            ./global-pkgs.nix
            ./other.nix
            ./users.nix
            ./machine-specific.nix
            ./ollama.nix
            ./gpu.nix
          ];
        };
        oscilo-envy = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = { inherit inputs; };
          modules = [
            nixvim-module.nixosModules.default
            ./devices.nix
            ./global-pkgs.nix
            ./other.nix
            ./users.nix
            ./machine-specific.nix
            ./battery.nix
            #./virtualbox.nix
          ];
        };
      };
    };
}
