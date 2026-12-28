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
        indent = {
          char = "│";
          highlight = "IblIndent";
        };
        scope.enabled = false;
      };
    };

    mini-indentscope = {
      enable = true;

      settings = {
        symbol = "│";

        draw.delay = 50;

        options = {
          border = "both";
          indent_at_cursor = true;
          n_lines = 10000;
          try_as_border = true;
        };
      };
    };
  };
}
