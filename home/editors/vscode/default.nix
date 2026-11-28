{ config, pkgs, ... }:
let
  mkSymlink = config.lib.file.mkOutOfStoreSymlink;
in
{
  programs.vscode = {
    enable = true;
    package = pkgs.vscode.fhs;

    # profiles.default.extensions = with pkgs.vscode-extensions; [
    #   jnoortheen.nix-ide
    #   ms-ceintl.vscode-language-pack-zh-hans
    # ];

    # profiles.scala.extensions = with pkgs.vscode-extensions; [
    #   scala-lang.scala
    #   scalameta.metals
    #   ms-ceintl.vscode-language-pack-zh-hans
    # ];

    # profiles.verilog.extensions = with pkgs.vscode-extensions; [
    #   mkhl.direnv
    #   mshr-h.veriloghdl
    #   ms-ceintl.vscode-language-pack-zh-hans
    # ];
  };

  xdg.configFile."Code/User/settings.json".source = mkSymlink
    "${config.home.homeDirectory}/nix-config/home/editors/vscode/settings.json";
}
