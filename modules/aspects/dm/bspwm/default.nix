{
  den.aspects.bspwm = {
    nixos = { pkgs, ... }: {
      fonts.packages = with pkgs; [
        jetbrains-mono
        ubuntu-sans
      ];

      programs = {
        dconf.enable = true;
        thunar = {
          enable = true;
          plugins = with pkgs; [ thunar-archive-plugin ];
        };
      };

      services.xserver = {
        excludePackages = with pkgs; [ xterm ];
        xkb = {
          layout = "us";
          variant = "intl-unicode";
        };
      };

      security.pam.services.gdm.enableGnomeKeyring = true;
    };

    provides.to-users.homeManager = {
      qt.enable = false;

      services.picom = {
        enable = true;
        backend = "xrender";
        vSync = false;
        fade = false;
        shadow = false;
        opacityRules = [ "90:class_g = 'Thunar'" ];
      };

      systemd.user = {
        targets.graphical-session-bspwm.Unit = {
          Description = "bspwm X session";
          BindsTo = [ "graphical-session.target" ];
          Requisite = [ "graphical-session.target" ];
        };

        services.polybar = {
          Unit.After = [ "graphical-session-bspwm.target" ];
          Install.WantedBy = [ "graphical-session-bspwm.target" ];
        };
      };

      xsession = {
        enable = true;
        scriptPath = ".xsession-hm";
        windowManager.bspwm = {
          enable = true;
          monitors.focused = [
            "1"
            "2"
            "3"
            "4"
          ];
        };
      };
    };
  };
}
