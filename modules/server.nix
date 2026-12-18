{ config, pkgs, ... }:

# Configuration for K3S master node

{
  imports = [
    ./common/default.nix
    ./common/network.nix
    ./common/share.nix
  ];
}
