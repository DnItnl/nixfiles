{ lib, pkgs, ... }:

{
  vim = {
    extraPackages = with pkgs; [
      fd
      ripgrep
      nodejs_24
      bun
      go
      cargo
      rustc
      gcc
      python3
    ];

    lsp = {
      enable = true;
      trouble.enable = true;
      mappings = {
        goToDefinition = "gd";
        format = null;
      };

      servers = {
        nixd.root_markers = lib.mkForce [
          "flake.nix"
          ".git"
          "default.nix"
          "shell.nix"
        ];
        typescript-language-server.root_dir = lib.generators.mkLuaInline ''
          function(bufnr, on_dir)
            local project = vim.fs.root(bufnr, {
              { "bun.lock", "bun.lockb", "package-lock.json", "pnpm-lock.yaml", "yarn.lock" },
              { "tsconfig.json", "jsconfig.json", "package.json" },
              ".git",
            })
            local deno = vim.fs.root(bufnr, { "deno.json", "deno.jsonc", "deno.lock" })
            if not deno or (project and #project > #deno) then
              on_dir(project or vim.fn.getcwd())
            end
          end
        '';
        pyright = {
          root_markers = lib.mkForce [
            "pyrightconfig.json"
            "pyproject.toml"
            ".git"
          ];
          settings.pyright.disableOrganizeImports = true;
        };
        ruff = {
          root_markers = lib.mkForce [
            "ruff.toml"
            ".ruff.toml"
            "pyproject.toml"
            ".git"
          ];
          on_attach = lib.generators.mkLuaInline ''
            function(client)
              client.server_capabilities.hoverProvider = false
            end
          '';
        };
      };
    };

    treesitter = {
      context.enable = true;
      textobjects.enable = true;
      autotagHtml = true;
    };
    debugger.nvim-dap = {
      enable = true;
      ui.enable = true;
    };

    languages = {
      enableTreesitter = true;
      enableFormat = true;
      enableDAP = true;

      nix = {
        enable = true;
        lsp.servers = [ "nixd" ];
        format.type = [ "nixfmt" ];
      };
      typescript.enable = true;
      tsx.enable = true;
      go = {
        enable = true;
        format.enable = true;
        format.type = [ "gofmt" ];
      };
      rust = {
        enable = true;
        format.enable = true;
        extensions.crates-nvim.enable = true;
      };
      python = {
        enable = true;
        lsp.servers = [
          "pyright"
          "ruff"
        ];
        format.enable = false;
      };

      bash.enable = true;
      css.enable = true;
      html.enable = true;
      json = {
        enable = true;
        format.type = [ "prettier" ];
      };
      markdown = {
        enable = true;
        extensions.render-markdown-nvim.enable = true;
      };
      toml.enable = true;
      yaml.enable = true;
    };

    formatter.conform-nvim.setupOpts = {
      formatters_by_ft.python = [ "ruff_format" ];
      formatters.ruff_format.command = lib.getExe pkgs.ruff;
    };

    keymaps = [
      {
        mode = "n";
        key = "<leader>lf";
        action = "function() require('conform').format({ async = true }) end";
        lua = true;
        desc = "Format buffer";
      }
    ];
  };
}
