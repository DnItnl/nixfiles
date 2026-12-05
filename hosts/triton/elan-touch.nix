{ pkgs, ... }:

let
  fingerprintArgs = [
    "max-tries=1"
    "timeout=8"
  ];

  python = pkgs.python3.withPackages (ps: [
    ps.dbus-python
    ps.numpy
    ps.opencv4
    ps.pygobject3
    ps.pyusb
  ]);
  busName = "net.reactivated.Fprint";
  typelibPath = "${pkgs.glib.out}/lib/girepository-1.0";

  elanTouch = pkgs.stdenvNoCC.mkDerivation {
    pname = "elan-touch";
    version = "0.3.0";

    src = pkgs.fetchFromGitHub {
      owner = "mmhanda";
      repo = "elan-touch";
      rev = "caf1996cb80bc84a5f360f26f39615a7ffbb74ac";
      hash = "sha256-rBZ/aJAWSgEv4aE/ET664hU2BxuD7gPp0ABx48YPpVw=";
    };

    nativeBuildInputs = [ pkgs.makeWrapper ];
    dontBuild = true;

    postPatch = ''
      # Keep the hardware probe usable before the first calibration.
      sed -i '/^def cmd_status(/,/^def cmd_verify(/s/with Engine() as eng:/with Engine(raw=True) as eng:/' elantouch/cli.py

      # PAM is managed by NixOS. Drop the upstream Debian/Ubuntu helper.
      sed -i \
        -e '/^import shutil$/d' \
        -e '/^import subprocess$/d' \
        -e '/^# The fingerprint is wired/,/^def cmd_delete(/{ /^def cmd_delete(/!d; }' \
        -e '/^    p = sub.add_parser("pam"/,/^    p = sub.add_parser("delete")/{ /^    p = sub.add_parser("delete")/!d; }' \
        -e '/print("         sudo elan-touch pam on/d' \
        elantouch/cli.py

      substituteInPlace elantouch/cli.py \
        --replace-fail 'RESULT: PASS - to switch the fingerprint on:' 'RESULT: PASS' \
        --replace-fail 'elif not other:' 'elif len(own) < args.own or len(other) < args.other:' \
        --replace-fail 'RESULT: incomplete - part 2 was not done.' 'RESULT: incomplete - finish both parts of the test.'

      # VerifyStart already checks the claim for the desktop user and the root PAM helper.
      # Refresh templates on each claim to pick up changes made by the root CLI.
      substituteInPlace elantouch/daemon.py \
        --replace-fail 'self._polkit(sender, "net.reactivated.fprint.device.verify", go,'$'\n                     lambda: error(FprintError("PermissionDenied", "Not authorized")))' 'go()' \
        --replace-fail 'self._templates(user)                  # warm the cache while the client talks to the user' \
          'self.templates.clear()  # Reload CLI-managed templates on the next verification.'
    '';

    installPhase = ''
      runHook preInstall

      install -Dm644 -t "$out/lib/elan-touch/elantouch" \
        elantouch/{__init__,calibrate,cli,config,daemon,engine,match,sensor,store}.py
      makeWrapper ${python}/bin/python3 "$out/bin/elan-touch" \
        --set PYTHONPATH "$out/lib/elan-touch" \
        --run 'umask 077' \
        --add-flags '-s -P -m elantouch.cli'
      makeWrapper ${python}/bin/python3 "$out/libexec/elan-touch-daemon" \
        --set PYTHONPATH "$out/lib/elan-touch" \
        --set GI_TYPELIB_PATH '${typelibPath}' \
        --add-flags '-s -P -m elantouch.daemon'

      mkdir -p "$out/share/dbus-1/"{system-services,system.d}
      cat > "$out/share/dbus-1/system-services/${busName}.service" <<EOF
      [D-BUS Service]
      Name=${busName}
      Exec=$out/libexec/elan-touch-daemon
      User=root
      SystemdService=elan-touch.service
      EOF

      cat > "$out/share/dbus-1/system.d/${busName}.conf" <<'EOF'
      <!DOCTYPE busconfig PUBLIC "-//freedesktop//DTD D-BUS Bus Configuration 1.0//EN"
        "http://www.freedesktop.org/standards/dbus/1.0/busconfig.dtd">
      <busconfig>
        <policy user="root">
          <allow own="${busName}"/>
          <allow send_destination="${busName}" send_interface="${busName}.Manager" send_member="GetDevices"/>
          <allow send_destination="${busName}" send_interface="${busName}.Device" send_member="ListEnrolledFingers"/>
          <allow send_destination="${busName}" send_interface="${busName}.Device" send_member="Claim"/>
          <allow send_destination="${busName}" send_interface="${busName}.Device" send_member="VerifyStart"/>
          <allow send_destination="${busName}" send_interface="${busName}.Device" send_member="VerifyStop"/>
          <allow send_destination="${busName}" send_interface="${busName}.Device" send_member="Release"/>
          <allow send_destination="${busName}" send_interface="org.freedesktop.DBus.Properties" send_member="Get"/>
        </policy>
        <policy user="dnitnl">
          <allow send_destination="${busName}" send_interface="${busName}.Manager"/>
          <allow send_destination="${busName}" send_interface="${busName}.Device" send_member="Claim"/>
          <allow send_destination="${busName}" send_interface="${busName}.Device" send_member="VerifyStart"/>
          <allow send_destination="${busName}" send_interface="${busName}.Device" send_member="VerifyStop"/>
          <allow send_destination="${busName}" send_interface="${busName}.Device" send_member="Release"/>
          <allow send_destination="${busName}" send_interface="org.freedesktop.DBus.Properties" send_member="Get"/>
          <allow send_destination="${busName}" send_interface="org.freedesktop.DBus.Introspectable" send_member="Introspect"/>
        </policy>
      </busconfig>
      EOF

      runHook postInstall
    '';

    doInstallCheck = true;
    installCheckPhase = ''
      runHook preInstallCheck
      help="$("$out/bin/elan-touch" --help)"
      if [[ "$help" != 'usage: elan-touch '* || "$help" != *calibrate* ]]; then
        echo 'elan-touch did not print CLI usage' >&2
        exit 1
      fi
      PYTHONPATH="$out/lib/elan-touch" GI_TYPELIB_PATH='${typelibPath}' \
        ${python}/bin/python3 -s -P -c 'from elantouch.daemon import GLib; GLib.MainLoop()'
      runHook postInstallCheck
    '';

    meta = {
      description = "Touch fingerprint enrollment and verification for the ELAN 04f3:0c4f sensor";
      homepage = "https://github.com/mmhanda/elan-touch";
      license = pkgs.lib.licenses.lgpl21Plus;
      mainProgram = "elan-touch";
      platforms = pkgs.lib.platforms.linux;
    };
  };
in
{
  environment.systemPackages = [ elanTouch ];
  services.dbus.packages = [ elanTouch ];
  systemd.tmpfiles.rules = [ "d /var/lib/elan-touch 0700 root root -" ];

  security.pam.services.polkit-1 = {
    fprintAuth = true;
    rules.auth.fprintd.args = fingerprintArgs;
  };

  systemd.services.elan-touch = {
    description = "ELAN touch fingerprint verification";
    serviceConfig = {
      Type = "dbus";
      BusName = busName;
      ExecStart = "${elanTouch}/libexec/elan-touch-daemon";
      TimeoutStartSec = "5s";
      Restart = "on-failure";
      RestartSec = "2s";
      StateDirectory = "elan-touch";
      StateDirectoryMode = "0700";
      UMask = "0077";
      ProtectSystem = "strict";
      ProtectHome = true;
      PrivateTmp = true;
      NoNewPrivileges = true;
      DevicePolicy = "closed";
      DeviceAllow = [ "char-usb_device rw" ];
    };
  };
}
