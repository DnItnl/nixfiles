{ pkgs, ... }:

{
  boot.supportedFilesystems = [
    "ntfs"
    "exfat"
  ];
  services.udisks2.enable = true;
  services.gvfs.enable = true;

  environment.systemPackages = with pkgs; [
    exfatprogs
    dosfstools
    ntfs3g
  ];
}
