{
  config,
  inputs,
  lib,
  pkgs,
  ...
}:

let
  configDir = "${config.xdg.configHome}/winapps";
  credentials = "${configDir}/credentials.env";
  sharedDir = "${config.xdg.dataHome}/winapps/shared";
  composeFormat = pkgs.formats.yaml { };
in
{
  home.packages = [
    inputs.winapps.packages.${pkgs.stdenv.hostPlatform.system}.winapps
    pkgs.freerdp
  ];

  # Алиас Fish win-on запускает Windows через docker compose up -d.
  # Алиас Fish win-off завершает Windows через docker compose stop.
  # stop ждёт штатного завершения до 120 секунд. Диск Windows остаётся в томе winapps_data.
  # Новые программы установи внутри Windows, затем обнови ярлыки в Linux:
  # winapps-setup --user --add-apps
  xdg.configFile."winapps/compose.yaml".source = composeFormat.generate "winapps-compose.yaml" {
    name = "winapps";
    volumes.data = { };
    services.windows = {
      container_name = "WinApps";
      image = "ghcr.io/dockur/windows:6.06";
      env_file = [ credentials ];
      environment = {
        VERSION = "11";
        CPU_CORES = "4";
        RAM_SIZE = "4G";
        DISK_SIZE = "64G";
      };
      devices = [
        "/dev/kvm"
        "/dev/net/tun"
      ];
      cap_add = [
        "NET_ADMIN"
        "NET_RAW"
      ];
      ports = [
        "127.0.0.1:8006:8006"
        "127.0.0.1:3389:3389/tcp"
        "127.0.0.1:3389:3389/udp"
      ];
      volumes = [
        "data:/storage"
        "${sharedDir}:/shared"
        "${inputs.winapps}/oem:/oem:ro"
      ];
      restart = "unless-stopped";
      stop_grace_period = "120s";
    };
  };

  xdg.configFile."winapps/winapps.conf".text = ''
    source ${lib.escapeShellArg credentials}
    RDP_USER="$USERNAME"
    RDP_PASS="$PASSWORD"
    unset USERNAME PASSWORD
    WAFLAVOR="docker"
    RDP_FLAGS="/cert:tofu"
  '';

  home.activation.initWinApps = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    run mkdir -p -- ${lib.escapeShellArg configDir} ${lib.escapeShellArg sharedDir}
    if [ ! -e ${lib.escapeShellArg credentials} ]; then
      run ${pkgs.bash}/bin/bash -c '
        set -eC
        umask 077
        password=$(${pkgs.openssl}/bin/openssl rand -hex 24)
        printf "USERNAME=WinApps\\nPASSWORD=%s\\n" "$password" > "$1"
      ' bash ${lib.escapeShellArg credentials}
    fi
  '';
}
