{ inputs, pkgs, ... }:

let
  p = import ../theme/palette.nix;
in
{
  home.packages = [ inputs.ai-usagebar.packages.${pkgs.stdenv.hostPlatform.system}.default ];

  programs.noctalia = {
    enable = true;

    customPalettes.NixDark.dark = {
      mPrimary = p.nixLightBlue;
      mOnPrimary = p.bg;
      mSecondary = p.nixBlue;
      mOnSecondary = "#ffffff";
      mTertiary = "#a9c7ec";
      mOnTertiary = p.bg;
      mError = "#e06c75";
      mOnError = p.bg;
      mSurface = p.bg;
      mOnSurface = p.fg;
      mSurfaceVariant = p.bgAlt;
      mOnSurfaceVariant = p.fgDim;
      mOutline = p.border;
      mShadow = "#0c0d0e";
      mHover = p.bgHover;
      mOnHover = "#ffffff";

      terminal = {
        background = p.bg;
        foreground = p.fg;
        cursor = p.nixLightBlue;
        cursorText = p.bg;
        selectionBg = p.nixBlue;
        selectionFg = "#ffffff";
        inherit (p.terminal) normal bright;
      };
    };

    settings = {
      plugins = {
        enabled = [
          "knyrps/nix-search"
          "mindnbytes/nix-status"
          "avivbintangaringga/nix-monitor"
        ];
        auto_update = "all";
      };

      shell = {
        setup_wizard_enabled = false;
        time_format = "{:%H:%M}";
        settings_show_advanced = true;
        clipboard_enabled = true;
        clipboard_history_max_entries = 100;
        clipboard_confirm_clear_history = true;
        font_family = "FiraCode Nerd Font";
      };

      theme = {
        mode = "dark";
        source = "custom";
        custom_palette = "NixDark";
        pure_black_dark = false;
      };

      bar = {
        order = [ "main" ];
        main = {
          position = "top";
          thickness = 28;
          padding = 8;
          widget_spacing = 8;
          scale = 0.95;
          font_weight = 500;
          background_opacity = 0.95;
          shadow = false;
          hover_highlight = true;
          margin_ends = 0;
          margin_edge = 0;
          radius = 0;
          capsule = false;
          capsule_fill = "surface_container";
          capsule_border = "outline_variant";
          capsule_opacity = 0.9;
          start = [ "workspaces" ];
          center = [ "clock" ];
          end = [
            "tray"
            "volume"
            "network"
            "battery"
            "control-center"
          ];
        };
      };
    };
  };
}
