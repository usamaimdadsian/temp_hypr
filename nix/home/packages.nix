{ pkgs, ... }:
{
  home.packages = with pkgs; [
    fd
    ripgrep
    bat
    tree
    zoxide
    lazygit
  ];
}

