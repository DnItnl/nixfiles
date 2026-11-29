{ pkgs, ... }:

{
  services.printing.enable = true;
  services.usbmuxd.enable = true;
  # services.fprintd.enable = true;
  # systemd.services.fprintd.environment.G_MESSAGES_DEBUG = "all";

  environment.systemPackages = with pkgs; [
    libimobiledevice
    ifuse
  ];
}
