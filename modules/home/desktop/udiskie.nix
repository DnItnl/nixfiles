{ pkgs, ... }:

{
  services.udiskie = {
    enable = true;
    automount = true;
    notify = true;
    tray = "never";
    settings.program_options.file_manager = "${pkgs.xdg-utils}/bin/xdg-open";
  };
}
