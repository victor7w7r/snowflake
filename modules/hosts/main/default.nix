{
  den,
  hosts,
  inputs,
  kernel,
  ...
}:
{
  flake-file.inputs = {
    nixpkgs-wine.url = "github:NixOS/nixpkgs/a1945f760a8fe019a4d753808de424dcd4e5b3cf";
    artcraft = {
      url = "github:devitek/artcraft-nixos";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  perSystem.packages.main-toplevel = inputs.self.nixosConfigurations.main.config.system.build.toplevel;

  den = {
    hosts.x86_64-linux = {
      main-chroot.users.victor7w7r = { };
      main.users = {
        #root = { };
        victor7w7r = { };
      };
    };

    aspects.main = {
      includes = with den.aspects; [
        (hosts.lib.static-network "enp4s0" "6")
        (hosts.lib.zram {
          value = "8G";
          memoryPercent = 25;
          includeRoot = false;
        })
        main._

        audio._
        cli._
        gui._
        misc.comm
        misc.fetch
        zen._
        pentest._

        android
        containers
        bluetooth
        dev
        disks
        dolphin
        #emacs
        emulation
        firewall
        ide
        games
        #gestures
        hyprland
        kitty
        libvirt
        persistence
        plasma._
        pods
        remote
        root
        victor7w7r
        tools
        waydroid
        wofi
        #xr
        zed
      ];
      nixos =
        {
          config,
          inputs',
          lib,
          pkgs,
          self',
          ...
        }:
        {
          networking = {
            hostId = "4e1289ab";
            hostName = "v7w7r-macmini81";
            networkmanager.unmanaged = [ "enp2s0f1u1" ];
          };

          systemd.tmpfiles.rules = [
            "w /sys/devices/system/cpu/intel_pstate/max_perf_pct - - - - 80"
            "w /sys/devices/system/cpu/intel_pstate/no_turbo - - - - 1"
          ];

          boot = {
            kernelPackages = (kernel.hosts.main pkgs "main" "x86_64-linux" pkgs.stdenv.hostPlatform.system).main-kernelPackages;
            zfs = {
              package = pkgs.zfs_unstable;
              forceImportAll = false;
              forceImportRoot = true;
              requestEncryptionCredentials = false;
            };
            supportedFilesystems = lib.mkAfter [
              "apfs"
              "zfs"
            ];
            extraModulePackages = with config.boot.kernelPackages; [
              kvmfr
              apfs
            ];
            kernelParams =
              /*
                let
                  vmGiB = 8;
                  hugePages = vmGiB * 512 + 64;
                in
              */
              [
                "ahci.mobile_lpm_policy=2"
                "intel_iommu=on"
                "intel_pstate=passive"
                "iommu=pt"
                "i915.enable_gvt=1"
                "i915.enable_guc=0"
                "i915.enable_fbc=0"
                "kvmfr.static_size_mb=128"
                "coherent_pool=64M"
                "cma=256M"
                "swiotlb=64M"
                "libahci.ignore_sss=1"
                "pcie_ports=compat"
                "video=DP-3:1600x900@60e"
                "zfs.zfs_arc_max=${toString (12 * 1024 * 1024 * 1024)}"
                "zfs.zfs_arc_min=${toString (2 * 1024 * 1024 * 1024)}"
                #"default_hugepagesz=2M"
                #"hugepagesz=2M"
                #"hugepages=${toString hugePages}"
                #"resume=${config.boot.resumeDevice}"
              ];
          };

          environment = {
            persistence."/nix/persist".directories = [ "/nix/var/nix" ];

            systemPackages = with pkgs; [
              apfs-fuse
              bolt
              ffmpeg
              freetype
              gnutls
              inputs'.nixpkgs-wine.legacyPackages.wineWow64Packages.staging
              kdePackages.plasma-thunderbolt
              libfido2
              libxcrypt
              nbd
              openssl
              picocom
              pkgsi686Linux.freetype
              pkgsi686Linux.glibc
              pkgsi686Linux.gnutls
              pkgsi686Linux.libxcrypt
              pkgsi686Linux.stdenv.cc.cc.lib
              rkdeveloptool
              self'.packages.propertree
              sqlite
              sunxi-tools
              tbtools
              thunderbolt
              winetricks
            ];
          };
        };

      provides.to-users.homeManager = { config, ... }: {
        programs.looking-glass-client = {
          enable = true;
          settings = {
            input = {
              rawMouse = "yes";
              escapeKey = "KEY_RIGHTCTRL";
            };
            spice = {
              enable = "yes";
              captureOnStart = "yes";
            };
          };
        };
        home.file."storage".source = config.lib.file.mkOutOfStoreSymlink "/nix/persist/storage";
      };
    };
  };
}
