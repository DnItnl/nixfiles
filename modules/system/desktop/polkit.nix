{ lib, pkgs, ... }:

{
  security.polkit.enable = true;

  systemd.packages = [ pkgs.hyprpolkitagent ];
  systemd.user.services.niri-flake-polkit = {
    enable = false;
    wantedBy = lib.mkForce [ ];
  };
  systemd.user.services.hyprpolkitagent = {
    wantedBy = [ "niri.service" ];
    conflicts = [ "niri-flake-polkit.service" ];
    after = [ "niri-flake-polkit.service" ];
  };
}
