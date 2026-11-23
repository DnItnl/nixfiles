{ pkgs, lib, ... }:

let
  terminal = "${pkgs.kitty}/bin/kitty";
  yazi = lib.getExe pkgs.yazi;

  yaziDeps = with pkgs; [
    ffmpegthumbnailer
    poppler
    fd
    ripgrep
    fzf
    zoxide
    jq
    file
    unar
    p7zip
    imagemagick
    resvg
  ];

  yaziOpener = pkgs.writeShellScriptBin "yazi-opener" ''
    set -eu
    target="''${1:?Missing target}"

    if [ -d "$target" ]; then
      exec ${terminal} --title "Yazi: $target" ${yazi} "$target"
    fi

    exec ${pkgs.xdg-utils}/bin/xdg-open "$target"
  '';

  termFileChooser = pkgs.writeShellScript "yazi-file-chooser" ''
    set -eu
    export PATH=${lib.makeBinPath yaziDeps}:$PATH

    # These positional arguments are part of the portal chooser's command interface.
    directory="$2"
    path="$4"
    out="$5"

    if [ "''${6:-0}" -ge 4 ]; then
      set -x
    fi

    args=(--chooser-file="$out")
    if [ "$directory" = "1" ]; then
      args+=(--cwd-file="$out.1")
    fi

    rc=0
    ${terminal} --class termfilechooser ${yazi} "''${args[@]}" -- "$path" || rc=$?

    if [ "$directory" = "1" ]; then
      if [ ! -s "$out" ] && [ -s "$out.1" ]; then
        cat -- "$out.1" > "$out"
      fi
      rm -f -- "$out.1"
    fi

    exit "$rc"
  '';
in
{
  programs.yazi = {
    enable = true;
    enableZshIntegration = true;
    plugins = {
      inherit (pkgs.yaziPlugins) mount;
    };

    keymap.mgr.prepend_keymap = [
      {
        on = [
          "g"
          "d"
        ];
        run = "shell 'lsblk -o NAME,LABEL,SIZE,FSTYPE,FSUSED,FSAVAIL,MOUNTPOINTS; echo; df -h .; echo; read _' --block --confirm";
        desc = "Display disk usage and mount points";
      }
    ];
  };

  home.packages =
    yaziDeps
    ++ [ yaziOpener ]
    ++ (with pkgs; [
      imv
      mpv
      util-linux
      udisks2
    ]);

  xdg.desktopEntries.yazi = {
    name = "Yazi";
    comment = "Open directories in Yazi";
    exec = "${yaziOpener}/bin/yazi-opener %f";
    terminal = false;
    categories = [
      "System"
      "FileManager"
    ];
    mimeType = [ "inode/directory" ];
  };

  xdg.configFile."xdg-desktop-portal-termfilechooser/config".text = ''
    [filechooser]
    cmd=${termFileChooser}
    default_dir=$HOME
  '';
}
