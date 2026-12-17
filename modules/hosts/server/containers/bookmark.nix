{ containers, ... }: {
  den.aspects.server.containers.nixos = {
    networking.firewall.allowedTCPPorts = [ 9091 ];
    containers.bookmark = containers.lib.call {
      hasOwnership = false;
      ip = "12";
      name = "bookmark";

      forwardPorts = [
        {
          containerPort = 9090;
          hostPort = 9091;
          protocol = "tcp";
        }
      ];

      bindMounts = {
        "/opt/linkding" = {
          hostPath = "/nix/persist/containers/bookmark/data";
          isReadOnly = false;
        };
      };

      rules = [ "d /opt/linkding 0755 1000 1000 -" ];

      #docker exec -it linkding python manage.py createsuperuser --username=joe --email=joe@example.com

      containers = _: {
        linkding = {
          image = "sissbruecker/linkding";
          autoStart = true;
          ports = [ "9090:9090" ];
          extraOptions = [ "--network=host" ];
          volumes = [
            "/opt/linkding:/etc/linkding/data"
            "/var/run/docker.sock:/var/run/docker.sock"
          ];
        };
      };
    };
  };
}
