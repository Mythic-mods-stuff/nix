{ pkgs, ... }:

let
  screenshot = pkgs.writeShellScriptBin "screenshot-select" ''
    set -euo pipefail

    mkdir -p "$HOME/pictures/screenshots"

    geometry="$(${pkgs.slurp}/bin/slurp)" || exit 0

    [ -n "$geometry" ] || exit 0

    ${pkgs.grim}/bin/grim -g "$geometry" - |
      ${pkgs.satty}/bin/satty \
        --filename - \
        --output-filename "$HOME/pictures/screenshots/screenshot-%Y-%m-%d_%H-%M-%S.png" \
        --copy-command "${pkgs.wl-clipboard}/bin/wl-copy"
  '';
in
{
  home.packages = [
    screenshot
  ];
}
