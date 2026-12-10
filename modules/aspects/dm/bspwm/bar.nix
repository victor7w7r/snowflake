{
  den.aspects.bspwm.provides.to-users.homeManager.services.polybar = {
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
}
