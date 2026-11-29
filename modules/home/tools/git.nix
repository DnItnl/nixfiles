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
    # Рабочий профиль для всех репозиториев внутри ~/Projects/kaz.one/
    includes = [
      {
        condition = "gitdir:~/Projects/kaz.one/";
        contents = {
          user = {
            name = "Daniil Fedorenko";
            email = "dfedorenko@kaz.one";
          };
        };
      }
    ];
  };

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings."*".AddKeysToAgent = "yes";
  };
}
