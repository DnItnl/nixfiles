{ options, pkgs, ... }:

{
  programs.niri = {
    enable = true;
    package = options.programs.niri.package.default.overrideAttrs (old: {
      patches = (old.patches or [ ]) ++ [ ./niri-overview-vim-keys.patch ];
    });
  };

  environment.sessionVariables.NIXOS_OZONE_WL = "1";
  environment.sessionVariables.QT_QPA_PLATFORMTHEME = "xdgdesktopportal";
  environment.pathsToLink = [
    "/share/xdg-desktop-portal"
    "/share/applications"
  ];

  environment.systemPackages = with pkgs; [
    xwayland-satellite
    wl-clipboard
    brightnessctl
    playerctl
    grim
    slurp
  ];
}
