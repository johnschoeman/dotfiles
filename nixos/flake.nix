{
  description = "NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    hyprland = {
      url = "github:hyprwm/Hyprland";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    claude-code = {
      url = "github:sadjow/claude-code-nix/b89e273";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    claude-desktop.url = "github:k3d3/claude-desktop-linux-flake";
    herdr.url = "github:herdrdev/herdr/v0.9.5";
  };

  outputs =
    inputs@{
      nixpkgs,
      hyprland,
      home-manager,
      claude-code,
      claude-desktop,
      herdr,
      ...
    }:
    {
      nixosConfigurations.framework = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.backupFileExtension = "backup";
            home-manager.extraSpecialArgs = {
              claude-code-pkg = claude-code.packages.x86_64-linux.claude-code;
              claude-desktop-pkg = claude-desktop.packages.x86_64-linux.claude-desktop-with-fhs;
              herdr-pkg = herdr.packages.x86_64-linux.default;
            };
            home-manager.users.john = {
              imports = [
                ./home/home.nix
              ];
            };
          }
          {
            programs.hyprland.enable = true;
            programs.hyprland.package = hyprland.packages.x86_64-linux.hyprland;
            programs.hyprland.portalPackage = hyprland.packages.x86_64-linux.xdg-desktop-portal-hyprland;
            programs.hyprland.withUWSM = true;
            programs.uwsm.enable = true;
          }
        ];
      };
    };
}
