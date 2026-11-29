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

    makeFlags = kernel.commonMakeFlags ++ [
      "-C"
      "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
      "modules"
    ];

    preBuild = ''
      makeFlagsArray+=("M=$PWD")
    '';

    installPhase = ''
      runHook preInstall
      install -Dm644 src/facer.ko "$out/lib/modules/${kernel.modDirVersion}/extra/facer.ko"
      runHook postInstall
    '';
  };
in
{
  boot.extraModulePackages = [ facer ];
  boot.kernelModules = [ "facer" ];
  boot.blacklistedKernelModules = [ "acer_wmi" ];

  environment.systemPackages = [ pkgs.python3 ];
}
