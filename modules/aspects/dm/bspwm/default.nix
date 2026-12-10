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

      service.xserver = {
        excludePackages = with pkgs; [ xterm ];
        xkb = {
          layout = "us";
          variant = "intl-unicode";
        };
      };
    };

    provides.to-users.homeManager = { pkgs, ... }: {
      qt.enable = false;
      programs = {
        ranger = {
          enable = true;
        };
        rofi = {
          enable = true;
          extraConfig = ''
            rofi.color-enabled: true
            rofi.sidebar-mode: true
            rofi.show-icons: true
          '';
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
            "module/title" = {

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
            "super + f" = "thunar";
            "supper + w" = "chromium";
            "super + t" = "kitty";
            "super + Return" = "kitty";
            "super + r" = "rofi";

            "alt + Tab" = "bspc node -f last.local";
            "alt + f" = ''bspc node -t "~"{floating,tiled}'';
            "super + ctrl + {x,y,z}" = "bspc node -g {locked,sticky,private}";

            "super + {_,shift + }{Left,Down,Up,Right}" = "bspc node -{f,s} {west,south,north,east}";
            "super + {_,shift + }q" = "bspc node -{c,k}";

            "super + ctrl + {h,j,k,l}" = "bspc node -p {west,south,north,east}";
            "super + ctrl + {1-9}" = "bspc node -o 0.{1-9}";
            "super + ctrl + space" = "bspc node -p cancel";
            "super + ctrl + shift + space" = "bspc query -N -d | xargs -I id -n 1 bspc node id -p cancel";

            "space + shift + {Left,Down,Up,Right}" =
              "bspc node -z {left -20 0,bottom 0 20,top 0 -20,right 20 0}";
            "super + alt + shift + {h,j,k,l}" = "bspc node -z {right -20 0,top 0 20,bottom 0 -20,left 20 0}";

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
        scriptPath = ".xsession-hm";
        windowManager.bspwm = {
          enable = true;
          extraConfig = ''
            systemctl --user start graphical-session-bspwm.target
            ${pkgs.xsetroot}/bin/xsetroot -solid "#2e3440"

            bspc monitor -d 1 2 3 4
            bspc config normal_border_color     "#3c3836"
            bspc config focused_border_color    "#ebdbb2"
            bspc config presel_feedback_color   "#918374"
            bspc config border_width 4
          '';
        };
      };
    };
  };
}
