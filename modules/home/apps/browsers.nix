{ inputs, pkgs, ... }:

{
  imports = [ inputs.zen-browser.homeModules.beta ];

  programs.firefox.enable = true;
  home.packages = [ pkgs.tor-browser ];

  programs.zen-browser = {
    enable = true;
    setAsDefaultBrowser = true;
  };
}
