{ ... }:
{
  programs.nixvim = {
    plugins.yanky = {
      enable = true;
      enableTelescope = true;

      settings = {
        ring = {
          history_length = 100;
          storage = "shada";
          sync_with_numbered_registers = true;
        };

        system_clipboard.sync_with_ring = true;

        highlight = {
          on_put = true;
          on_yank = true;
          timer = 150;
        };

        preserve_cursor_position.enabled = true;
      };
    };

    keymaps = [
      {
        mode = [
          "n"
          "x"
        ];
        key = "y";
        action = "<Plug>(YankyYank)";
        options.desc = "Yank Text";
      }
      {
        mode = [
          "n"
          "x"
        ];
        key = "p";
        action = "<Plug>(YankyPutAfter)";
        options.desc = "Paste after cursor";
      }
      {
        mode = [
          "n"
          "x"
        ];
        key = "P";
        action = "<Plug>(YankyPutBefore)";
        options.desc = "Paste after cursor";
      }
      {
        mode = [
          "n"
          "x"
        ];
        key = "gp";
        action = "<Plug>(YankyGPutAfter)";
        options.desc = "Paste after and move cursor";
      }
      {
        mode = [
          "n"
          "x"
        ];
        key = "gP";
        action = "<Plug>(YankyGPutBefore)";
        options.desc = "Paste before and move cursor";
      }
      {
        mode = "n";
        key = "<C-p>";
        action = "<Plug>(YankyPreviousEntry)";
        options.desc = "Previous yank";
      }
      {
        mode = "n";
        key = "<C-n>";
        action = "<Plug>(YankyNextEntry)";
        options.desc = "Next yank";
      }
      {
        mode = "n";
        key = "<leader>p";
        action = "<cmd>Telescope yank_history<CR>";
        options.desc = "Yank history";
      }
    ];
  };
}
