# TODO make build shell
{
  description = "build flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        system = "x86_64-linux";
        config.allowUnfree = true;
      };
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        nativeBuildInputs = [
          pkgs.zig
          pkgs.raylib
          pkgs.libX11
          pkgs.libXcursor
          pkgs.libXext
          pkgs.libXfixes
          pkgs.libXi
          pkgs.libXinerama
          pkgs.libXrandr
          pkgs.libXrender
          pkgs.libGL
        ];
        shellHook = ''
          echo ok
        '';
      };
    };
}
