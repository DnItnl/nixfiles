{
  imports = [
    ./happ.nix
    ./openvpn.nix
  ];

  networking.networkmanager.enable = true;

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };
}
