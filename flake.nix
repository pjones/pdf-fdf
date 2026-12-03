{
  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs =
    inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } (
      { self, ... }: {
        systems = [
          "x86_64-linux"
          "aarch64-darwin"
          "x86_64-darwin"
        ];

        perSystem =
          { pkgs, system, ... }:
          {
            packages.default = self.packages.${system}.pdf-fdf;

            packages.pdf-fdf = pkgs.callPackage ./default.nix { };

            checks = self.packages.${system};

            devShells.default = pkgs.mkShell {
              NIX_PATH = "nixpkgs=${pkgs.path}";
              nativeBuildInputs = with pkgs; [ ruby ];
            };
          };
      }
    );
}
