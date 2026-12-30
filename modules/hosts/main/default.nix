{
  den,
  lib,
  kernelFor,
  network,
  zram,
  ...
}:
{
  den = {
    hosts.x86_64-linux = lib.genAttrs [ "main" "main-chroot" ] (_: {
      users.victor7w7r = { };
    });

    aspects.main = {
      includes = with den.aspects; [
        (network "enp4s0" "6")
        (zram {
          value = "8G";
          memoryPercent = 25;
          includeRoot = false;
        })
        (kernelFor "main")
        main._
        pentest._
        plasma._
        programs._
        virt._
        zen._

        hardware.android
        hardware.audio
        hardware.bluetooth

        role-base

        efi
        fonts
        graphics
        hyprland
        ios
        kmscon
        mime
        ly
        security
      ];

      nixos = { pkgs, ... }: {
        networking = {
          hostId = "4e1289ab";
          hostName = "v7w7r-macmini81";
          networkmanager.unmanaged = [ "enp2s0f1u1" ];
        };

        systemd.tmpfiles.rules = [
          "w /sys/devices/system/cpu/intel_pstate/max_perf_pct - - - - 90"
          "w /sys/devices/system/cpu/intel_pstate/no_turbo - - - - 1"
        ];

        environment = {
          persistence."/nix/persist".directories = [ "/nix/var/nix" ];
          systemPackages = with pkgs; [
            apfs-fuse
            bolt
            kdePackages.plasma-thunderbolt
            picocom
            rkdeveloptool
            rnote
            sunxi-tools
            tbtools
            thunderbolt
          ];
        };
      };

      homeManager = { config, ... }: { home.file."storage".source = config.lib.file.mkOutOfStoreSymlink "/nix/persist/storage"; };
    };
  };
}
