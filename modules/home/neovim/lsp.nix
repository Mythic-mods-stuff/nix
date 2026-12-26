{ pkgs, ... }:
{
  programs.nixvim = {
    plugins.lsp.enable = true;

    lsp = {
      servers.nixd = {
        enable = true;
        package = pkgs.nixd;
      };

      keymaps = [
        {
          key = "gd";
          lspBufAction = "definition";
        }
        {
          key = "gr";
          lspBufAction = "references";
        }
        {
          key = "gi";
          lspBufAction = "implementation";
        }
        {
          key = "gt";
          lspBufAction = "type_definition";
        }
        {
          key = "K";
          lspBufAction = "hover";
        }
        {
          key = "<leader>rn";
          lspBufAction = "rename";
        }
        {
          key = "<leader>f";
          lspBufAction = "format";
        }
      ];
    };
  };
}
