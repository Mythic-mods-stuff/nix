{ ... }:
{
  programs.quickshell = {
    enable = true;

    activeConfig = "void";

    configs.void = ./config;

    systemd.enable = false;
  };
}
