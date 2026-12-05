{ ... }:

## ComfyUI image generation with Intel XPU acceleration on raikou

{
  nixpkgs.overlays = [
    (final: prev: {
      pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
        (pythonFinal: pythonPrev: {
          valkey = pythonPrev.valkey.overridePythonAttrs (_: { doCheck = false; });
          # lz4's test suite exhausts available memory while building ComfyUI.
          lz4 = pythonPrev.lz4.overridePythonAttrs (_: { doCheck = false; });
        })
      ];
    })
  ];

  services.comfyui = {
    enable = true;
    gpuSupport = "xpu";
    listenAddress = "127.0.0.1";
    port = 8188;
    dataDir = "/var/lib/models/flux";
  };
}
