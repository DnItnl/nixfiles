{ inputs, ... }:

{
  imports = [
    ./yazi.nix
    ./git.nix
    ./dev.nix
    ./editors.nix
    ./btop.nix
    ./cli.nix
    inputs.luciole.homeModules.default
  ];

  programs.luciole.enable = true;
}
