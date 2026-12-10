{
  description = "Drew's Nix configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-26.11";
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/nix-darwin-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixos-wsl = {
      url = "github:nix-community/NixOS-WSL/main";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # Rex's personal server on WSL. Not following nixpkgs, so its binary
    # cache still matches
    rex.url = "https://pkgs.superlogical.com/rex/nix/stable.tar.gz";
    # For the odd package that stable hasn't caught up with yet
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      nixpkgs,
      home-manager,
      nix-darwin,
      nixos-wsl,
      ...
    }:
    let
      systems = [
        "aarch64-darwin"
        "x86_64-linux"
      ];
      forAllSystems = nixpkgs.lib.genAttrs systems;

      # Home-manager as a module of the system configuration, so one rebuild
      # applies both. `user` gets the shared modules plus the host's own.
      homeFor = user: hostHome: {
        home-manager = {
          # Use the system's nixpkgs, and install into
          # /etc/profiles/per-user rather than ~/.nix-profile
          useGlobalPkgs = true;
          useUserPackages = true;
          extraSpecialArgs = { inherit inputs; };
          users.${user}.imports = [
            ./home
            hostHome
          ];
        };
      };
    in
    {
      darwinConfigurations.mac-mini = nix-darwin.lib.darwinSystem {
        modules = [
          ./hosts/mac-mini/darwin.nix
          home-manager.darwinModules.home-manager
          (homeFor "drew" ./hosts/mac-mini/home.nix)
        ];
      };

      # Named after the WSL image's default hostname, so
      # `nixos-rebuild --flake .` picks it without a #name
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          nixos-wsl.nixosModules.default
          ./hosts/wsl/configuration.nix
          home-manager.nixosModules.home-manager
          (homeFor "nixos" ./hosts/wsl/home.nix)
        ];
      };

      formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt-tree);
    };
}
