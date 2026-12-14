{ lib, flake-parts-lib, ... }:
let
  inherit (lib)
    mkOption
    types
    ;
  inherit (flake-parts-lib)
    mkTransposedPerSystemModule
    ;
in
mkTransposedPerSystemModule {
  name = "nixidyEnvs";
  option = mkOption {
    type = types.lazyAttrsOf types.anything;
    default = { };
    description = ''
      Nixidy Environments
    '';
  };
  file = ./nixidy.nix;
}