{ pkgs, ... }:
{
  fonts.fontconfig.enable = true;

  fonts.fontconfig.defaultFonts.monospace = [
    "Iosevka Term Slab Nerd Font"
  ];

  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-color-emoji
    nerd-fonts.iosevka-term-slab
    font-awesome
  ];
}
