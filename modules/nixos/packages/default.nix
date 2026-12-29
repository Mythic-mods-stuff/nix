{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    neovim
    git
    tokei
    ripgrep
    librewolf
  ];
}
