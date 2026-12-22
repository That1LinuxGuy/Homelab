{
  description = "Master flake to manage host machines configurations";

  inputs = {
    # NixOS official package source
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    # NixOS unstable package source
    unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    determinate.url = "https://flakehub.com/f/DeterminateSystems/determinate/*";

    # llm-agents numatide
    pi = {
      url = "github:numtide/llm-agents.nix";
      inputs.nixpkgs.follows = "unstable";
    };

    hermes-agent.url = "github:NousResearch/hermes-agent";

    inferzero-nix.url = "github:That1LinuxGuy/inferzero-nix";

    # NixOS Home Manager
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, ... }@inputs: {
    
    nixosConfigurations = {

      # master node | pokedex 001
      bulbasaur = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./hosts/bulbasaur/bulbasaur.nix
          ./modules/master.nix
        ];
      };

      # server node | pokedex 004
      squirtle = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./hosts/squirtle/squirtle.nix
          ./modules/server.nix
        ];
      };

      # server node | pokedex 007
      charmander = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./hosts/charmander/charmander.nix
          ./modules/server.nix
        ];
      };

      # work laptop | pokedex 025
      pikachu = nixpkgs.lib.nixosSystem { 
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/pikachu/pikachu.nix
          ./modules/laptop.nix
          ./modules/cac-card/cac.nix
          inputs.home-manager.nixosModules.home-manager
        ];
      };
 
      # work laptop | pokedex 243
      raikou = nixpkgs.lib.nixosSystem { 
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/raikou/raikou.nix
          ./modules/laptop.nix
          ./modules/cac-card/cac.nix
          ./modules/llama/sd-server.nix
          ./modules/llama/kokoro.nix
          ./modules/packages/inferzero.nix
          inputs.home-manager.nixosModules.home-manager
          inputs.determinate.nixosModules.default
        ];
      };

      # School 1 | pokedex 133
      eevee = nixpkgs.lib.nixosSystem { 
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/eevee/eevee.nix
          ./modules/school.nix
          inputs.home-manager.nixosModules.home-manager
        ];
      };
      
      # School 2 | pokedex 134
      vaporeon = nixpkgs.lib.nixosSystem { 
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/vaporeon/vaporeon.nix
          ./modules/school.nix
          inputs.home-manager.nixosModules.home-manager
        ];
      };

      # School 3 | pokedex 135
      jolteon = nixpkgs.lib.nixosSystem { 
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/jolteon/jolteon.nix
          ./modules/school.nix
          inputs.home-manager.nixosModules.home-manager
        ];
      };

      # LLM machine | need a pokemon name
      hermes = nixpkgs.lib.nixosSystem { 
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/hermes/hermes.nix
          ./modules/server.nix
          ./modules/llama/llama-cpp.nix
          inputs.hermes-agent.nixosModules.default
          inputs.home-manager.nixosModules.home-manager
        ];
      };
      
    };

    homeConfigurations = {
      #ARM Chromebook | pokedex 029
      "mcallen@nidoran" = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.aarch64-linux;
	extraSpecialArgs = {inherit inputs; };
	modules = [
	  ./hosts/nidoran/home.nix
	];
      };
    };
  };
}
