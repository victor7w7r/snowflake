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

          systemd.user.services.picom = lib.mkForce { };

          xserver = {
            enable = true;
            windowManager.bspwm = {
              enable = true;
            };
          };
        };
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
        };
        sxhkd = {
          enable = true;
        };
      };
    };
  };
}
