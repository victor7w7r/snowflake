{
  den,
  inputs,
  network,
  zram,
  ...
}:
{
  perSystem.packages.server-toplevel = inputs.self.nixosConfigurations.server.config.system.build.toplevel;

  den = {
    hosts.x86_64-linux = {
      server-physical-chroot.users.victor7w7r = { };
      server-logical-chroot.users.victor7w7r = { };
      server.users = {
        #root = { };
        victor7w7r = { };
      };
    };

    aspects.server = {
      includes = with den.aspects; [
        (network "enp1s0" "10")
        (zram {
          value = "8G";
          memoryPercent = 70;
        })
        server._
        server.containers
        pentest._

        programs.kitty
        programs.zed

        dev
        disks
        efi
        bspwm
        emulation
        fonts
        games
        graphics
        persistence
        root
        security
        tailscale
        victor7w7r
      ];

      nixos = { pkgs, ... }: {
        imports = [ inputs.agenix.nixosModules.default ];
        age.identityPaths = [ "/nix/persist/etc/ssh/ssh_host_ed25519_key" ];
        hardware.cpu.intel.updateMicrocode = true;

        environment = {
          etc."intel-undervolt.conf".text = "power package 8 28 10 2.4";
          systemPackages = with pkgs; [
            mdadm
            intel-undervolt
            iproute2
          ];
        };

        # wol -i 192.168.1.255 00:11:22:33:44:55
        # wol aa:bb:cc:dd:ee:ff
        networking = {
          hostName = "v7w7r-youyeetoox1";
          interfaces."enp1s0".wakeOnLan.enable = true;
          interfaces.tailscale0.allowedTCPPorts = [ 9090 ];
          nat = {
            externalInterface = "enp1s0";
            internalInterfaces = [ "ve-+" ];
          };
          firewall = {
            trustedInterfaces = [ "ve-+" ];
            extraInputRules = ''iifname "ve-+" accept'';
            allowedTCPPorts = [
              8888
              8443
              8444
              9090
              9091
            ];
          };
        };

        systemd.tmpfiles.rules = [ "w /sys/block/bcache0/bcache/cache_mode - - - - writethrough" ];
      };

      provides.to-users.homeManager = { config, ... }: {
        home.file = {
          "shared".source = config.lib.file.mkOutOfStoreSymlink "/run/media/shared";
          "cloud".source = config.lib.file.mkOutOfStoreSymlink "/nix/persist/cloud";
        };
        programs.librewolf = {
          enable = true;
          settings = {
            "gfx.webrender.software" = true;
            "layers.acceleration.disabled" = true;
            "general.smoothScroll" = false;
            "toolkit.cosmeticAnimations.enabled" = false;
            "browser.tabs.unloadOnLowMemory" = true;
            "dom.ipc.processCount" = 2;
            "browser.sessionstore.interval" = 60000;
          };
        };
      };
    };
  };
}
