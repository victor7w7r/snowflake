{
  den.aspects.cli.disk-management = {
    os =
      { pkgs, ... }:
      {
        environment.systemPackages = with pkgs; [
          dua
          duf
          duff
          dust
          dysk
          fclones
          fdupes
          gdu
          mmv-go
          ncdu
          rdfind
          rnr
          smartmontools
          testdisk
          wiper
        ];
      };

    nixos =
      { pkgs, self', ... }:
      {
        environment.systemPackages =
          with pkgs;
          with self'.packages;
          [
            btrfsd
            self'.packages.diskonaut
            chkufsd
            compress
            repair-usb-disc
            compsize
            httm
            gpart
            #partclone
            parted
            tparted
            wipefreespace
            #udefrag
          ];
      };
  };
}
