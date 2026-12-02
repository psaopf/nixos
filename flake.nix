{
  description = "p's NixOS machines (desktop + laptop)";

  inputs = {
    # Rolling release.
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    # Home Manager master tracks unstable.
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Latest OpenCode v2 desktop, repackaged from upstream release artifacts.
    opencode-flake.url = "github:vsgoulart/opencode-flake";
  };

  outputs = { self, nixpkgs, home-manager, opencode-flake, ... }:
    let
      # Config name must equal networking.hostName so a bare
      # `nixos-rebuild switch --flake /etc/nixos` picks the right one.
      mkHost = name: nixpkgs.lib.nixosSystem {
        modules = [
          home-manager.nixosModules.home-manager

          ({ pkgs, ... }: {
            # OpenCode 2 desktop GUI. Launcher entry: "OpenCode 2".
            environment.systemPackages = [
              opencode-flake.packages.${pkgs.stdenv.hostPlatform.system}.opencode-desktop-v2
            ];
          })

          ./hosts/${name}
        ];
      };
    in {
      nixosConfigurations = {
        desktop = mkHost "desktop";
        laptop  = mkHost "laptop";
      };
    };
}