{
  nixConfig = {
    substituters = [
      "https://nixoscache.clorine.ru"
    ];
  };
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    yandex-browser = { 
      url = "github:miuirussia/yandex-browser.nix"; 
      inputs.nixpkgs.follows = "nixpkgs"; 
    };

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    helium = {
      url = "github:schembriaiden/helium-browser-nix-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nixpkgs-unstable, home-manager, yandex-browser, zen-browser, helium, ... }@inputs: {
    nixosConfigurations = {
      nixos-nd1 = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./specific/nixos-nd1
          ./modules

  	      { nixpkgs.config.allowUnfree = true; }

  	      home-manager.nixosModules.home-manager {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.nd1 = import ./home.nix;
          }

          {
            environment.systemPackages = [
              zen-browser.packages.x86_64-linux.default
              helium.packages.x86_64-linux.default
            ];
          }
        ];
        specialArgs = { inherit inputs;
          pkgs-unstable = import nixpkgs-unstable {
            system = "x86_64-linux";
            config.allowUnfree = true;
          };
        };
      };
      nixos-nd1-mobile = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./specific/nixos-nd1-mobile
          ./modules

  	      { nixpkgs.config.allowUnfree = true; }

  	      home-manager.nixosModules.home-manager {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.nd1 = import ./home.nix;
          }
        ];
        specialArgs = { inherit inputs;
          pkgs-unstable = import nixpkgs-unstable {
            system = "x86_64-linux";
            config.allowUnfree = true;
          };
        };
      };
    };
  };
}
