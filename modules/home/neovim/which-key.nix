{ ... }:
{
  programs.nixvim.plugins.which-key = {
    enable = true;

    settings = {
      preset = "helix";
      delay = 300;

      spec = [
        {
          __unkeyed-1 = "<leader>b";
          group = "buffer";
          icon = "󰓩 ";
        }
        {
          __unkeyed-1 = "<leader>c";
          group = "code";
          icon = " ";
        }
        {
          __unkeyed-1 = "<leader>d";
          group = "debug";
          icon = " ";
        }
        {
          __unkeyed-1 = "<leader>f";
          group = "file / find";
          icon = "󰈞 ";
        }
        {
          __unkeyed-1 = "<leader>g";
          group = "git";
          icon = "󰊢 ";
        }
        {
          __unkeyed-1 = "<leader>q";
          group = "quit / session";
          icon = "󰗼 ";
        }
        {
          __unkeyed-1 = "<leader>s";
          group = "search";
          icon = "󰍉 ";
        }
        {
          __unkeyed-1 = "<leader>u";
          group = "ui";
          icon = "󰙵 ";
        }
        {
          __unkeyed-1 = "<leader>x";
          group = "diagnostics / quickfix";
          icon = "󱖫 ";
        }
      ];

      win.border = "rounded";
    };
  };
}
