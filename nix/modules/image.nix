{ lib, config, ... }:
let
  topConfig = config;
in
{
  options = {
    oci-registry = {
      registry = lib.mkOption {
        type = lib.types.str;
        default = "docker.io";
        description = "Which registry to use for pushing images";
      };
      user = lib.mkOption {
        type = lib.types.str;
        default = "noname";
        description = "User with permissions to push to the registry";
      };
    };
  };

  config.oci.enabled = true;

  config.perSystem = { config, pkgs, ... }:
    let
      image = pkgs.dockerTools.buildLayeredImage {
        name = "${topConfig.oci-registry.user}/tms-provider";
        tag = config.tms-provider.git_commit;
        contents = [
          config.packages.default
          pkgs.bash
          pkgs.httpie
          pkgs.coreutils-full
          pkgs.openconnect
        ];
        config.Cmd = [ "${config.packages.default}/bin/tms-provider" ];
      };
    in
    {
      packages = {
        inherit image;
      };
      oci.containers.tms-provider = {
        name = "${topConfig.oci-registry.user}/tms-provider";
        package = config.packages.default;
        entrypoint = [ "${config.packages.default}/bin/tms-provider" ];
        tag = config.tms-provider.git_commit;
        push = true;
        inherit (topConfig.oci-registry) registry;
      };
    };
}
