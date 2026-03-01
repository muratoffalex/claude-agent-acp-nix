{
  description = "Nix package for claude-agent-acp";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        package = pkgs.callPackage ./package.nix { };
      in
      {
        packages = {
          default = package;
          claude-agent-acp = package;
        };

        apps = {
          default = {
            type = "app";
            program = "${package}/bin/claude-agent-acp";
          };
        };

        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            nixfmt
            nix-prefetch-git # nix-prefetch-git https://github.com/zed-industries/claude-agent-acp --rev vX.Y.Z
          ];
        };
      }
    );
}
