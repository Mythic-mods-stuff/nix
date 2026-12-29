{ pkgs, ... }:
let
  gtkTheme = pkgs.catppuccin-gtk.override {
    variant = "mocha";
    accents = [ "mauve" ];
    size = "standard";
    tweaks = [ ];
  };
in
{
  catppuccin = {
    enable = true;
    autoEnable = false;

    flavor = "mocha";
    accent = "mauve";

    kitty.enable = true;
    cursors.enable = true;
    gtk.icon.enable = true;
    kvantum.enable = true;
  };

  gtk = {
    enable = true;

    theme = {
      name = "catppuccin-mocha-mauve-standart";
      package = gtkTheme;
    };
  };

  home.pointerCursor = {
    gtk.enable = true;
    x11.enable = true;
    size = 24;
  };

  qt = {
    enable = true;

    style = {
      name = "kvantum";

      package = [
        pkgs.libsForQt5.qtstyleplugin-kvantum
        pkgs.qt6Packages.qtstyleplugin-kvantum
      ];
    };
  };
}
