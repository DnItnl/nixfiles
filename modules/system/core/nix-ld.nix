{ pkgs, ... }:

{
  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      alsa-lib
      libpulseaudio
      pipewire
      dbus
      openssl
      stdenv.cc.cc.lib
    ];
  };
}
