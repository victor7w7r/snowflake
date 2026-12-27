{
  den.aspects.server.incus.nixos = {
    environment.persistence."/nix/persist".directories = [
      "/var/lib/incus"
      "/var/lib/lxc"
    ];

    networking = {
      nat.internalInterfaces = [ "incusbr0" ];
      firewall.trustedInterfaces = [ "incusbr0" ];
    };

    virtualisation.incus = {
      enable = true;
      ui.enable = true;
      agent.enable = false;
      preseed = {
        networks = [
          {
            config = {
              "ipv4.address" = "10.0.100.1/24";
              "ipv4.nat" = "true";
            };
            name = "incusbr0";
            type = "bridge";
          }
        ];

        profiles = [
          {
            devices = {
              eth0 = {
                name = "eth0";
                network = "incusbr0";
                type = "nic";
              };
              root = {
                path = "/";
                pool = "default";
                type = "disk";
              };
            };
            name = "default";
          }
        ];
        storage_pools = [
          {
            config.source = "/var/lib/incus/storage-pools/default";
            driver = "dir";
            name = "default";
          }
        ];
        config = {
          "core.https_address" = ":8443";
          "core.metrics_address" = ":8444";
        };
      };
    };
  };
}
