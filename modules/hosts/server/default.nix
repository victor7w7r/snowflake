{
  den,
  hosts,
  inputs,
  kernel,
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
        (hosts.lib.static-network "enp1s0" "10")
        (hosts.lib.zram {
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

      nixos =
        {
          config,
          lib,
          pkgs,
          ...
        }:
        {
          imports = [ inputs.agenix.nixosModules.default ];
          age.identityPaths = [ "/nix/persist/etc/ssh/ssh_host_ed25519_key" ];

          hardware.cpu.intel.updateMicrocode = true;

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

          boot = {
            initrd.services.lvm.enable = true;
            kernelParams = [
              "pcie_aspm=off"
              "kvmfr.static_size_mb=128"
              "iommu=pt"
              "i915.enable_guc=2"
              "kvm_intel.nested=1"
              "intel_pstate=passive"
              "intel_iommu=on"
              "pcie_ports=compat"
              "libahci.ignore_sss=1"
              "ahci.mobile_lpm_policy=2"
              "page_poison=1"
              "oops=panic"
              "randomize_kstack_offset=on"
              "resume=${config.boot.resumeDevice}"
            ];
            extraModprobeConfig = ''
              options kvm-intel nested=1
              options kvm_intel emulate_invalid_guest_state=0
            '';
            kernelPackages = (kernel.hosts.server pkgs "server" "x86_64-linux" pkgs.stdenv.hostPlatform.system).server-kernelPackages;
            swraid = {
              enable = true;
              mdadmConf = ''
                MAILADDR root
                ARRAY /dev/md/raid0 metadata=1.2 spares=1 UUID=00a19bfc:a0b32154:4ed293e4:28565a8f
              '';
            };
          };

          systemd.tmpfiles.rules = [
            "w /sys/devices/system/cpu/intel_pstate/no_turbo - - - - 1"
            "w /sys/block/bcache0/bcache/cache_mode - - - - writethrough"
          ];

          environment = {
            etc."intel-undervolt.conf".text = "power package 8 28 10 2.4";
            persistence."/nix/persist".directories = lib.mkAfter [ "/var/lib/docker" ];
            systemPackages = with pkgs; [
              mdadm
              intel-undervolt
              iproute2
              picocom
              procps
            ];
          };

          services = {
            thermald.enable = true;
            lvm.boot.thin.enable = true;
            rustdesk-server.enable = false;
            xserver.displayManager.lightdm.enable = lib.mkForce false;
            scx-loader = {
              enable = true;
              config = {
                default_sched = "scx_bpfland";
                default_mode = "Auto";
              };
            };
            xrdp = {
              enable = true;
              defaultWindowManager = "${pkgs.writeShellScript "xrdp-session" ''
                exec ${pkgs.bash}/bin/bash -l "$HOME/.xsession-hm"
              ''}";
              openFirewall = true;
            };
            cockpit = {
              enable = true;
              showBanner = false;
              openFirewall = true;
              plugins = with pkgs; [
                cockpit-files
                cockpit-machines
                cockpit-podman
              ];
              allowed-origins = [
                "https://192.168.100.10:9090"
                "http://192.168.100.10:9090"
                "https://100.64.0.1:9090"
                "http://100.64.0.1:9090"
              ];
              settings.WebService = {
                ProtocolHeader = "X-Forwarded-Proto";
                ForwardedForHeader = "X-Forwarded-For";
                AllowUnencrypted = true;
                LoginTo = true;
                AllowMultiHost = true;
              };
            };
          };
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
