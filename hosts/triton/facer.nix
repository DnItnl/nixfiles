{ config, pkgs, ... }:

let
  kernel = config.boot.kernelPackages.kernel;

  facer = pkgs.stdenv.mkDerivation {
    pname = "facer";
    version = "unstable-e97bb63";

    src = pkgs.fetchFromGitHub {
      owner = "JafarAkhondali";
      repo = "acer-predator-turbo-and-rgb-keyboard-linux-module";
      rev = "e97bb6354e4366c0d97121bedec19d536323108d";
      hash = "sha256-ngh8mgeXSYY7sknnZcJmUCNeZPR15EbpbzDEJUsSCZ0=";
    };

    nativeBuildInputs = kernel.moduleBuildDependencies;

    postPatch = ''
      # The PT314-51s firmware reports RPM without enabling PredatorSense v4.
      substituteInPlace src/facer.c \
        --replace-fail $'\tu8 rgb_ec_enable;' $'\tu8 rgb_ec_enable;\n\tbool fan_rpm;' \
        --replace-fail $'quirk_acer_predator_pt314_51s = {\n\t.rgb_ec_enable = 1,' \
          $'quirk_acer_predator_pt314_51s = {\n\t.rgb_ec_enable = 1,\n\t.fan_rpm = true,' \
        --replace-fail $'\tif (quirks->predator_v4)\n\t\tinterface->capability |= ACER_CAP_PLATFORM_PROFILE |' \
          $'\tif (quirks->fan_rpm)\n\t\tinterface->capability |= ACER_CAP_FAN_SPEED_READ;\n\n\tif (quirks->predator_v4)\n\t\tinterface->capability |= ACER_CAP_PLATFORM_PROFILE |' \
        --replace-fail $'static int acer_get_fan_speed(int fan)\n{\n\tif (quirks->predator_v4) {' \
          $'static int acer_get_fan_speed(int fan)\n{\n\tif (quirks->predator_v4 || quirks->fan_rpm) {' \
        --replace-fail $'\t\tif (ACPI_FAILURE(status))\n\t\t\treturn -EIO;\n\n\t\treturn FIELD_GET(ACER_PREDATOR_V4_FAN_SPEED_READ_BIT_MASK, fanspeed);' \
          $'\t\tif (ACPI_FAILURE(status) ||\n\t\t    FIELD_GET(ACER_PREDATOR_V4_RETURN_STATUS_BIT_MASK, fanspeed))\n\t\t\treturn -EIO;\n\n\t\treturn FIELD_GET(ACER_PREDATOR_V4_FAN_SPEED_READ_BIT_MASK, fanspeed);'
    '';

    makeFlags = kernel.commonMakeFlags ++ [
      "-C"
      "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
      "INSTALL_MOD_PATH=${placeholder "out"}"
      "INSTALL_MOD_DIR=extra"
      "DEPMOD=true"
    ];

    buildTargets = [ "modules" ];
    installTargets = [ "modules_install" ];

    preBuild = ''
      makeFlagsArray+=("M=$PWD")
    '';
  };

  keyboardColor = pkgs.writeShellScriptBin "kbd-color" ''
    color=''${1#\#}
    if [[ $# != 1 || ! $color =~ ^[0-9a-fA-F]{6}$ ]]; then
      echo 'Usage: kbd-color RRGGBB' >&2
      exit 2
    fi

    for zone in 1 2 3 4; do
      ${pkgs.python3}/bin/python3 ${facer.src}/facer_rgb.py \
        -m 0 -z "$zone" -b 100 \
        -cR "$((16#''${color:0:2}))" \
        -cG "$((16#''${color:2:2}))" \
        -cB "$((16#''${color:4:2}))" || exit
    done
  '';
in
{
  boot.extraModulePackages = [ facer ];
  boot.kernelModules = [ "facer" ];
  boot.blacklistedKernelModules = [ "acer_wmi" ];

  # The firmware already changes the keyboard backlight on Fn+F4.
  services.udev.extraHwdb = ''
    evdev:atkbd:dmi:*:svnAcer:pnPredatorPT314-51s:*
     KEYBOARD_KEY_ef=kbdillumtoggle
  '';

  environment.systemPackages = [ pkgs.python3 ];
  programs.fish.shellAliases.kbd-color = "sudo ${keyboardColor}/bin/kbd-color";
}
