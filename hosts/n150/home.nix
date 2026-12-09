{ config, pkgs, ... }:
{
  imports = [
    ../../home/terminal/kitty
    ../../users/ieu/home.nix
    ../../home/browsers/firefox.nix
  ];

  dconf.enable = true;
  dconf.settings = {
    "org/gnome/desktop/interface" = {
      enable-hot-corners = false;
    };
  };

  xdg.terminal-exec = {
    enable = true;
    settings = {
      default = [ "kitty.desktop" ];
    };
  };
}
