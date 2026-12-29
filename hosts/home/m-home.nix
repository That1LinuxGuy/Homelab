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

  systemd.user.services.mpvpaper = {
    Unit = {
      Description = "Video Wallpaper";
      PartOf = [ "cosmic-session.target" ];
      StartLimitIntervalSec = 0;
    };
  
    Service = {
      ExecStart = ''${pkgs.mpvpaper}/bin/mpvpaper -vs -a full -o "no-audio loop" ALL ${config.home.homeDirectory}/Videos/movie.mp4'';
      Restart = "always";
      RestartSec = 1;
    };
  
    Install.WantedBy = [ "cosmic-session.target" ];
  };
}
