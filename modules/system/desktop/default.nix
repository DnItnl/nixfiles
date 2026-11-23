{
  imports = [
    ./display-manager.nix
    ./fonts.nix
    ./niri.nix
    ./noctalia.nix
    ./portals.nix
  ];

  services.flatpak.enable = true;
}
