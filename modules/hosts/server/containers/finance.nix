{ containers, ... }: {
  den.aspects.server.containers.nixos = {
    networking.firewall.allowedTCPPorts = [ 8005 ];

    containers.finance = containers.lib.call {
      ip = "16";
      name = "finance";

      forwardPorts = [
        {
          containerPort = 8080;
          hostPort = 8005;
          protocol = "tcp";
        }
      ];

      bindMounts = {
        "/opt/finance" = {
          hostPath = "/nix/persist/containers/finance/data";
          isReadOnly = false;
        };
        "/opt/db" = {
          hostPath = "/nix/persist/containers/finance/db";
          isReadOnly = false;
        };
      };

      rules = [
        "d /opt/finance 0755 1000 1000 -"
        "d /opt/db 0755 1000 1000 -"
      ];

      secrets = {
        firefly-env.file = ../secrets/firefly-env.age;
        firefly-db-env.file = ../secrets/firefly-db-env.age;
      };

      containers = config: {
        db = {
          image = "mariadb:lts";
          autoStart = true;
          environmentFiles = [ config.age.secrets.firefly-db-env.path ];
          cmd = [ "--bind-address=127.0.0.1" ];
          volumes = [ "/opt/db:/var/lib/mysql" ];
          extraOptions = [ "--network=host" ];
        };

        app = {
          image = "fireflyiii/core:latest";
          autoStart = true;
          dependsOn = [ "db" ];
          environmentFiles = [ config.age.secrets.firefly-env.path ];
          volumes = [ "/opt/finance:/var/www/html/storage/upload" ];
          extraOptions = [
            "--network=host"
            "--stop-signal=SIGINT"
          ];
        };

        cron = {
          image = "alpine";
          autoStart = true;
          dependsOn = [ "app" ];
          environmentFiles = [ config.age.secrets.firefly-env.path ];
          cmd = [
            "sh"
            "-c"
            "apk add tzdata && (ln -s /usr/share/zoneinfo/$TZ /etc/localtime || true) && echo \"0 3 * * * wget -qO- http://127.0.0.1:8080/api/v1/cron/$STATIC_CRON_TOKEN;echo\" | crontab - && exec crond -f -L /dev/stdout"
          ];
          extraOptions = [
            "--network=host"
            "--init"
          ];
        };
      };
    };
  };
}
