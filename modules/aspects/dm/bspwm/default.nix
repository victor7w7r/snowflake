{
  den.aspects.bspwm = {

    nixos = { pkgs, ... }: {

      security.pam.services.gdm.enableGnomeKeyring = true;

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
    };

    provides.to-users.homeManager = {
      qt.enable = false;
      programs = {

        librewolf = {
          enable = true;
          settings = {
            "gfx.webrender.software" = true;
            "layers.acceleration.disabled" = true;
            "general.smoothScroll" = false;
            "toolkit.cosmeticAnimations.enabled" = false;
            "browser.tabs.unloadOnLowMemory" = true;
            "dom.ipc.processCount" = 2;
            "browser.sessionstore.interval" = 60000;
          };
        };

        rofi = {
          enable = true;
          theme = "purple";
          settings = {
            font = "Ubuntu Nerd Font 11";
            modi = "drun,run,window";
            "color-enabled" = true;
            "sidebar-mode" = true;
            "show-icons" = true;
          };
        };
      };

      services.picom = {
        enable = true;
        backend = "xrender";
        vSync = false;
        fade = false;
        shadow = false;
        opacityRules = [
          "85:class_g = 'Thunar'"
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
