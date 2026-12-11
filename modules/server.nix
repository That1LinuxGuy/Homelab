{ config, pkgs, ... }:

# Configuration for K3S master node

{
  imports = [
    ./common/default.nix
    ./common/network.nix
    ./common/kubernetes.nix
    ./common/share.nix
    ./k3s/k3s-server.nix
    ./k3s/extras.nix
    ./llama/sd-server.nix
  ];
}
