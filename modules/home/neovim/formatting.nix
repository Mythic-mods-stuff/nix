{ pkgs, ... }:
{
  programs.nixvim = {
    extraPackages = [
      pkgs.nixfmt-rfc-style
    ];

    plugins.conform-nvim = {
      enable = true;

      settings = {
        formatters_by_ft = {
          nix = [ "nixfmt" ];
        };
        
        format_on_save = {
          timeout_ms = 3000;
          lsp_format = "never";
        };
      };
    };

    keymaps = [
      {
        mode = "n";
        key = "<leader>F";
        action = "<cmd>lua require('conform').format({ async = true,lsp_format = 'never' })<cr>";
        options.desc = "Format current file";
      }
    ];
  };
}
