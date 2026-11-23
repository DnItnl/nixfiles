{ pkgs, ... }:

{
  networking.networkmanager.plugins = [ pkgs.networkmanager-openvpn ];

  environment.systemPackages = with pkgs; [
    openvpn
  ];
}
