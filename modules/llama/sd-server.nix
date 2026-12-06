{ ... }:

## Stable Diffusion.cpp SYCL server in the upstream Intel oneAPI container

{
  virtualisation.oci-containers = {
    backend = "podman";
    containers.sd-server = {
      image = "ghcr.io/leejet/stable-diffusion.cpp:master-sycl";
      pull = "always";
      extraOptions = [
        "--device=/dev/dri"
        "--init"
        "--entrypoint=/sd-server"
        "--vae-tiling"
      ];

      volumes = [
        "/var/lib/models/flux:/models:ro"
      ];

      ports = [ "0.0.0.0:1234:1234" ];
      cmd = [
        "--model-dir" "/models"
        "--listen-ip" "0.0.0.0"
        "--listen-port" "1234"
        "--cors-origins" "http://raikou.spangled-vibes.ts.net:1234"
      ];
    };
  };
}
