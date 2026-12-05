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
      ];

      volumes = [
        "/var/lib/models/flux:/models:ro"
      ];

      ports = [ "127.0.0.1:1234:1234" ];
      cmd = [
        "--model-dir" "/models"
        "--listen-ip" "0.0.0.0"
        "--listen-port" "1234"
      ];
    };
  };
}
