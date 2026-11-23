{ lib, ... }:

let
  imageTypes = [
    "image/png"
    "image/jpeg"
    "image/gif"
    "image/webp"
    "image/bmp"
    "image/avif"
    "image/svg+xml"
  ];

  videoTypes = [
    "video/mp4"
    "video/x-matroska"
    "video/webm"
    "video/quicktime"
    "video/x-msvideo"
  ];
in
{
  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "inode/directory" = [ "io.github.Carlton2001.Oxyde.desktop" ];
      "application/x-bittorrent" = [ "org.qbittorrent.qBittorrent.desktop" ];
      "x-scheme-handler/magnet" = [ "org.qbittorrent.qBittorrent.desktop" ];
    }
    // lib.genAttrs imageTypes (_: [ "imv.desktop" ])
    // lib.genAttrs videoTypes (_: [ "mpv.desktop" ]);
  };
}
