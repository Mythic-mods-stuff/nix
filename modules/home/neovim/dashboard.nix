{ ... }:

{
  programs.nixvim.plugins.alpha = {
    enable = true;

    settings = {
      layout = [
        {
          type = "padding";
          val = 4;
        }
        {
          type = "text";
          val = [
           "███╗   ██╗██╗██╗  ██╗ ██████╗ ███████╗"
           "████╗  ██║██║╚██╗██╔╝██╔═══██╗██╔════╝"
           "██╔██╗ ██║██║ ╚███╔╝ ██║   ██║███████╗"
           "██║╚██╗██║██║ ██╔██╗ ██║   ██║╚════██║"
           "██║ ╚████║██║██╔╝ ██╗╚██████╔╝███████║"
           "╚═╝  ╚═══╝╚═╝╚═╝  ╚═╝ ╚═════╝ ╚══════╝"
          ];
          opts = {
            position = "center";
          };
        }
        {
          type = "padding";
          val = 2;
        }
        {
          type = "text";
          val = "Welcome to your Nix-managed Neovim";
          opts = {
            position = "center";
          };
        }
        {
          type = "padding";
          val = 2;
        }
      ];
    };
  };
}
