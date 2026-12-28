{ ... }:
{
  imports = [
    ./settings.nix
    ./terminal.nix
  ];

  wayland.windowManager.hyprland = {
    enable = true;

    package = null;
    portalPackage = null;

    systemd.enable = false;
  };
}
