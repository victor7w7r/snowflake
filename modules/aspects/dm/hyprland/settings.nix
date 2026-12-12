{
  den.aspects.hyprland.provides.to-users.homeManager.wayland.windowManager.hyprland.settings = {
    mainMod = {
      _var = "SUPER";
    };

    config = {
      input = {
        kb_layout = "us,es";
        numlock_by_default = true;
        follow_mouse = 1;
        sensitivity = 0;
        touchpad = {
          natural_scroll = true;
        };
      };

      general = {
        layout = "dwindle";
        gaps_in = 0;
        gaps_out = 0;
        border_size = 2;
        col = {
          active_border = {
            colors = [
              "rgb(cba6f7)"
              "rgb(94e2d5)"
            ];
            angle = 45;
          };
          inactive_border = "rgba(00000000)";
        };
      };
    };
  };
}
