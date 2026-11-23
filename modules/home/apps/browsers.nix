{ inputs, ... }:

{
  imports = [ inputs.zen-browser.homeModules.beta ];

  programs.firefox.enable = true;

  programs.zen-browser = {
    enable = true;
    setAsDefaultBrowser = true;
  };
}
