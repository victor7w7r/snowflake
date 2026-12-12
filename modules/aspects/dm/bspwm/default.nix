{ self, ... }: {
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

    provides.to-users.homeManager = { pkgs, self', ... }: {
      qt.enable = false;

      home.packages = with pkgs; [
        rofi-file-browser
        rofi-power-menu
        self'.packages.rofi-process-killer
      ];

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
          monitors = {
            focused = [
              "1"
              "2"
              "3"
              "4"
            ];
          };
          extraConfig = ''
            systemctl --user start graphical-session-bspwm.target

            export gap=8

            bspc config window_gap $gap;
            bspc config top_padding 15
            bspc config left_padding -$gap
            bspc config right_padding -$gap
            bspc config bottom_padding -$gap

            bspc config gapless_monocle false
            bspc config borderless_monocle true
            bspc config single_monocle true
            bspc config remove_disabled_monitors true
            bspc config remove_unplugged_monitors true

            bspc config normal_border_color "#2e1547"
            bspc config focused_border_color "#3b195e"
            bspc config presel_feedback_color "#4b2670"
            bspc config border_width 2
            bspc config split_radio 0.5

            ${pkgs.feh}/bin/feh --no-fehbg --bg-fill "${self}/assets/images/wallpaper.jpg"
          '';
        };
      };
    };
  };
}
