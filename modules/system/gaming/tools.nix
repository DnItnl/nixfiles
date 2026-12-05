{ pkgs, ... }:

{
  programs.gamemode.enable = true;

  environment.systemPackages = with pkgs; [
    mangohud
    vulkan-tools
    mesa-demos
    wineWow64Packages.stable
  ];
}
