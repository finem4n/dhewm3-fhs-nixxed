# Sources:
# https://ryantm.github.io/nixpkgs/build-helpers/special/fhs-environments/ 

{
  description = "dhewm3 FHS environment";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };

      dhewm3FHS = pkgs.buildFHSEnv {
        name = "dhewm3-fhs-nix";

        targetPkgs = pkgs: with pkgs; [
          openal
          curl
          SDL2
        ];

        runScript = "bash";
      };

    in {
      devShells.${system}.default = dhewm3FHS.env;
    };
}
