{ pkgs, ... }:
let
  wallpaper = pkgs.nixos-artwork.wallpapers.nineish-catppuccin-mocha;
in
{
  home.packages = [
    wallpaper
  ];

  services.hyprpaper = {
    enable = true;
    systemdTarget = "graphical-session.target";

    settings = {
      splash = false;

      wallpaper = [
        {
          monitor = "";
          path = wallpaper.gnomeFilePath;
          fit_mode = "cover";
        }
      ];
    };
  };
}
