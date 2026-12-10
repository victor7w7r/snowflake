{
  den.aspects.bspwm = {
    nixos =
      { lib, pkgs, ... }:
      {
        programs.rofi = {
          enable = true;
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

          sxhkd = {
            enable = true;
          };

          polybar = {
            enable = true;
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

    provides.to-users.homeManager =
      { ... }:
      {
        programs = {
          ranger = {
            enable = true;
          };
        };
      };
  };
}
