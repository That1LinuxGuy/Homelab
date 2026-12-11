{ pkgs, self, ... }:

{
  environment.systemPackages = with pkgs; [
    upscayl-ncnn
    vulkan-tools
    intel-gpu-tools
  ];
}
