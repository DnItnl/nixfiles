{ lib, ... }:

let
  directions = {
    H = {
      arrow = "Left";
      direction = "left";
      target = "column";
    };
    J = {
      arrow = "Down";
      direction = "down";
      target = "window";
    };
    K = {
      arrow = "Up";
      direction = "up";
      target = "window";
    };
    L = {
      arrow = "Right";
      direction = "right";
      target = "column";
    };
  };

  hint = title: action: {
    inherit action;
    hotkey-overlay.title = title;
  };

  hidden = action: {
    inherit action;
    hotkey-overlay.hidden = true;
  };

  directional =
    modifiers: title: actionName:
    lib.mergeAttrsList (
      lib.mapAttrsToList (
        key: info:
        let
          action.${actionName info} = [ ];
        in
        {
          "${modifiers}+${key}" = if key == "H" then hint title action else hidden action;
          "${modifiers}+${info.arrow}" = hidden action;
        }
      ) directions
    );

  workspaceByNumber = lib.mergeAttrsList (
    map (
      index:
      let
        key = toString index;
        numbered = title: action: if index == 1 then hint title action else hidden action;
      in
      {
        "Mod+${key}" = numbered "Выбрать рабочий стол (1–9)" { focus-workspace = index; };
        "Mod+Shift+${key}" = numbered "Перенести колонку на рабочий стол (1–9)" {
          move-column-to-workspace = index;
        };
        "Mod+Ctrl+${key}" = numbered "Перенести окно на рабочий стол (1–9)" {
          move-window-to-workspace = index;
        };
      }
    ) (lib.range 1 9)
  );
in
{
  programs.niri.settings.binds = {
    "Mod+Q" = hint "Закрыть окно" { close-window = [ ]; };
    "Mod+Backspace" = hint "Завершить сеанс Niri" { quit = [ ]; };
    "Mod+Tab" = hint "Предыдущее окно" { focus-window-previous = [ ]; };
    "Mod+Alt+Tab" = hint "Предыдущий рабочий стол" { focus-workspace-previous = [ ]; };
    "Mod+O" = hint "Обзор: H/L — колонки, J/K — окна и рабочие столы" { toggle-overview = [ ]; };

    "Mod+Home" = hint "Первая / последняя колонка (Home/End)" { focus-column-first = [ ]; };
    "Mod+End" = hidden { focus-column-last = [ ]; };
    "Mod+Shift+Home".action.move-column-to-first = [ ];
    "Mod+Shift+End".action.move-column-to-last = [ ];

    "Mod+Page_Up" = hint "Рабочий стол выше / ниже (PgUp/PgDn)" { focus-workspace-up = [ ]; };
    "Mod+Page_Down" = hidden { focus-workspace-down = [ ]; };
    "Mod+Shift+Page_Up" = hint "Перенести колонку на стол выше / ниже (PgUp/PgDn)" {
      move-column-to-workspace-up = [ ];
    };
    "Mod+Shift+Page_Down" = hidden { move-column-to-workspace-down = [ ]; };

    "Mod+F" = hint "Развернуть колонку" { maximize-column = [ ]; };
    "Mod+Shift+F" = hint "Полноэкранное окно" { fullscreen-window = [ ]; };
    "Mod+C" = hint "Центрировать окно" { center-window = [ ]; };
    "Mod+W" = hint "Включить / выключить вкладки в колонке" { toggle-column-tabbed-display = [ ]; };
    "Mod+G" = hint "Переключить фокус между плавающими окнами и плитками" {
      switch-focus-between-floating-and-tiling = [ ];
    };
    "Mod+Shift+V" = hint "Сделать окно плавающим / плиточным" { toggle-window-floating = [ ]; };
    "Mod+BracketLeft" = hint "Присоединить / отделить окно слева или справа ([ / ])" {
      consume-or-expel-window-left = [ ];
    };
    "Mod+BracketRight" = hidden { consume-or-expel-window-right = [ ]; };
    "Mod+Shift+BracketLeft".action.swap-window-left = [ ];
    "Mod+Shift+BracketRight".action.swap-window-right = [ ];

    "Mod+R" = hint "Следующая предустановленная ширина колонки" { switch-preset-column-width = [ ]; };
    "Mod+Ctrl+R" = hint "Следующая предустановленная высота окна" {
      switch-preset-window-height = [ ];
    };
    "Mod+Shift+R" = hint "Сбросить высоту окна" { reset-window-height = [ ]; };
    "Mod+Minus" = hint "Изменить ширину (− / =)" { set-column-width = "-10%"; };
    "Mod+Equal" = hidden { set-column-width = "+10%"; };
    "Mod+Shift+Minus" = hint "Изменить высоту (− / =)" { set-window-height = "-10%"; };
    "Mod+Shift+Equal" = hidden { set-window-height = "+10%"; };

    "Mod+WheelScrollDown" = hidden { focus-column-right = [ ]; };
    "Mod+WheelScrollUp" = hidden { focus-column-left = [ ]; };
    "Mod+Shift+WheelScrollDown" = hidden { move-column-left = [ ]; };
    "Mod+Shift+WheelScrollUp" = hidden { move-column-right = [ ]; };
  }
  // (directional "Mod" "Фокус окна или колонки (H/J/K/L)" (
    info: "focus-${info.target}-${info.direction}"
  ))
  // (directional "Mod+Shift" "Переместить окно или колонку (H/J/K/L)" (
    info: "move-${info.target}-${info.direction}"
  ))
  // (directional "Mod+Ctrl" "Фокус монитора (H/J/K/L)" (info: "focus-monitor-${info.direction}"))
  // (directional "Mod+Ctrl+Shift" "Перенести колонку на другой монитор (H/J/K/L)" (
    info: "move-column-to-monitor-${info.direction}"
  ))
  // (directional "Mod+Ctrl+Alt" "Перенести окно на другой монитор (H/J/K/L)" (
    info: "move-window-to-monitor-${info.direction}"
  ))
  // (directional "Mod+Alt" "Перенести рабочий стол на другой монитор (H/J/K/L)" (
    info: "move-workspace-to-monitor-${info.direction}"
  ))
  // workspaceByNumber;
}
