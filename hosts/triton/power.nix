{
  boot.resumeDevice = "/dev/disk/by-uuid/6ba1a1d5-bba5-4be0-bc74-460ab1cce6ff";

  services.logind.settings.Login = {
    HandleLidSwitch = "ignore";
    HandleLidSwitchExternalPower = "ignore";
    HandleLidSwitchDocked = "ignore";
    HandlePowerKey = "hibernate";
    HandlePowerKeyLongPress = "poweroff";
  };
}
