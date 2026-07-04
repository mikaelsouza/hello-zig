{
  description = "A reproducible Zig development environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
  };

  outputs =
    { self, nixpkgs }:
    let
      system = "aarch64-darwin";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = [
          pkgs.zig
          pkgs.zls
        ];
        shellHook = ''
          echo "Zig workspace activated!"
        '';
      };
    };
}
