let
  nixBlue = "#5277C3";
  nixLightBlue = "#7EBAE4";

  bg = "#1c1d20";
  fg = "#d6d8dc";
in
rec {
  inherit
    nixBlue
    nixLightBlue
    bg
    fg
    ;

  bgAlt = "#25272b";
  bgHover = "#33363b";
  border = "#3b3e44";
  fgDim = "#a3a7ae";

  noctalia = {
    mPrimary = nixLightBlue;
    mOnPrimary = bg;
    mSecondary = nixBlue;
    mOnSecondary = "#ffffff";
    mTertiary = "#a9c7ec";
    mOnTertiary = bg;
    mError = "#e06c75";
    mOnError = bg;
    mSurface = bg;
    mOnSurface = fg;
    mSurfaceVariant = bgAlt;
    mOnSurfaceVariant = fgDim;
    mOutline = border;
    mShadow = "#0c0d0e";
    mHover = bgHover;
    mOnHover = "#ffffff";
  };

  terminal = {
    normal = {
      black = "#15171b";
      red = "#e06c75";
      green = "#98c379";
      yellow = "#e5c07b";
      blue = "#7195dc";
      magenta = "#c79fc0";
      cyan = "#8cc8d8";
      white = fg;
    };
    bright = {
      black = "#858d9b";
      red = "#ef8c94";
      green = "#afd496";
      yellow = "#f0d399";
      blue = nixLightBlue;
      magenta = "#dcb8d7";
      cyan = "#a9dce9";
      white = "#ffffff";
    };
  };
}
