
{ ... }:

## Run the upstream Vulkan image.
{
  systemd.tmpfiles.rules = [
    "d /var/lib/models 0755 root root -"
    "d /var/lib/models/gemma 0755 root root -"
  ];
  
  virtualisation.oci-containers = {
    backend = "podman";
  
    containers.llama-server = {
      image = "ghcr.io/ggml-org/llama.cpp:server-vulkan";
      pull = "missing";
      autoStart = true;
  
      extraOptions = [
        "--device=/dev/dri"
        "--init"
      ];

      volumes = [
        "/var/lib/models/gemma:/models:ro"
      ];
  
      ports = [ "0.0.0.0:8888:8888" ];
  
      cmd = [
        "--model" "/models/gemma-4-26B-IQ4_NL.gguf"
        "--alias" "gemma-4-26b-a4b"
        "--host" "0.0.0.0"
        "--port" "8888"
        "--cpu-moe"
        "--no-kv-offload"
        "--cache-type-k" "q8_0"
        "--cache-type-v" "q8_0"
        "--ctx-size" "65536"
        # Limit prompt-processing scratch VRAM without shrinking the context.
        "--ubatch-size" "128"
        "--jinja"
        "--flash-attn" "auto"
        "--parallel" "1"
      ];
    };
  };
}
