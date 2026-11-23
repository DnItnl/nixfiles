{ inputs, ... }:

{
  imports = [ inputs.aagl.nixosModules.default ];

  nix.settings = inputs.aagl.nixConfig;
  aagl.enableNixpkgsReleaseBranchCheck = false;
  programs.anime-game-launcher.enable = true;
}
