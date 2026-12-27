{ ... }:
{
  programs.nixvim.plugins = {
    nvim-autopairs = {
      enable = true;

      settings = {
        enable_check_bracket_line = true;
        enable_afterquote = true;
        break_undo = true;
      };
    };

    comment = {
      enable = true;

      settings = {
        toggler = {
          line = "gcc";
          block = "gbc";
        };

        opleader = {
          line = "gc";
          block = "gb";
        };
      };
    };

    nvim-surround.enable = true;

    indent-blankline = {
      enable = true;

      settings = {
        indent.char = "│";

        scope = {
          enabled = true;
          show_start = false;
          show_end = false;
        };
      };
    };
  };
}
