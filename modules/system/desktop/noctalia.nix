{
  programs.noctalia = {
    enable = true;
    systemd.enable = true;
    systemd.target = "niri.service";
    recommendedServices.enable = true;
  };
  systemd.tmpfiles.settings."10-noctalia-chromium" = {
    "/etc/chromium/policies/managed/noctalia-color.json".f = {
      user = "dnitnl";
      group = "users";
      mode = "0644";
      argument = "{}";
    };
  };
  programs.dconf.enable = true;
}
