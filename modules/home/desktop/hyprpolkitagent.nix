{ lib, ... }:

let
  palette = import ../theme/palette.nix;
  rgba = color: "rgba(${lib.removePrefix "#" color}ff)";
in
{
  xdg.configFile."hypr/hyprtoolkit.conf".text = ''
    background = ${rgba palette.bg}
    base = ${rgba palette.bg}
    text = ${rgba palette.fg}
    alternate_base = ${rgba palette.bgAlt}
    bright_text = ${rgba palette.terminal.bright.white}
    accent = ${rgba palette.nixLightBlue}
    accent_secondary = ${rgba palette.nixBlue}
    font_family = FiraCode Nerd Font
    font_family_monospace = FiraCode Nerd Font
  '';
}
