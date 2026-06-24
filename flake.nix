{
  description = "3DP-Orderfront Haskell project";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
  };

  outputs = {nixpkgs, ...}: let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
  in {
    devShells.${system}.default = pkgs.mkShell {
      packages = [
        # Build tool
        pkgs.stack
        # Compiler (GHC 9.10.3 matches lts-24.46)
        pkgs.haskell.compiler.ghc9103
        # Code editor support
        pkgs.haskell-language-server
        pkgs.stylish-haskell

        # deps for stack packages
        # pkg-config required by digest-0.0.2.1
        pkgs.pkg-config
        # zlib C library required by zlib-0.7.1.1
        pkgs.zlib
      ];
    };
  };
}
