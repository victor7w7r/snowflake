{
  den.aspects.disk-management = {
    os = { pkgs, ... }: {
      environment.systemPackages = with pkgs; [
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
          chkufsd
          repair-usb-disc
          compsize
          httm
          partclone
          parted
          tparted
          wipefreespace
        ];
    };
  };
}
