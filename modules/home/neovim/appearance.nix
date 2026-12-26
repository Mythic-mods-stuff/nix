{ ... }:

{
  programs.nixvim = {
    colorschemes.catppuccin.enable = true;

    plugins = {
      lualine.enable = true;
      web-devicons.enable = true;
    };
  };
}
