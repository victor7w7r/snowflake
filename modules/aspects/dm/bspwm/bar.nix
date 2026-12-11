{
  den.aspects.bspwm.provides.to-users.homeManager = { pkgs, ... }: {
    services.polybar = {
      enable = true;
      script = "polybar top &";
      settings = {
        "colors" = {
          bg = "#282828";
          bg-alt = "#3c3836";
          fg = "#ebdbb2";
          accent = "#fe8019";
          muted = "#928374";
        };

        "bar/top" = {
          width = "100%";
          height = 30;
          background = "\${colors.bg}";
          foreground = "\${colors.fg}";
          padding-left = 1;
          padding-right = 1;
          module-margin = 1;
          font-0 = "Iosevka Nerd Font:size=11;3";
          font-1 = "Iosevka Nerd Font:size=15;4";
          modules-left = "logo app";
          modules-right = "bspwm date";
          wm-restack = "bspwm";
          cursor-click = "pointer";
        };

        "module/logo" = {
          type = "custom/text";
          format = "";
          format-font = 2;
          format-foreground = "\${colors.accent}";
          click-left = "rofi -show drun";
        };

        "module/app" = {
          type = "custom/script";
          exec = "${pkgs.writeShellScript "polybar-app" ''
            show() {
              ${pkgs.xdotool}/bin/xdotool getactivewindow getwindowclassname 2>/dev/null || echo "Escritorio"
            }
            show
            ${pkgs.bspwm}/bin/bspc subscribe node_focus desktop_focus node_remove | while read -r _; do
              show
            done
          ''}";
          tail = true;
          label = "%output%";
        };

        "module/bspwm" = {
          type = "internal/bspwm";
          label-focused = "%name%";
          label-focused-background = "\${colors.accent}";
          label-focused-foreground = "\${colors.bg}";
          label-focused-padding = 1;
          label-occupied = "%name%";
          label-occupied-padding = 1;
          label-empty = "%name%";
          label-empty-foreground = "\${colors.muted}";
          label-empty-padding = 1;
        };

        "module/date" = {
          type = "internal/date";
          interval = 5;
          date = "%H:%M";
          label = " %date%";
        };
      };
    };
  };
}
