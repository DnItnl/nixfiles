{
  services.displayManager.ly.enable = true;

  services.displayManager.ly.settings = {
    full_color = false;
    animation = "colormix";
    colormix_col1 = "0x00000005";
    colormix_col2 = "0x00000007";
    colormix_col3 = "0x00000001";

    bg = "0x00000001";
    fg = "0x00000008";
    border_fg = "0x00000007";

    error_fg = "0x01000002";
    error_bg = "0x00000001";

    clock = "%H:%M";
    bigclock = "en";
    bigclock_seconds = false;
    clear_password = true;
  };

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
