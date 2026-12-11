{ config, pkgs, ... }:

# Configuration for functional laptop

{
  imports = [
    ./common/default.nix
    ./common/network.nix
    ./common/print.nix
    ./common/boot.nix
    ./common/docker.nix
    ./common/kernel.nix
    ./common/share.nix
    ./games/luanti.nix
    ./packages/unstable.nix
    ./cosmic/cosmic.nix
  ];
}
