{
  description = "Yivi website development flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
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
      in
      {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            nodejs # Node
            hugo # Static site generator
          ];

          shellHook = ''
            # If the shell is Fish, start a new shell session
            if [[ "$SHELL" == *"fish"* ]]; then
              exec fish
            fi
          '';
        };
      }
    );
}
