{
  den.aspects.bspwm.provides.to-users.homeManager = {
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
        vSync = true;
        fade = false;
        shadow = false;
        opacityRules = [
          "95:class_g = 'Thunar'"
        ];
      };

      polybar = {
        enable = true;
        script = ''
          polybar main &
        '';
      };

      sxhkd = {
        enable = true;
        keybindings = {
          "super + t" = "kitty";
        };
      };
    };

    xsession = {
      enable = true;
      windowManager.bspwm = {
        enable = true;
        extraConfig = ''
          systemctl --user start graphical-session-bspwm.target

          export gap=8
        '';
      };
    };
  };
}
