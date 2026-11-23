{ pkgs, ... }:

{
  programs.lazygit.enable = true;

  programs.git = {
    enable = true;
    package = pkgs.git;

    settings = {
      user = {
        name = "dnitnl";
        email = "DnItnl@proton.me";
      };

      init.defaultBranch = "main";
      pull.rebase = false;
    };
  };

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings."*".AddKeysToAgent = "yes";
  };
}
