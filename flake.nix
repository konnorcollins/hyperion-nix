{
  description = "Hyprland + Caelestia (for a laptop)";

  inputs = {
    # This is pointing to an unstable release.
    # If you prefer a stable release instead, you can this to the latest number shown here: https://nixos.org/download
    # i.e. nixos-24.11
    # Use `nix flake update` to update the flake to the latest revision of the chosen release channel.
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";


    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    caelestia-shell = {
      url = "github:caelestia-dots/shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs = inputs@{ self, nixpkgs, caelestia-shell, ... }: 
    let
      system = "x86_64-linux";
      lib = nixpkgs.lib;
    in {
      # NOTE: 'nixos' is the default hostname
      nixosConfigurations.hyperion = lib.nixosSystem {
        specialArgs = { inherit inputs system; };
        modules = [
          inputs.home-manager.nixosModules.default 
          ./configuration.nix 
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.backupFileExtension = "backup";
            home-manager.sharedModules = [ inputs.caelestia-shell.homeManagerModules.default  ];
            home-manager.users.lasquadra = {
              imports = [ 
                ./home.nix 
                ./caelestia.nix
                ./steam.nix
                ./vscode.nix
              ];
            };
          }
        ];
      };
    };
}

