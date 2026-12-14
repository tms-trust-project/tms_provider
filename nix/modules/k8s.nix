{ inputs, ... }:
{
  imports = [ ./nixidy.nix ];
  config.perSystem = { pkgs, config, inputs', ... }:
    {
      config.packages = {
        nixidy = inputs'.nixidy.packages.default;
      };
      config.apps = {
        nixidy = {
          type = "app";
          program = "${config.packages.nixidy}/bin/nixidy";
        };
      };
      config.nixidyEnvs = inputs.nixidy.lib.mkEnvs {
        inherit pkgs;
        envs = {
          dev.modules = [
            {
              _module.args.perSystemConfig = config;
            }
            ./../env/dev.nix
          ];
        };
      };
    };
}



