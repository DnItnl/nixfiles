{ pkgs, ... }:

let
  palette = (import ../../home/theme/palette.nix).noctalia;
in
{
  services.displayManager.noctalia-greeter = {
    enable = true;
    settings = {
      session.default = "Niri";
      output.scale = 1.0;
      appearance = {
        scheme = "Synced";
        hide_logo = true;
        theme_mode = "dark";
        font_family = "FiraCode Nerd Font";
        palette = {
          primary = palette.mPrimary;
          on_primary = palette.mOnPrimary;
          secondary = palette.mSecondary;
          on_secondary = palette.mOnSecondary;
          tertiary = palette.mTertiary;
          on_tertiary = palette.mOnTertiary;
          error = palette.mError;
          on_error = palette.mOnError;
          surface = palette.mSurface;
          on_surface = palette.mOnSurface;
          surface_variant = palette.mSurfaceVariant;
          on_surface_variant = palette.mOnSurfaceVariant;
          outline = palette.mOutline;
          shadow = palette.mShadow;
          hover = palette.mHover;
          on_hover = palette.mOnHover;
        };
      };
      keyboard = {
        layout = "us,ru";
        options = "grp:caps_toggle";
      };
    };
  };

  environment.pathsToLink = [ "/share/wayland-sessions" ];
  fonts.packages = [ pkgs.nerd-fonts.fira-code ];

  console.colors = [
    "1c1d20"
    "e06c75"
    "98c379"
    "e5c07b"
    "5277c3"
    "b48ead"
    "7ebae4"
    "7d828a"
    "3b3e44"
    "ef7e87"
    "a9d48a"
    "f0cd8c"
    "6f95e0"
    "c79fc0"
    "9fd0f0"
    "d6d8dc"
  ];
}
