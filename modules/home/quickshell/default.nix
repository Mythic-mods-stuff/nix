{ pkgs, ... }:
let
  theme = import ../theme/palette.nix;

  bar = import ./components/bar.nix {
    inherit theme status;
  };

  status = import ./components/status.nix {
    inherit theme;
  };

  notifications = import ./components/notifications.nix {
    inherit theme;
  };

  voidConfig = pkgs.runCommand "void-quickshell-config" { } ''
        mkdir -p "$out"

        cat > "$out/shell.qml" <<'EOF'
    import Quickshell
    import Quickshell.Hyprland
    import Quickshell.Bluetooth
    import Quickshell.Networking
    import Quickshell.Services.Pipewire
    import Quickshell.Services.UPower
    import Quickshell.Services.Notifications
    import QtQuick
    import QtQml.Models

    ShellRoot {
    ${notifications}
    ${bar}
    }
    EOF
  '';
in
{
  home.packages = [
    pkgs.libnotify
  ];

  programs.quickshell = {
    enable = true;

    activeConfig = "void";
    configs.void = voidConfig;

    systemd.enable = false;
  };
}
