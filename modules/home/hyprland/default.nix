{ ... }:
{
  imports = [
    ./settings.nix
    ./terminal.nix
    ./rofi.nix
    ./wybar.nix
  ];

  wayland.windowManager.hyprland = {
    enable = true;

    package = null;
    portalPackage = null;

    systemd.enable = false;
  };
}
