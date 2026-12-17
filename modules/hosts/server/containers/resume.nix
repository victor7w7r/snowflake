{ containers, ... }:
{
  den.aspects.server.containers.nixos = {
    networking.firewall.allowedTCPPorts = [ 4000 ];

    containers.resume = containers.lib.call {
      ip = "15";
      name = "resume";

      forwardPorts = [
        {
          containerPort = 3000;
          hostPort = 4000;
          protocol = "tcp";
        }
      ];

      bindMounts = {
        "/opt/db" = {
          hostPath = "/nix/persist/containers/resume/db";
          isReadOnly = false;
        };
        "/opt/resume" = {
          hostPath = "/nix/persist/containers/resume/data";
          isReadOnly = false;
        };

      };

      rules = [
        "d /opt/db 0755 1000 1000 -"
        "d /opt/resume 0755 1000 1000 -"
      ];

      secrets.resume-env.file = ../../secrets/resume-env.age;

      containers = config: {
        postgres = {
          image = "postgres:19";
          autoStart = true;
          environmentFiles = [ config.age.secrets.resume-env.path ];
          environment = {
            POSTGRES_DB = "postgres";
            POSTGRES_USER = "postgres";
          };
          cmd = [
            "-c"
            "listen_addresses=127.0.0.1"
          ];
          volumes = [ "/opt/db:/var/lib/postgresql" ];
          extraOptions = [ "--network=host" ];
        };

        reactive-resume = {
          image = "amruthpillai/reactive-resume:latest";
          autoStart = true;
          dependsOn = [ "postgres" ];
          environmentFiles = [ config.age.secrets.resume-env.path ];
          volumes = [ "/opt/resume:/app/data" ];
          extraOptions = [ "--network=host" ];
        };
      };
    };
  };
}
