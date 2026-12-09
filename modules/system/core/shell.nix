{ config, pkgs, ... }:

let
  flakePath = "path:$HOME/nixos";
  hostFlake = "${flakePath}#${config.networking.hostName}";
in
{
  environment.variables.EDITOR = "micro";

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  programs.fish = {
    enable = true;
    package = pkgs.fish;
    shellAliases = {
      nrs = "sudo nixos-rebuild switch --flake \"${hostFlake}\"";
      nrt = "sudo nixos-rebuild test --flake \"${hostFlake}\"";
      nrb = "nixos-rebuild build --flake \"${hostFlake}\"";
      nup = "nix flake update --flake \"${flakePath}\"";
      ngc = "sudo nix-collect-garbage -d";
      win-on = ''docker compose -f "$HOME/.config/winapps/compose.yaml" up -d'';
      win-off = ''docker compose -f "$HOME/.config/winapps/compose.yaml" stop'';
    };
  };
}
