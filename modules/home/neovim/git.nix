
{ ... }:

{
  programs.nixvim = {
    plugins = {
      gitsigns = {
        enable = true;

        settings = {
          current_line_blame = true;

          signs = {
            add.text = "│";
            change.text = "│";
            delete.text = "_";
            topdelete.text = "‾";
            changedelete.text = "~";
            untracked.text = "┆";
          };

          watch_gitdir.follow_files = true;
        };
      };

      diffview.enable = true;
    };

    keymaps = [
      # Gitsigns
      {
        mode = "n";
        key = "<leader>hp";
        action = "<cmd>Gitsigns preview_hunk<CR>";
        options.desc = "Preview Git hunk";
      }
      {
        mode = "n";
        key = "<leader>hn";
        action = "<cmd>Gitsigns next_hunk<CR>";
        options.desc = "Next Git hunk";
      }
      {
        mode = "n";
        key = "<leader>hN";
        action = "<cmd>Gitsigns prev_hunk<CR>";
        options.desc = "Previous Git hunk";
      }
      {
        mode = [ "n" "v" ];
        key = "<leader>hs";
        action = "<cmd>Gitsigns stage_hunk<CR>";
        options.desc = "Stage Git hunk";
      }
      {
        mode = [ "n" "v" ];
        key = "<leader>hr";
        action = "<cmd>Gitsigns reset_hunk<CR>";
        options.desc = "Reset Git hunk";
      }
      {
        mode = "n";
        key = "<leader>hu";
        action = "<cmd>Gitsigns undo_stage_hunk<CR>";
        options.desc = "Undo stage hunk";
      }

      # Diffview
      {
        mode = "n";
        key = "<leader>gd";
        action = "<cmd>DiffviewOpen<CR>";
        options.desc = "Open Git diff";
      }
      {
        mode = "n";
        key = "<leader>gD";
        action = "<cmd>DiffviewOpen HEAD<CR>";
        options.desc = "Compare against HEAD";
      }
      {
        mode = "n";
        key = "<leader>gq";
        action = "<cmd>DiffviewClose<CR>";
        options.desc = "Close Git diff";
      }

      # Telescope Git pickers
      {
        mode = "n";
        key = "<leader>gs";
        action = "<cmd>Telescope git_status<CR>";
        options.desc = "Git status";
      }
      {
        mode = "n";
        key = "<leader>gc";
        action = "<cmd>Telescope git_commits<CR>";
        options.desc = "Git commits";
      }
      {
        mode = "n";
        key = "<leader>gb";
        action = "<cmd>Telescope git_branches<CR>";
        options.desc = "Git branches";
      }
      {
        mode = "n";
        key = "<leader>gS";
        action = "<cmd>Telescope git_stash<CR>";
        options.desc = "Git stashes";
      }
    ];
  };
}
