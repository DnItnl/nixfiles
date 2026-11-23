let
  nixBlue = "#5277C3";
  nixLightBlue = "#7EBAE4";

  bg = "#1c1d20";
  fg = "#d6d8dc";
in
{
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

  terminal = {
    normal = {
      black = "#171b1b";
      red = "#FF2E63";
      green = "#05e774"; # Подогнанный неоновый зеленый
      yellow = "#f9e015"; # Яркий желтый для контраста
      blue = "#1e90ff"; # Насыщенный синий
      magenta = "#d946ef"; # Пурпурный
      cyan = "#00F5D4";
      white = fg;
    };
    bright = {
      black = "#4B5563";
      red = "#ff4d7b"; # Более светлый розовый
      green = "#26f08b";
      yellow = "#fbe84f";
      blue = "#46a5ff";
      magenta = "#e16dfa";
      cyan = "#3df7df"; # Более светлый циан
      white = "#ffffff";
    };
  };
}
