{ config, pkgs, ... }:

# Configuration for K3S master node

{
  imports = [
    ./common/kubernetes.nix
    ./k3s/k3s-server.nix
    ./k3s/extras.nix
  ];
}
