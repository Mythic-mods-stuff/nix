{ pkgs, ... }:
{
  home.packages = [
    pkgs.libnotify
  ];

  services.mako = {
    enable = false;

    settings = {
      font = "monospace 10";

      background-color = "#1e1e2e";
      text-color = "#cdd6f4";
      border-color = "#cba6f7";

      border-size = 2;
      border-radius = 10;

      padding = 12;
      margin = 12;

      width = 360;
      height = 120;
      max-visible = 5;

      anchor = "top-right";

      default-timeout = 5000;
      ignore-timeout = false;

      icons = true;
      actions = true;
      markup = true;
    };
  };
}
