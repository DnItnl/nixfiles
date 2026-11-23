{ inputs, ... }:

{
  imports = [ inputs.nvf.homeModules.default ];

  programs.nvf = {
    enable = true;
    settings.imports = [
      ./ide.nix
      ./languages.nix
    ];
  };
}
