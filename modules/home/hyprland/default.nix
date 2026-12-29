{ ... }:
{
  imports = [
    ./settings.nix
    ./terminal.nix
    ./rofi.nix
    ./waybar.nix
    ./notifications.nix
    ./audio.nix
    ./wallpaper.nix
    ./clipboard.nix
    ./screenshots.nix
    ./appearance.nix
    ./lockscreen.nix
  ];

  wayland.windowManager.hyprland = {
    enable = true;

    package = null;
    portalPackage = null;

    systemd.enable = false;
  };
}
