{ containers, ... }: {
  den.aspects.server.containers.nixos = {
    networking.firewall.allowedTCPPorts = [ 4533 ];
    containers.bookmark = containers.lib.call {
      ip = "13";
      name = "music";

      forwardPorts = [
        {
          containerPort = 4533;
          hostPort = 4533;
          protocol = "tcp";
        }
      ];

      bindMounts = {
        "/opt/navidrome/data" = {
          hostPath = "/nix/persist/containers/music/data";
          isReadOnly = false;
        };

        "/opt/navidrome/music" = {
          hostPath = "/nix/persist/containers/music/music";
          isReadOnly = false;
        };
      };

      rules = [
        "d /opt/navidrome/data 0755 1000 1000 -"
        "d /opt/navidrome/music 0755 1000 1000 -"
      ];

      containers = _: {
        navidrome = {
          image = "navidrome/navidrome";
          autoStart = true;
          ports = [ "4533:4533" ];
          extraOptions = [ "--network=host" ];
          volumes = [
            "/opt/navidrome/music:/music"
            "/opt/navidrome/data:/data"
          ];
        };
      };
    };
  };
}
