{
  den,
  inputs,
  network,
  zram,
  ...
}:
{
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
        (network "enp4s0" "6")
        (zram {
          value = "8G";
          memoryPercent = 25;
          includeRoot = false;
        })
        main._
        pentest._
        plasma._
        programs._
        virt._
        zen._

        hardware.android
        hardware.audio
        hardware.bluetooth

        dev
        disks
        emulation
        efi
        fonts
        games
        graphics
        hyprland
        kmscon
        ly
        persistence
        root
        security
        tailscale
        victor7w7r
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
            sunxi-tools
            tbtools
            thunderbolt
          ];
        };
      };

      provides.to-users.homeManager = { config, ... }: { home.file."storage".source = config.lib.file.mkOutOfStoreSymlink "/nix/persist/storage"; };
    };
  };
}
