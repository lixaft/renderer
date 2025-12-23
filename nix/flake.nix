{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = {nixpkgs, ...}: let
    inherit (nixpkgs) lib;

    systems = [
      "aarch64-darwin"
      "aarch64-linux"
      "x86_64-darwin"
      "x86_64-linux"
    ];

    allSystems = fn: lib.genAttrs systems (system: fn nixpkgs.legacyPackages.${system});
  in {
    formatter = allSystems (pkgs: pkgs.alejandra);

    devShells = allSystems (pkgs: {
      default = import ./shell.nix {inherit pkgs;};
    });
  };
}
