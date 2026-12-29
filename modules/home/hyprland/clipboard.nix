{ pkgs, ... }:

let
  clipboardPicker = pkgs.writeShellScriptBin "cliphist-picker" ''
    set -euo pipefail

    # Display clipboard history in Rofi.
    selected="$(
      ${pkgs.cliphist}/bin/cliphist list |
        ${pkgs.rofi}/bin/rofi -dmenu -i -p "Clipboard" -display-columns 2
    )" || exit 0

    # Do nothing if the menu was cancelled.
    [ -n "$selected" ] || exit 0

    # Decode the selected entry and restore it to the clipboard.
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
