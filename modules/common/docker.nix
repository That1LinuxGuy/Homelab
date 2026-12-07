
{ config, pkgs, ... }:

# Add docker compatibility

{
  virtualisation.spiceUSBRedirection.enable = true;
  virtualisation.docker.enable = true;

  environment.systemPackages = with pkgs; [
    docker
    docker-compose
    ibmcloud-cli
    awscli2
  ];
}
