{
  den.aspects.bspwm = {

    nixos = { pkgs, ... }: {

      security.pam.services.gdm.enableGnomeKeyring = true;

      fonts.packages = with pkgs; [
        jetbrains-mono
        ubuntu-sans
      ];

      programs = {
        chromium.enable = true;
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
    };

    provides.to-users.homeManager = {
      qt.enable = false;
      programs.rofi = {
        enable = true;
        settings = {
          modi = "drun,run,window";
          "color-enabled" = true;
          "sidebar-mode" = true;
          "show-icons" = true;
        };
      };

      services.picom = {
        enable = true;
        backend = "xrender";
        vSync = false;
        fade = false;
        shadow = false;
        opacityRules = [
          "95:class_g = 'Thunar'"
        ];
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
    };
  };
}
