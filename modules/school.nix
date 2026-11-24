{ config, pkgs, ... }:

# Configuration for functional school devices

{
  imports = [
    ./common/default.nix
    ./common/network.nix
    ./common/print.nix
    ./common/kernel.nix
    ./common/boot.nix
    ./common/docker.nix
    ./cosmic/cosmic.nix
<<<<<<< HEAD
    ./games/luanti.nix
=======
    ./packages/unstable.nix
>>>>>>> 344255e (add winboat)
    ./cac-card/cac.nix
  ];
}
