# For all the options available for this module, please run
# 
#    nix run .#docs-serve
#
{
  perSystem.tms-provider = {
    version = "0.1.0";
    jwt_issuers = [
      "https://dev.develop.tapis.io/v3/tokens"
      "http://localhost:8080"
      "https://tacc.tapis.io/v3/tokens"
    ];
    RUST_LOG = "debug";
    port = 9001;
  };
}
