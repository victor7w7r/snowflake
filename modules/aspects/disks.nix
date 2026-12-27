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

    nixos = { pkgs, self', ... }: {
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
          repair-usb-disc
          tparted
          udiskie
          ventoy
          wipefreespace
        ];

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
