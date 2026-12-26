{ ... }:

{
  programs.nixvim = {
    enable = true;

    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    globals.mapleader = " ";

    opts = {
      number = true;
      relativenumber = true;

      mouse = "a";
      termguicolors = true;
      signcolumn = "yes";

      tabstop = 2;
      shiftwidth = 2;
      expandtab = true;

      ignorecase = true;
      smartcase = true;
      updatetime = 250;
    };

    colorschemes.catppuccin.enable = true;

    plugins = {
      lualine.enable = true;
      telescope.enable = true;
      which-key.enable = true;
      gitsigns.enable = true;
      web-devicons.enable = true;
    };
  };
}
