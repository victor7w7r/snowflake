{ den, ... }: {
  den.aspects.cli.extras = {
    includes = [ (den.batteries.unfree [ "anydesk" ]) ];

    nixos = { pkgs, ... }: {

      environment.systemPackages = with pkgs; [
        emptty
        modprobed-db
        inotify-tools
      ];

      programs.gnupg.agent = {
        enable = true;
        enableSSHSupport = true;
        pinentryPackage = pkgs.pinentry-tty;
      };
    };

    os =
      { pkgs, ... }:
      {
        environment.systemPackages = with pkgs; [
          #anydesk
          cheat
          cmd-wrapped
          freerdp
          glow
          jump
          sampler
          #viddy
          vtm
          wtfutil
        ];
      };

    provides.to-users.homeManager = {
      services.pueue.enable = true;
      programs = {
        tealdeer.enable = true;
        bottom.enable = true;
        navi.enable = true;
        hwatch.enable = true;
        #topgrade.enable = true;
        asciinema.enable = true;
        rtorrent.enable = true;
      };
    };
  };
}
