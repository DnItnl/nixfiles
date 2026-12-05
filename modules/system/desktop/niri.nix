{
  pkgs,
  inputs,
  lib,
  ...
}:

{
  nixpkgs.overlays = [
    inputs.niri.overlays.niri
  ]
  ++ lib.optionals (lib.versionAtLeast lib.trivial.release "26.11") [
    (final: _prev: {
      inherit (inputs.niri.inputs.nixpkgs-stable.legacyPackages.${final.stdenv.hostPlatform.system})
        libdisplay-info_0_2
        ;
    })
  ];

  programs.niri = {
    enable = true;
    package = pkgs.niri-unstable.overrideAttrs (old: {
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
