{ __findFile, ... }: {
  den.aspects.disks = {
    includes = [ (<den/insecure> [ "ventoy-1.1.18" ]) ];

    os = { pkgs, ... }: {
      environment.systemPackages = with pkgs; [
        mtools
        dua
        dust
        dysk
        fdupes
        gdu
        rdfind
        rnr
        smartmontools
        testdisk
      ];
    };

    nixos =
      {
        pkgs,
        self',
        isPersistent,
        ...
      }:
      {
        environment.systemPackages =
          with pkgs;
          with self'.packages;
          [
            btdu
            btrfs-progs
            chkufsd
            compsize
            exfatprogs
            f2fs-tools
            httm
            ntfs2btrfs
            partclone
            parted
            wipefreespace
          ]
          ++ (lib.optionals isPersistent [
            repair-usb-disc
            tparted
            udiskie
            ventoy
          ]);

        services = {
          fstrim.enable = true;
          btrfs.autoScrub = {
            enable = false;
            interval = "weekly";
          };
          snapper = {
            snapshotRootOnBoot = true;
            persistentTimer = true;
          };
        };
      };
  };
}
