{
  lib,
  rustPlatform,
  pkg-config,
  cmake,
  perl,
  python3,
  makeWrapper,
  openssl,
  fontconfig,
  freetype,
  libxkbcommon,
  libxcb,
  wayland,
  vulkan-loader,
  libGL,
  glib,
  libseccomp,
  bubblewrap,
  xdg-utils,
  poppler,
  gst_all_1,
  src,
}:

rustPlatform.buildRustPackage rec {
  pname = "oxyde-fm";
  version = "2.2.3";

  inherit src;

  cargoLock = {
    lockFile = "${src}/Cargo.lock";

    outputHashes = {
      "collections-0.1.0" = "sha256-RQttvkWuyWnPHsZ3FWzffklbUFjgALMYt7Kh9+N7tLE=";
      "wasm_thread-0.3.3" = "sha256-+lRLCIk0S6Y5ORYjDKsYYHia2FtoSoh+rWkQh7mnPBE=";
      "xim-ctext-0.3.0" = "sha256-pRT4Sz1JU9ros47/7pmIW9kosWOGMOItcnNd+VrvnpE=";
      "zed-font-kit-0.14.1-zed" = "sha256-KXygi0olNQi5yM8eaJVykNDtbPMDjT+cWPBF8UrtXR4=";
      "zed-scap-0.0.8-zed" = "sha256-BihiQHlal/eRsktyf0GI3aSWsUCW7WcICMsC2Xvb7kw=";
    };
  };

  nativeBuildInputs = [
    pkg-config
    cmake
    perl
    python3
    makeWrapper
  ];

  buildInputs = [
    openssl
    fontconfig
    freetype
    libxkbcommon
    libxcb
    wayland
    vulkan-loader
    libGL
    glib
    libseccomp
  ];

  buildPhase = ''
    runHook preBuild
    cargo build --release --offline --frozen --bins
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin
    mkdir -p $out/share/applications
    mkdir -p $out/share/metainfo

    install -Dm755 target/release/oxyde \
      $out/bin/oxyde

    install -Dm755 target/release/oxyde-archive-list-worker \
      $out/bin/oxyde-archive-list-worker

    install -Dm755 target/release/oxyde-archive-io-worker \
      $out/bin/oxyde-archive-io-worker

    install -Dm644 \
      packaging/linux/io.github.Carlton2001.Oxyde.desktop \
      $out/share/applications/io.github.Carlton2001.Oxyde.desktop

    install -Dm644 \
      packaging/linux/io.github.Carlton2001.Oxyde.metainfo.xml \
      $out/share/metainfo/io.github.Carlton2001.Oxyde.metainfo.xml

    runHook postInstall
  '';

  postFixup = ''
    wrapProgram $out/bin/oxyde \
      --prefix PATH : ${
        lib.makeBinPath [
          bubblewrap
          xdg-utils
        ]
      } \
      --prefix LD_LIBRARY_PATH : ${
        lib.makeLibraryPath [
          wayland
          libxkbcommon
          vulkan-loader
          libGL
          glib
          libseccomp
          poppler
          gst_all_1.gstreamer
          gst_all_1.gst-plugins-base
          gst_all_1.gst-plugins-good
        ]
      }
  '';

  meta = {
    description = "Modern and fast file manager";
    homepage = "https://github.com/Carlton2001/Oxyde_FM";
    license = lib.licenses.gpl3Only;
    platforms = [ "x86_64-linux" ];
    mainProgram = "oxyde";
  };
  doCheck = false;

}
