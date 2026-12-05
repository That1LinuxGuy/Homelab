{ lib, pkgs, ... }:

## Stable Diffusion.cpp image generation with Vulkan acceleration on Intel GPU

let
  dataDir = "/var/lib/models/flux";
  stableDiffusion = pkgs.stable-diffusion-cpp-vulkan;
in
{
  users.groups.stable-diffusion = { };

  users.users.stable-diffusion = {
    isSystemUser = true;
    group = "stable-diffusion";
    # Vulkan/DRM access. hardware.graphics creates this group on NixOS.
    extraGroups = [ "render" ];
  };

  systemd.tmpfiles.rules = [
    "d /var/lib/models 0755 root root -"
    "d ${dataDir} 0750 stable-diffusion render -"
  ];

  environment.systemPackages = [ stableDiffusion ];

  systemd.services.stable-diffusion = {
    description = "Stable Diffusion.cpp image generation server";
    wantedBy = [ "multi-user.target" ];
    after = [ "network-online.target" ];
    wants = [ "network-online.target" ];

    serviceConfig = {
      User = "stable-diffusion";
      Group = "stable-diffusion";
      SupplementaryGroups = [ "render" ];
      WorkingDirectory = dataDir;
      ExecStart = lib.escapeShellArgs [
        "${stableDiffusion}/bin/sd-server"
        "--model-dir" dataDir
        "--listen-ip" "127.0.0.1"
        "--listen-port" "8188"
        "--log-level" "info"
        "--color"
      ];
      Restart = "on-failure";
      RestartSec = 5;
    };
  };
}
