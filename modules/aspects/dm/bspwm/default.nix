{
  den.aspects.bspwm.provides.to-users.homeManager = { pkgs, ... }: {
    programs = {
      ranger = {
        enable = true;
      };
      rofi = {
        enable = true;
      };
    };

    services = {
      picom = {
        enable = true;
        backend = "xrender";
        vSync = false;
        fade = false;
        shadow = false;
        opacityRules = [
          "95:class_g = 'Thunar'"
        ];
      };

      polybar = {
        enable = true;
        script = ''
          polybar top &
        '';
        settings = {
          "bar/top" = {
            width = "100%";
            height = 24;
            modules-right = "date";
          };
          "module/date" = {
            type = "internal/date";
            date = "%H:%M";
            label = "%date%";
          };
        };
      };

      sxhkd = {
        enable = true;
        keybindings = {
          "super + t" = "kitty";
        };
      };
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
      windowManager.bspwm = {
        enable = true;
        scriptPath = ".xsession-hm";
        extraConfig = ''
          systemctl --user start graphical-session-bspwm.target
          ${pkgs.xsetroot}/bin/xsetroot -solid "#2e3440"
        '';
      };
    };
  };
}
