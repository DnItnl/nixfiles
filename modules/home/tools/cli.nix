{ pkgs, ... }:

{
  home.packages = with pkgs; [
    fastfetch
    nix-search-tv
    fzf
    xdg-utils
    pciutils
    tree
    zip
    unzip
    evtest
  ];
}
