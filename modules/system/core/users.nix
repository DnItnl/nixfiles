{ pkgs, ... }:

{
  users.users.dnitnl = {
    isNormalUser = true;
    description = "Danya";
    extraGroups = [
      "input"
      "networkmanager"
      "wheel"
      # Docker access is effectively root access on this machine.
      "docker"
      "libvirtd"
      "kvm"
    ];
    shell = pkgs.fish;
  };
}
