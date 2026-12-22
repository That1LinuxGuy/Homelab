{ pkgs, self, inputs, ... }: 

# Any latest version packages I may need

{
  environment.systemPackages =  [
   inputs.inferzero-nix.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
