{ pkgs, ... }:

let
  screenshot = pkgs.writeShellScriptBin "screenshot-select" ''
    set -euo pipefail

    # Create the screenshot directory if it doesn't exist.
    mkdir -p "$HOME/Pictures/Screenshots"

    # Let the user select an area.
    geometry="$(${pkgs.slurp}/bin/slurp)" || exit 0

    # Cancel cleanly if no area was selected.
    [ -n "$geometry" ] || exit 0

    # Capture the selected area and send it to Satty.
    ${pkgs.grim}/bin/grim -g "$geometry" - |
      ${pkgs.satty}/bin/satty \
        --filename - \
        --output-filename "$HOME/Pictures/Screenshots/screenshot-%Y-%m-%d_%H-%M-%S.png" \
        --copy-command "${pkgs.wl-clipboard}/bin/wl-copy"
  '';
in
{
  home.packages = [
    screenshot
  ];
}
