{ pkgs, ... }:

{
  services.printing.enable = true;
  services.usbmuxd.enable = true;

  environment.systemPackages = with pkgs; [
    libimobiledevice
    ifuse
  ];
}
