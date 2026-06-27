{ config, pkgs, ... }:

{
  home.username = "nononoexe";
  home.homeDirectory = "/home/nononoexe";
  home.stateVersion = "26.05";

  imports = [
    ./modules/git.nix
    ./modules/neovim.nix
    ./modules/shell.nix
    ./modules/btop.nix
    ./modules/yazi.nix
  ];

  home.packages = with pkgs; [
    home-manager
    gh
    ghostscript
    imagemagick
    jdk
    texlive.combined.scheme-full
    tree
    unzip
    uv
    zip
  ];
}
