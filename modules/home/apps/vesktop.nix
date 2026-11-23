{ pkgs, ... }:

{
  home.packages = with pkgs; [ vesktop ];

  xdg.configFile."vesktop/themes/system24-nixos.theme.css".text = ''
    @import url('https://refact0r.github.io/system24/build/system24.css');

    body {
        --font: 'DM Mono';
        --code-font: 'DM Mono';
        font-weight: 300;
        letter-spacing: -0.05ch;
        --gap: 12px;
        --divider-thickness: 4px;
        --border-thickness: 2px;
        --border-hover-transition: 0.2s ease;
        --animations: on;
        --list-item-transition: 0.2s ease;
        --dms-icon-svg-transition: 0.4s ease;
        --top-bar-height: var(--gap);
        --top-bar-button-position: titlebar;
        --top-bar-title-position: off;
        --subtle-top-bar-title: off;
        --custom-window-controls: off;
        --window-control-size: 14px;
        --custom-dms-icon: off;
        --dms-icon-svg-url: url("");
        --dms-icon-svg-size: 90%;
        --dms-icon-color-before: var(--icon-subtle);
        --dms-icon-color-after: var(--white);
        --custom-dms-background: off;
        --dms-background-image-url: url("");
        --dms-background-image-size: cover;
        --dms-background-color: linear-gradient(70deg, var(--blue-2), var(--purple-2), var(--red-2));
        --background-image: off;
        --background-image-url: url("");
        --transparency-tweaks: off;
        --remove-bg-layer: off;
        --panel-blur: off;
        --blur-amount: 12px;
        --bg-floating: var(--bg-3);
        --small-user-panel: on;
        --unrounding: on;
        --round-pfp: off;
        --remove-pfp-decor: off;
        --custom-spotify-bar: on;
        --ascii-titles: on;
        --ascii-loader: system24;
        --panel-labels: on;
        --label-color: var(--text-muted);
        --label-font-weight: 500;
    }

    :root {
        --colors: on;
        --text-0: var(--bg-4);
        --text-1: oklch(95% 0 0);
        --text-2: oklch(85% 0 0);
        --text-3: oklch(75% 0 0);
        --text-4: oklch(60% 0 0);
        --text-5: oklch(40% 0 0);

        --bg-1: #2a2c31;
        --bg-2: #222327;
        --bg-3: #18191b;
        --bg-4: #1C1D20;

        --hover: oklch(54% 0 0 / 0.1);
        --active: oklch(54% 0 0 / 0.2);
        --active-2: oklch(54% 0 0 / 0.3);
        --message-hover: var(--hover);
        --accent-1: #7EBAE4;
        --accent-2: #5277C3;
        --accent-3: #3a568c;
        --accent-4: #2b4069;
        --accent-5: #1e2d49;
        --accent-new: #e06c75;
        --mention: linear-gradient(to right, color-mix(in hsl, var(--accent-2), transparent 90%) 40%, transparent);
        --mention-hover: linear-gradient(to right, color-mix(in hsl, var(--accent-2), transparent 95%) 40%, transparent);
        --reply: linear-gradient(to right, color-mix(in hsl, var(--text-3), transparent 90%) 40%, transparent);
        --reply-hover: linear-gradient(to right, color-mix(in hsl, var(--text-3), transparent 95%) 40%, transparent);
        --online: #98c379;
        --dnd: #e06c75;
        --idle: #e5c07b;
        --streaming: #b48ead;
        --offline: var(--text-4);
        --border-light: var(--hover);
        --border: var(--active);
        --border-hover: var(--accent-2);
        --button-border: hsl(220, 0%, 100%, 0.1);
        --red-1: #e06c75;
        --red-2: #e06c75;
        --red-3: #e06c75;
        --red-4: #e06c75;
        --red-5: #e06c75;
        --green-1: #98c379;
        --green-2: #98c379;
        --green-3: #98c379;
        --green-4: #98c379;
        --green-5: #98c379;
        --blue-1: #7EBAE4;
        --blue-2: #659bc3;
        --blue-3: #5277C3;
        --blue-4: #3a568c;
        --blue-5: #2b4069;
        --yellow-1: #e5c07b;
        --yellow-2: #e5c07b;
        --yellow-3: #e5c07b;
        --yellow-4: #e5c07b;
        --yellow-5: #e5c07b;
        --purple-1: #b48ead;
        --purple-2: #b48ead;
        --purple-3: #b48ead;
        --purple-4: #b48ead;
        --purple-5: #b48ead;
    }
  '';
}
