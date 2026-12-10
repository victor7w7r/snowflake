{
  den.aspects.bspwm = {
    nixos =
      { lib, ... }:
      {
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

          xserver = {
            enable = true;
            windowManager.bspwm = {
              enable = true;
            };
          };
        };

        systemd.user.services.picom = lib.mkForce { };

      };

    provides.to-users.homeManager = {
      programs = {
        ranger = {
          enable = true;
        };
        rofi = {
          enable = true;
        };
      };

      services = {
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
    };
  };
}
