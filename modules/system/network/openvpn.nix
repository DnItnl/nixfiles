{
  services.openvpn.servers.protonvpn = {
    autoStart = false;
    updateResolvConf = true;
    config = ''
      config /var/lib/openvpn/protonvpn/client.ovpn
      auth-nocache
    '';
    authUserPass = "/var/lib/openvpn/protonvpn/auth";
  };
}
