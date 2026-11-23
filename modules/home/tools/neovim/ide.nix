let
  palette = import ../../theme/palette.nix;
in
{
  vim = {
    globals.mapleader = " ";
    lineNumberMode = "number";
    opts = {
      signcolumn = "yes";
      termguicolors = true;
      expandtab = true;
      shiftwidth = 2;
      softtabstop = -1;
      undofile = true;
      splitbelow = true;
      splitright = true;
    };

    theme = {
      enable = true;
      name = "catppuccin";
      style = "mocha";
      extraConfig = ''
        vim.api.nvim_create_autocmd("ColorScheme", {
          pattern = "catppuccin*",
          callback = function()
            local highlight = vim.api.nvim_set_hl
            highlight(0, "Normal", { fg = "${palette.fg}", bg = "${palette.bg}" })
            highlight(0, "NormalNC", { link = "Normal" })
            highlight(0, "NeoTreeNormal", { fg = "${palette.fg}", bg = "${palette.bgAlt}" })
            highlight(0, "NeoTreeNormalNC", { link = "NeoTreeNormal" })
            highlight(0, "NormalFloat", { fg = "${palette.fg}", bg = "${palette.bgAlt}" })
            highlight(0, "FloatBorder", { fg = "${palette.nixBlue}", bg = "${palette.bgAlt}" })
            highlight(0, "WinSeparator", { fg = "${palette.border}", bg = "${palette.bg}" })
            highlight(0, "CursorLine", { bg = "${palette.bgHover}" })
          end,
        })
      '';
    };

    filetree.neo-tree.enable = true;
    telescope.enable = true;
    tabline.nvimBufferline = {
      enable = true;
      setupOpts.options = {
        diagnostics = "nvim_lsp";
        offsets = [
          {
            filetype = "neo-tree";
            text = "Files";
            separator = true;
          }
        ];
      };
    };
    statusline.lualine.enable = true;
    binds.whichKey.enable = true;

    autocomplete.blink-cmp = {
      enable = true;
      friendly-snippets.enable = true;
      setupOpts.signature.enabled = true;
    };
    autopairs.nvim-autopairs.enable = true;
    utility.surround.enable = true;
    utility.undotree.enable = true;
    utility.diffview-nvim.enable = true;
    notes.todo-comments.enable = true;
    git.gitsigns.enable = true;
    terminal.toggleterm = {
      enable = true;
      lazygit.enable = true;
    };
    visuals = {
      fidget-nvim.enable = true;
      indent-blankline.enable = true;
    };

    keymaps = [
      {
        mode = "n";
        key = "<leader>e";
        action = "<cmd>Neotree toggle reveal<cr>";
        desc = "Toggle file tree";
      }
      {
        mode = "n";
        key = "<leader>gd";
        action = "<cmd>DiffviewOpen<cr>";
        desc = "Review Git changes";
      }
      {
        mode = "n";
        key = "<leader>u";
        action = "<cmd>UndotreeToggle<cr>";
        desc = "Show undo history";
      }
    ];
  };
}
