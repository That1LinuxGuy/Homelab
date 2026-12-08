{ ... }:

## Run the upstream Vulkan image.
{
  systemd.tmpfiles.rules = [
    "d /var/lib/models 0755 root root -"
    "d /var/lib/models/flux 0755 root root -"
  ];

  virtualisation.oci-containers = {
    backend = "podman";
    containers.sd-server = {
      image = "ghcr.io/leejet/stable-diffusion.cpp@sha256:f75ed0c40b248f8161dbb4de94e1328d8865d298ed58d247fe6476219f03a900";
      pull = "missing";
      extraOptions = [
        "--device=/dev/dri"
        "--init"
        "--entrypoint=/sd-server"
      ];

      volumes = [
        "/var/lib/models/flux:/models:ro"
        "/var/lib/models/output:/output"
      ];

      ports = [ "0.0.0.0:1234:1234" ];
      cmd = [
        "--model-dir" "/models"
        "--output-dir" "/output"
        "--listen-ip" "0.0.0.0"
        "--listen-port" "1234"
        "--cors-origins" "http://raikou.spangled-vibes.ts.net:1234"
        "--backend" "diffusion=vulkan0,vae=vulkan0"
        "--conditioning-cache-size" "4"   # Experimental
        "--conv-direct" "on"              # Experimental
      ];
    };
  };
}
