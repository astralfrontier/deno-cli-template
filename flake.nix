{
  description = "A command line tool powered by Deno";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        projectname = "deno-cli-template";
      in
      {
        packages.default = pkgs.stdenvNoCC.mkDerivation {
          name = projectname;
          nativeBuildInputs = [
            pkgs.deno
          ];
          src = self;
          buildPhase = ''
            deno compile main.ts
            
          '';
          installPhase = ''
            mkdir $out
            cp $name $out/
          '';
        };
        devShell = pkgs.mkShell {
          name = projectname;
          packages = [
            pkgs.deno
          ];
        };
      }
    );
}