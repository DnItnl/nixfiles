{ lib, pkgs, ... }:

let
  p = import ../theme/palette.nix;

  ansi = [
    "black"
    "red"
    "green"
    "yellow"
    "blue"
    "magenta"
    "cyan"
    "white"
  ];

  ansiColors = lib.listToAttrs (
    lib.imap0 (i: n: lib.nameValuePair "color${toString i}" p.terminal.normal.${n}) ansi
    ++ lib.imap0 (i: n: lib.nameValuePair "color${toString (i + 8)}" p.terminal.bright.${n}) ansi
  );
in
{
  programs.kitty = {
    enable = true;

    font = {
      name = "FiraCode Nerd Font";
      package = pkgs.nerd-fonts.fira-code;
      size = 10;
    };

    settings = {
      confirm_os_window_close = 0;
      enable_audio_bell = false;
      cursor_shape = "block";
      window_padding_width = 8;

      background = p.bg;
      foreground = p.fg;
      cursor = p.nixLightBlue;
      cursor_text_color = p.bg;
      selection_background = p.nixBlue;
      selection_foreground = "#ffffff";
    }
    // ansiColors;
  };
}
