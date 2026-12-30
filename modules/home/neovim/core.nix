{ ... }:
{
  programs.nixvim = {
    enable = true;

    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    globals.mapleader = " ";

    clipboard = {
      register = "unnamedplus";

      providers.wl-copy.enable = true;
    };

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
  };
}
