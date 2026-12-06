{ ... }:

## Test the older upstream SYCL image already present in root's Podman store.
{
  systemd.tmpfiles.rules = [
    "d /var/lib/models 0755 root root -"
    "d /var/lib/models/flux 0755 root root -"
  ];

  virtualisation.oci-containers = {
    backend = "podman";
    containers.sd-server = {
      image = "28e17f34a7f1"; # upstream revision 6f3aac65c75655a78a07201433b9410a669f3040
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
