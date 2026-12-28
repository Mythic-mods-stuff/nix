{ ... }:
{
  imports = [
    ./settings.nix
    ./terminal.nix
    ./rofi.nix
    ./waybar.nix
  ];

  wayland.windowManager.hyprland = {
    enable = true;

    package = null;
    portalPackage = null;

    systemd.enable = false;
  };
}
