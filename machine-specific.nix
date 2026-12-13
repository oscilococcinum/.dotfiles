{ ... }:
{
  networking.hostName = "oscilo-pc";

  boot.supportedFilesystems = [ "ntfs" ];

  fileSystems."/media/crucial" = {
    device = "/dev/sda1";
    fsType = "ext4";
  };

  #boot.extraModulePackages = [
  #config.boot.kernelPackages.rtl8812au
  #];
}
