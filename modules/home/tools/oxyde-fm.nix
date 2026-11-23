{ pkgs, inputs, ... }:

{
  home.packages = [
    (pkgs.callPackage ../../../pkgs/oxyde-fm.nix {
      src = inputs.oxyde-fm;
    })
  ];
}
