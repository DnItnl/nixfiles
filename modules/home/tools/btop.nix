{ pkgs, ... }:

let
  p = import ../theme/palette.nix;
in
{
  programs.btop = {
    enable = true;

    settings = {
      color_theme = "NixDark";
      theme_background = false; # Прозрачный фон, идеально сочетается с Kitty
      update_ms = 1500;
      proc_sorting = "cpu lazy";
      check_temp = true;
      show_gpu = true; # Мониторинг RTX 3060
    };
  };

  # Декларативная генерация файла темы из вашей палитры
  xdg.configFile."btop/themes/NixDark.theme".text = ''
    # Main background (пусто для прозрачности фона Kitty)
    theme[main_bg]=""

    # Main text color
    theme[main_fg]="${p.fg}"

    # Title color for boxes
    theme[title]="${p.nixLightBlue}"

    # Highlight color for keyboard shortcuts
    theme[hi_fg]="${p.nixBlue}"

    # Background and foreground color of selected item
    theme[selected_bg]="${p.bgHover}"
    theme[selected_fg]="#ffffff"

    # Color of inactive/disabled text
    theme[inactive_fg]="${p.fgDim}"

    # Color of text appearing on top of graphs
    theme[graph_text]="${p.fg}"

    # Background color of the meter box
    theme[meter_bg]="${p.bgAlt}"

    # Misc colors for processes box
    theme[proc_misc]="${p.nixLightBlue}"

    # Box outline and divider lines
    theme[cpu_box]="${p.border}"
    theme[mem_box]="${p.border}"
    theme[net_box]="${p.border}"
    theme[proc_box]="${p.border}"
    theme[div_line]="${p.border}"

    # Temperature graph colors (Зеленый -> Желтый -> Красный)
    theme[temp_start]="${p.terminal.normal.green}"
    theme[temp_mid]="${p.terminal.normal.yellow}"
    theme[temp_end]="${p.terminal.normal.red}"

    # CPU graph colors (Фирменный градиент NixOS)
    theme[cpu_start]="${p.nixBlue}"
    theme[cpu_mid]="${p.nixLightBlue}"
    theme[cpu_end]="${p.terminal.bright.cyan}"

    # Mem/Disk free meter
    theme[free_start]="${p.nixBlue}"
    theme[free_mid]="${p.nixLightBlue}"
    theme[free_end]="${p.terminal.bright.cyan}"

    # Mem/Disk cached meter
    theme[cached_start]="${p.terminal.normal.magenta}"
    theme[cached_mid]="${p.terminal.bright.magenta}"
    theme[cached_end]="#ffffff"

    # Mem/Disk available meter
    theme[available_start]="${p.nixBlue}"
    theme[available_mid]="${p.nixLightBlue}"
    theme[available_end]="${p.terminal.bright.cyan}"

    # Mem/Disk used meter
    theme[used_start]="${p.terminal.normal.green}"
    theme[used_mid]="${p.terminal.normal.yellow}"
    theme[used_end]="${p.terminal.normal.red}"

    # Download graph colors
    theme[download_start]="${p.nixBlue}"
    theme[download_mid]="${p.nixLightBlue}"
    theme[download_end]="${p.terminal.bright.cyan}"

    # Upload graph colors
    theme[upload_start]="${p.terminal.normal.magenta}"
    theme[upload_mid]="${p.terminal.bright.magenta}"
    theme[upload_end]="#ffffff"

    # Process box color gradient
    theme[process_start]="${p.nixBlue}"
    theme[process_mid]="${p.nixLightBlue}"
    theme[process_end]="${p.terminal.normal.red}"
  '';
}
