{ config, lib, pkgs, ... }:
let
  user = builtins.getEnv "USER";
  homeDir = builtins.getEnv "HOME";
in
{
  home.username = if user != "" then user else "user";
  home.homeDirectory = if homeDir != "" then homeDir else "/home/${config.home.username}";
  home.stateVersion = "25.05";

  imports = [
    ./packages.nix
    ./session.nix
  ];

  programs.home-manager.enable = true;
}

