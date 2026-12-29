{ pkgs, ... }:
{
  services.xserver.enable = true;

  services.displayManager.sddm = {
    enable = true;

    package = pkgs.kdePackages.sddm;
  };

  catppuccin = {
    enable = true;
    autoEnable = true;

    flavor = "mocha";
    accent = "mauve";

    sddm = {
      enable = true;
      font = "JetBrainsMono Nerd Font";
      fontSize = "10";
    };
  };
}
