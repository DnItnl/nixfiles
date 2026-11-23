{ inputs, pkgs, ... }:

{
  home.packages = [
    inputs.spotifast.packages.${pkgs.stdenv.hostPlatform.system}.default
    pkgs.spotify
    pkgs.yt-dlp
  ];
}
