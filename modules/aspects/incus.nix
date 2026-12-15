{
  den.aspects.incus.nixos =
    {
      lib,
      pkgs,
      ...
    }:
    {
      environment = {
        systemPackages = with pkgs; [
          lxcfs
        ];
        persistence."/nix/persist".directories = lib.mkAfter [
          "/var/lib/incus"
          "/var/lib/lxc"
        ];
      };

      virtualisation.incus = {
        enable = true;
        ui.enable = true;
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
                  "name" = "eth0";
                  "parent" = "incusbr0";
                  "type" = "nic";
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
