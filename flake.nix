# This flake builds the TMS Provider.

{
  description = "A Nix Flake for the TMS Provider";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    simple-flake.url = "github:waltermoreira/simple-flake";
    shell-utils.url = "github:waltermoreira/shell-utils";
    crane.url = "github:ipetkov/crane";
    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    flake-parts-website.url = "github:hercules-ci/flake.parts-website";
    nixidy.url = "github:arnarg/nixidy/latest";
    nix-oci.url = "github:Dauliac/nix-oci";
  };

  outputs = inputs@{ simple-flake, ... }:
    simple-flake.lib.mkFlake { inherit inputs; }
      {
        imports = [
          ./nix/modules
          ./nix/modules/documentation.nix
          ./nix/modules/k8s.nix
          inputs.shell-utils.flakeModule.default
          inputs.nix-oci.modules.flake.nix-oci 
          ./nix/config.nix
        ];
        config = {
          debug = true;
          systems = [ "x86_64-linux" "aarch64-linux" "aarch64-darwin" "x86_64-darwin" ];
        };
      };
}
