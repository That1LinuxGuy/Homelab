{ config, pkgs, inputs, ... }:

{
  imports = [
    ./alacritty.nix
    ./vim.nix
    ./bash.nix
    ./ssh.nix
    ./pi.nix
    ./fonts.nix
 ];

  home.username = "mcallen";
  home.homeDirectory = "/home/mcallen";
  home.stateVersion = "26.05";
  home.sessionVariables = {
    EDITOR = "vim";
    FLAKE = "$HOME/Projects/homelab";
  }; 

  home.packages = with pkgs; [
    # Windows VM stuff
    spice-gtk
    virt-viewer

    # Basics
    newelle
    localsend
    brave
    simple-scan
    zoom-us
    vesktop

    # photos
    switcheroo
    upscayl
    loupe
    mpvpaper

    # gaming stuff
    retroarch-free
    pcsx2
    luanti
    moonlight-qt

    # dev tools
    wget
    hugo
    kubectl
    fluxcd
    terraform
    opentofu
    python313Packages.huggingface-hub
  ];
}
