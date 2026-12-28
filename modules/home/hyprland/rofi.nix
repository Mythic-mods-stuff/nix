{ pkgs, ... }:
{
  programs.rofi = {
    enable = true;

    package = pkgs.rofi;

    theme = ./rofi-theme.rasi;

    settings = {
      modi = "drun,run,window";
      show-icons = true;
      terminal = "kitty";
      drun-display-format = "{name}";
      matching = "fuzzy";
      sort = true;
      case-sensitive = false;
    };
  };
}
