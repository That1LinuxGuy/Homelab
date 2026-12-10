{ config, lib, ... }:

let
  cfg = config.services.kokoro;
in
{
  options.services.kokoro = {
    enable = lib.mkEnableOption "the Kokoro-82M text-to-speech API";

    image = lib.mkOption {
      type = lib.types.str;
      default = "ghcr.io/remsky/kokoro-fastapi-cpu:v0.10.0";
      description = ''
        Kokoro-FastAPI CPU image. Models and voices are included in the image.
        Override with an image digest for immutable deployments.
      '';
    };

    listenAddress = lib.mkOption {
      type = lib.types.str;
      default = "127.0.0.1";
      example = "0.0.0.0";
      description = "Host IPv4 address on which to publish the API.";
    };

    port = lib.mkOption {
      type = lib.types.port;
      default = 8880;
      description = "Host port for the API and web interface.";
    };

    openFirewall = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = ''
        Open the API TCP port in the host firewall. The API has no authentication;
        expose it only to trusted networks or behind an authenticated proxy.
      '';
    };

    environment = lib.mkOption {
      type = lib.types.attrsOf lib.types.str;
      default = { };
      example = { API_LOG_LEVEL = "DEBUG"; };
      description = "Additional Kokoro-FastAPI environment variables (not secrets).";
    };
  };

  config = lib.mkIf cfg.enable {
    virtualisation.oci-containers = {
      backend = lib.mkDefault "podman";
      containers.kokoro = {
        image = cfg.image;
        autoStart = true;
        ports = [ "${cfg.listenAddress}:${toString cfg.port}:8880" ];
        environment = cfg.environment // {
          HOST = "0.0.0.0";
          PORT = "8880";
          USE_GPU = "false";
        };
        extraOptions = [ "--init" ];
      };
    };

    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
  };
}
