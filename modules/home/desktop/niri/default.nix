{ pkgs, ... }:

let
  p = import ../../theme/palette.nix;
in
{
  imports = [
    ./binds.nix
    ./window-binds.nix
  ];

  home.pointerCursor = {
    enable = true;
    name = "Bibata-Modern-Classic";
    package = pkgs.bibata-cursors;
    size = 24;
    gtk.enable = true;
  };

  programs.niri.settings = {
    prefer-no-csd = true;

    input.keyboard = {
      xkb = {
        layout = "us,ru";
        options = "grp:caps_toggle";
      };
      repeat-delay = 600;
      repeat-rate = 30;
      track-layout = "global";
    };

    input.touchpad = {
      tap = true;
      natural-scroll = true;
      dwt = true;
    };

    layout = {
      gaps = 6;
      center-focused-column = "never";

      preset-column-widths = [
        { proportion = 0.33333; }
        { proportion = 0.5; }
        { proportion = 0.66667; }
        { proportion = 1.0; }
      ];
      default-column-width.proportion = 0.5;

      preset-window-heights = [
        { proportion = 0.33333; }
        { proportion = 0.5; }
        { proportion = 0.66667; }
        { proportion = 1.0; }
      ];

      focus-ring = {
        enable = true;
        width = 2;
        active.color = p.nixLightBlue;
        inactive.color = p.border;
      };
      border.enable = false;
    };

    window-rules = [
      {
        opacity = 1.0;
        draw-border-with-background = false;
        geometry-corner-radius = {
          top-left = 8.0;
          top-right = 8.0;
          bottom-left = 8.0;
          bottom-right = 8.0;
        };
        clip-to-geometry = true;
      }
      {
        matches = [ { app-id = "^dev\\.noctalia\\.Noctalia\\.Settings$"; } ];
        open-floating = true;
        default-column-width.fixed = 1080;
        default-window-height.fixed = 920;
      }
      {
        matches = [
          {
            app-id = "steam";
            title = "^notificationtoasts_.*_desktop$";
          }
        ];
        open-focused = false;
        default-floating-position = {
          relative-to = "bottom-right";
          x = 10;
          y = 10;
        };
      }
    ];

    debug.honor-xdg-activation-with-invalid-serial = [ ];
  };
}
