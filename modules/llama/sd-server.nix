{ pkgs, ... :

## Build the upstream SYCL server for raikou's CPU, not GitHub's build runner.
let
  image = "localhost/sd-cpp:sycl";
  revision = "b853093c2796b10a2faceef90daeb9630d013e05";
  buildImage = pkgs.writeShellScript "build-sd-server-image" ''
    set -euo pipefail
    export PATH=${pkgs.lib.makeBinPath [ pkgs.git pkgs.podman pkgs.coreutils ]}:$PATH
    src=$(mktemp -d)
    trap 'rm -rf "$src"' EXIT
    git -C "$src" init
    git -C "$src" remote add origin https://github.com/leejet/stable-diffusion.cpp.git
    git -C "$src" fetch --depth 1 origin ${revision}
    git -C "$src" checkout --detach FETCH_HEAD
    git -C "$src" submodule update --init --recursive --depth 1
    podman build --pull=always --tag ${image} --file ${./Dockerfile.sycl} "$src"
  '';
in
{
  systemd.tmpfiles.rules = [
    "d /var/lib/models 0755 root root -"
    "d /var/lib/models/flux 0755 root root -"
  ];

  systemd.services.sd-server-image = {
    description = "Build portable stable-diffusion.cpp SYCL image";
    wantedBy = [ "multi-user.target" ];
    wants = [ "network-online.target" ];
    after = [ "network-online.target" ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      TimeoutStartSec = "infinity";
      ExecStart = buildImage;
    };
  };

  systemd.services.podman-sd-server = {
    requires = [ "sd-server-image.service" ];
    after = [ "sd-server-image.service" ];
  };

  virtualisation.oci-containers = {
    backend = "podman";
    containers.sd-server = {
      image = image;
      pull = "never";
      extraOptions = [
        "--device=/dev/dri"
        "--init"
        "--entrypoint=/sd-server"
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
