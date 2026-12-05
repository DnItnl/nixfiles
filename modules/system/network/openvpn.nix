{ pkgs, ... }:

{
  services.openvpn = {
    package = pkgs.openvpn.overrideAttrs (
      finalAttrs: oldAttrs: {
        version = "2.6.12";
        src = pkgs.fetchurl {
          url = "https://swupdate.openvpn.org/community/releases/openvpn-${finalAttrs.version}.tar.gz";
          hash = "sha256-HGEP3etobjTxNnw0fgJ+QY4HUjoQ9NjOSiwq8vYaGSk=";
        };
        patches = (oldAttrs.patches or [ ]) ++ [
          # Backport the DCO header fix for Linux 6.16 and newer.
          (pkgs.fetchurl {
            name = "openvpn-2.6-dco-headers.patch";
            url = "https://github.com/OpenVPN/openvpn/commit/1fbbe91d292fb925f5af73b512d7d1c83abfe714.patch";
            hash = "sha256-ARheawCnR1YQ2gAhFRc38RN9xmByotDxe94klAqadn4=";
          })
        ];
      }
    );

    servers.workvpn = {
      autoStart = true;
      config = ''
        cd /var/lib/openvpn/workvpn
        config /var/lib/openvpn/workvpn/client.ovpn
      '';
    };

    servers.protonvpn = {
      autoStart = false;
      updateResolvConf = true;
      config = ''
        config /var/lib/openvpn/protonvpn/client.ovpn
        auth-nocache
      '';
      authUserPass = "/var/lib/openvpn/protonvpn/auth";
    };
  };
}
