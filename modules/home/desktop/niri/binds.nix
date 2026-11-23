{ pkgs, ... }:

let
  spawn = title: command: {
    action.spawn = command;
    hotkey-overlay.title = title;
  };

  noctalia =
    title: args:
    spawn title (
      [
        "noctalia"
        "msg"
      ]
      ++ args
    );

  hidden = action: {
    inherit action;
    hotkey-overlay.hidden = true;
  };

  media = args: {
    action.spawn = [
      "noctalia"
      "msg"
    ]
    ++ args;
    allow-when-locked = true;
  };
in
{
  programs.niri.settings = {
    hotkey-overlay = {
      skip-at-startup = true;
      hide-not-bound = true;
    };

    binds = {
      "Mod+F1" = {
        action.show-hotkey-overlay = [ ];
        hotkey-overlay.title = "Горячие клавиши (также Super+Shift+/)";
      };
      "Mod+Shift+Slash" = hidden { show-hotkey-overlay = [ ]; };

      "Mod+Return" = spawn "Терминал Kitty (также Super+T)" [ "kitty" ];
      "Mod+T" = hidden { spawn = [ "kitty" ]; };
      "Mod+E" = spawn "Файлы" [
        "oxyde"
      ];
      "Mod+Shift+Escape" = spawn "Мониторинг системы в btop" [
        "${pkgs.kitty}/bin/kitty"
        "--title"
        "btop"
        "-e"
        "btop"
      ];

      "Mod+Space" = noctalia "Запуск приложений (также Super+D)" [
        "panel-toggle"
        "launcher"
      ];
      "Mod+D" = hidden {
        spawn = [
          "noctalia"
          "msg"
          "panel-toggle"
          "launcher"
        ];
      };
      "Mod+V" = noctalia "История буфера обмена" [
        "panel-toggle"
        "clipboard"
      ];
      "Mod+A" = noctalia "Центр управления Noctalia" [
        "panel-toggle"
        "control-center"
      ];
      "Mod+Comma" = noctalia "Настройки Noctalia" [ "settings-toggle" ];
      "Mod+Shift+E" = noctalia "Меню сеанса" [
        "panel-toggle"
        "session"
      ];
      "Mod+Alt+Escape" = noctalia "Заблокировать экран" [
        "session"
        "lock"
      ];
      "Mod+B" = spawn "Браузер Zen" [ "zen-beta" ];
      "Mod+S" = spawn "Spotifast" [ "spotifast" ];
      "Mod+M" = spawn "Telegram" [ "Telegram" ];
      "Mod+P" = spawn "Steam" [ "steam" ];

      "Print" = noctalia "Снимок области экрана" [ "screenshot-region" ];
      "Mod+Print" = noctalia "Снимок всего экрана" [ "screenshot-fullscreen" ];
      "Mod+Shift+S" = hidden {
        spawn = [
          "noctalia"
          "msg"
          "screenshot-region"
        ];
      };

      "XF86AudioRaiseVolume" = media [ "volume-up" ];
      "XF86AudioLowerVolume" = media [ "volume-down" ];
      "XF86AudioMute" = media [ "volume-mute" ];
      "XF86AudioPlay" = media [
        "media"
        "toggle"
      ];
      "XF86AudioNext" = media [
        "media"
        "next"
      ];
      "XF86AudioPrev" = media [
        "media"
        "previous"
      ];
      "XF86MonBrightnessUp" = media [ "brightness-up" ];
      "XF86MonBrightnessDown" = media [ "brightness-down" ];
    };
  };
}
