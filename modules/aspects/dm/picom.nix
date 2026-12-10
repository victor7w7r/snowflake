{
  den.aspects.picom = {
    nixos =
      { lib, ... }:
      {
        services = {
          xserver.windowManager.i3.enable = true;
          picom = {
            enable = true;

            backend = "xrender";

            vSync = true;
            fade = false;
            shadow = false;

            shadowExclude = [
              "class_g = 'slop'"
              "class_g = 'coord'"
            ];

            opacityRules = [
              "95:class_g = 'Thunar'"
            ];

            settings = {
              blur = {
                method = "dual_kawase";
                size = 10;
              };

              blur-background-exclude = [
                "class_g = 'slop'"
                "class_g = 'coord'"
              ];

              clip-shadow-above = [
                "class_g = 'dwm'"
              ];
            };
          };

          systemd.user.services.picom = lib.mkForce { };
        };
      };
  };
}
