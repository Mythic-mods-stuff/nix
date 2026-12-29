{ pkgs, ... }:

let
  clipboardPicker = pkgs.writeShellScriptBin "cliphist-picker" ''
    set -euo pipefail

    selected="$(
      ${pkgs.cliphist}/bin/cliphist list |
        ${pkgs.rofi}/bin/rofi -dmenu -i -p "Clipboard" -display-columns 2
    )" || exit 0

    [ -n "$selected" ] || exit 0

    printf '%s\n' "$selected" |
      ${pkgs.cliphist}/bin/cliphist decode |
      ${pkgs.wl-clipboard}/bin/wl-copy
  '';
in
{
  services.cliphist = {
    enable = true;
    allowImages = true;
    systemdTargets = [ "graphical-session.target" ];
  };

  home.packages = [
    clipboardPicker
  ];
}
