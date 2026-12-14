{ perSystemConfig, ... }:
{
  nixidy.target.repository = "file:///tmp/${perSystemConfig.tms-provider.source_kind}";
  nixidy.target.branch = "main";
  nixidy.target.rootPath = "./manifests/dev";

  applications.nginx2 = {
    namespace = "nginx";
    createNamespace = true;

    resources = {
      # Deployment with ConfigMap volume
      deployments.nginx.spec = {
        replicas = 2;
        selector.matchLabels.app = "nginx";
        template = {
          metadata.labels.app = "nginx";
          spec = {
            containers.nginx = {
              image = "nginx:1.25.1";
              ports.http.containerPort = 80;
              volumeMounts."/usr/share/nginx/html".name = "html";
            };
            volumes.html.configMap.name = "nginx-html";
          };
        };
      };

      # Service
      services.nginx.spec = {
        type = "NodePort";
        selector.app = "nginx";
        ports.http.port = 80;
      };

      # ConfigMap with HTML content
      configMaps.nginx-html.data."index.html" = ''
        <!DOCTYPE html>
        <html>
          <body>
            <h1>Hello from nixidy!</h1>
          </body>
        </html>
      '';
    };
  };
}
