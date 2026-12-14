{ inputs, ... }: {
  imports = [
    ./rust.nix
    ./shell.nix
    ./tms-provider.nix
    ./image.nix
    inputs.nix-oci.modules.flake.nix-oci
  ];
}
