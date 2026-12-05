{ pkgs, ... }:

## Stable Diffusion.cpp SYCL server in the upstream Intel oneAPI container

let
  dataDir = "/var/lib/models/flux";
  image = "localhost/sd-cpp:sycl";
  podman = "${pkgs.podman}/bin/podman";
in
{
  virtualisation.podman.enable = true;

  systemd.tmpfiles.rules = [
    "d /var/lib/models 0755 root root -"
    "d ${dataDir} 0755 root root -"
  ];

  # Build the current upstream SYCL image. Restart this unit to pull and build
  # a newer upstream revision.
  systemd.services.sd-server-image = {
    description = "Build the stable-diffusion.cpp SYCL image";
    wantedBy = [ "multi-user.target" ];

    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      TimeoutStartSec = "infinity";
      ExecStart = "${podman} build --pull=always --tag ${image} --file docker/Dockerfile.sycl https://github.com/leejet/stable-diffusion.cpp.git";
    };
  };

  systemd.services.sd-server = {
    description = "Stable Diffusion.cpp SYCL server";
    wantedBy = [ "multi-user.target" ];
    wants = [ "network-online.target" ];
    after = [ "network-online.target" "sd-server-image.service" ];
    requires = [ "sd-server-image.service" ];

    serviceConfig = {
      ExecStart = "${podman} run --rm --replace --name sd-server --device /dev/dri -p 127.0.0.1:8188:8188 -v ${dataDir}:/models:Z --entrypoint /sd-server ${image} --model-dir /models --listen-ip 0.0.0.0 --listen-port 8188 --log-level info";
      ExecStop = "${podman} stop --time 10 sd-server";
      Restart = "on-failure";
      RestartSec = 5;
      TimeoutStopSec = 20;
    };
  };
}
