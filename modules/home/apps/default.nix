{ pkgs, ... }:

{
  imports = [
    ./browsers.nix
    ./vesktop.nix
    ./media.nix
    ./winapps.nix
  ];

  home.packages = with pkgs; [
    telegram-desktop
    libreoffice
    obsidian
    qbittorrent
  ];
}
