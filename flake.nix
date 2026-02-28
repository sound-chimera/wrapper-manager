{
  description = "A tool for managing multiple Wrapper instances";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    wrapper = {
      url = "github:sound-chimera/wrapper/nix-support";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      wrapper,
    }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        system = system;
      };
      wrapperPkgs = wrapper.packages."${system}";
    in
    {

      packages.x86_64-linux.default = pkgs.callPackage ./default.nix { wrapper = wrapperPkgs.default; };

    };
}
