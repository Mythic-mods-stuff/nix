{ pkgs, ... }:
let
  theme = import ../theme/palette.nix;

  bar = import ./components/bar.nix {
    inherit theme;
  };

  voidConfig = pkgs.runCommand "void-quickshell-config" { } ''
        mkdir -p "$out"

        cat > "$out/shell.qml" <<'EOF'
    import Quickshell
    import Quickshell.Hyprland
    import Quickshell.Bluetooth
    import QtQuick

    ShellRoot {
    ${bar}
    }
    EOF
  '';
in
{
  programs.quickshell = {
    enable = true;

    activeConfig = "void";
    configs.void = voidConfig;

    systemd.enable = false;
  };
}
