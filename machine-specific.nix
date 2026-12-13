{ pkgs, inputs, ... }:
{
  networking.hostName = "oscilo-envy";

  hardware.bluetooth.enable = true; # enables support for Bluetooth
  hardware.bluetooth.powerOnBoot = true; # powers up the default Bluetooth controller on boot

  environment.systemPackages = with pkgs; [
    inputs.openhantek-nix.packages.${system}.opemhantek6022
    bluetuith
  ];

  services.udev.packages = with pkgs; [
    inputs.openhantek-nix.packages.${system}.opemhantek6022
  ];
}
