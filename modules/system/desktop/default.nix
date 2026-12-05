{
  imports = [
    ./display-manager.nix
    ./fonts.nix
    ./niri.nix
    ./noctalia.nix
    ./polkit.nix
    ./portals.nix
  ];

  services.flatpak.enable = true;
}
