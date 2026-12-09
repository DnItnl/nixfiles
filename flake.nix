{
  description = "NixOS with niri and Noctalia (Triton host)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nvf = {
      url = "github:NotAShelf/nvf";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Без follows: niri-flake собирает niri со своим nixpkgs и держит бинарный кэш
    niri.url = "github:sodiboo/niri-flake";

    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    ai-usagebar = {
      url = "github:akitaonrails/ai-usagebar";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    happ-nixos = {
      url = "github:MrShitFox/happ-nixos";
      flake = false;
    };

    luciole = {
      url = "github:noctalia-dev/luciole/v1.0.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    winapps = {
      url = "github:winapps-org/winapps";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };

    spotifast = {
      url = "github:crmne/spotifast";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    aagl = {
      url = "github:ezKEa/aagl-gtk-on-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      nixpkgs,
      home-manager,
      niri,
      noctalia,
      ...
    }:
    {
      nixosConfigurations.triton = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = [
          niri.nixosModules.niri
          noctalia.nixosModules.default
          home-manager.nixosModules.home-manager
          ./hosts/triton
        ];
      };
    };
}
