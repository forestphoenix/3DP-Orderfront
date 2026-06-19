{
  description = "3DP-Orderfront Haskell project";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.11";
  };

  outputs = {nixpkgs, ...}: let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
  in {
    devShells.${system}.default = pkgs.mkShell {
      packages = [
        # Build tool
        pkgs.stack
        # Compiler (GHC 9.6.6 matches lts-24.11)
        pkgs.haskell.compiler.ghc966
        # Code editor support
        pkgs.haskell-language-server
        pkgs.stylish-haskell
      ];


    };
  };
}
