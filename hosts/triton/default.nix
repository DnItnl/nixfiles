{ inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./elan-touch.nix
    ./facer.nix
    ./nvidia.nix
    ./power.nix
    ../../modules/system
    ../../modules/system/gaming
  ];

  networking.hostName = "triton";
  system.stateVersion = "26.05";

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = { inherit inputs; };

    users.dnitnl = {
      imports = [
        inputs.noctalia.homeModules.default
        ./displays.nix
        ../../modules/home
        ../../modules/home/gaming.nix
      ];

      home.stateVersion = "26.05";
    };
  };
}
