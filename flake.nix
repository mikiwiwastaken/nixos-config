{
  description = "Portable NixOS and Home Manager configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { nixpkgs, home-manager, ... }:
    let
      inherit (nixpkgs) lib;

      # Change this once, it propagates everywhere
      username = "mikiwi";

      # One entry per NixOS machine
      hosts = {
        laptop = "x86_64-linux";
        desktop = "x86_64-linux";
        nvidia = "x86_64-linux";
        vm = "x86_64-linux";
      };

      # Targets for standalone Home Manager (non-NixOS)
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];

      forAllSystems = lib.genAttrs systems;

      mkHost =
        hostName: system:
        lib.nixosSystem {
          specialArgs = { inherit username hostName; };
          modules = [
            { nixpkgs.hostPlatform = system; }
            ./hosts/common
            ./hosts/${hostName}
            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                backupFileExtension = "bak";
                extraSpecialArgs = { inherit username; };
                users.${username}.imports = [ ./home ];
              };
            }
          ];
        };

      mkHome =
        system:
        home-manager.lib.homeManagerConfiguration {
          pkgs = import nixpkgs {
            inherit system;
            config.allowUnfree = true;
          };
          extraSpecialArgs = { inherit username; };
          modules = [ ./home ];
        };
    in
    {
      nixosConfigurations = lib.mapAttrs mkHost hosts;

      # Usage: home-manager switch --flake .#user@x86_64-linux
      homeConfigurations = lib.listToAttrs (
        map (system: lib.nameValuePair "${username}@${system}" (mkHome system)) systems
      );

      formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt-tree);
    };
}
