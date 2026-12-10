{ containers, ... }: {
  den.aspects.server.provides.containers.nixos = {
    networking.firewall.allowedTCPPorts = [ 8008 ];

    containers.romm = containers.lib.call {
      ip = "11";
      name = "romm";

      forwardPorts = [
        {
          containerPort = 80;
          hostPort = 8008;
          protocol = "tcp";
        }
      ];

      bindMounts = {
        "/opt/wand/houdini" = {
          hostPath = "/nix/persist/containers/wand/houdini";
          isReadOnly = false;
        };
        "/opt/wand/.data" = {
          hostPath = "/nix/persist/containers/wand/data";
          isReadOnly = false;
        };
      };

      systemd = _: pkgs: {
        init-romm = {
          description = "Startup Romm";
          after = [
            "network.target"
            "docker.service"
          ];
          wantedBy = [ "multi-user.target" ];

          script = ''
            if [ ! -f "docker-compose.yml" ]; then
              cp ${./romm.yml} docker-compose.yml
            fi
            ${pkgs.docker-compose}/bin/docker-compose up -d
          '';
          serviceConfig = {
            Type = "oneshot";
            RemainAfterExit = true;
          };
        };
        funnel = containers.lib.funnel {
          inherit pkgs;
          incoming = "80";
          outgoingTcp = "443";
          incomingTcp = "6112";
        };
      };
    };
  };
}
