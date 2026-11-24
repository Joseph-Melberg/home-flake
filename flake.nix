{
  description = "My new home";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixvim.url = "github:nix-community/nixvim";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      # The `follows` keyword in inputs is used for inheritance.
      # Here, `inputs.nixpkgs` of home-manager is kept consistent with
      # the `inputs.nixpkgs` of the current flake,
      # to avoid problems caused by different versions of nixpkgs.
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      nixvim,
      ...
    }:
    {
      inherit self;
      nixosConfigurations.lappy = nixpkgs.lib.nixosSystem {
        modules = [
          { config._module.args = { flake = self; };}
          ./configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.jbmelberg = import ./home.nix;
	          home-manager.sharedModules = 
            [
              nixvim.homeModules.nixvim 
            ];
          }
        ];
      };
      nixosConfigurations.gaming = nixpkgs.lib.nixosSystem {
        modules = [
          { config._module.args = { flake = self; };}
          ./configuration.nix
	  ./gaming/hardware-configuration.nix
	  ./gaming/specifics.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.jbmelberg = import ./home.nix;
	          home-manager.sharedModules = 
            [
              nixvim.homeModules.nixvim 
            ];
          }
	  
        ];
      };
    };
}
