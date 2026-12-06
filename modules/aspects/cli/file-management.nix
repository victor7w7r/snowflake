{
  den.aspects.cli.file-management = {
    os =
      { pkgs, ... }:
      {
        environment.systemPackages = with pkgs; [
          lf
          #joshuto
          superfile
          #termscp
          tran
          trash-cli
          walk
        ];
      };

    nixos =
      { pkgs, self', ... }:
      {
        environment.systemPackages =
          with pkgs;
          with self'.packages;
          [
            clifm
            fman
            tuifimanager
          ];

        programs.yazi.enable = true;
      };

    provides.to-users.homeManager.programs = {
      broot.enable = true;
      mc.enable = true;
      nnn.enable = true;
      vifm.enable = true;
      xplr.enable = true;
    };
  };
}
