{ pkgs, ... }:

{
  imports = [ ./neovim ];

  programs.micro.enable = true;

  programs.zed-editor = {
    enable = true;

    extraPackages = with pkgs; [
      nodejs_24
      typescript-language-server
      pgformatter
      vscode-langservers-extracted
      prettier
      nixd
      nixfmt
    ];

    extensions = [
      "nix"
      "html"
      "toml"
      "dockerfile"
      "git-firefly"
      "sql"
      "andromeda"
    ];

    userSettings = {
      theme = "Andromeda Dark Italic";
      buffer_font_size = 14;
      ui_font_size = 15;
      tab_size = 2;
      format_on_save = "on";
      telemetry = {
        metrics = false;
        diagnostics = false;
      };

      languages = {
        TypeScript.formatter.external = {
          command = "prettier";
          arguments = [
            "--stdin-filepath"
            "{buffer_path}"
          ];
        };
        JavaScript.formatter.external = {
          command = "prettier";
          arguments = [
            "--stdin-filepath"
            "{buffer_path}"
          ];
        };
        Nix = {
          language_servers = [
            "nixd"
            "!nil"
          ];
          formatter.external.command = "nixfmt";
        };
        SQL = {
          formatter.external = {
            command = "pg_format";
            arguments = [ "-" ];
          };
        };
      };

      lsp.eslint.settings.run = "onSave";
    };
  };
}
