{
  den.aspects.bspwm.provides.to-users.homeManager =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      systemd.user.services.polybar.Service.Environment = lib.mkForce [
        "PATH=${config.services.polybar.package}/bin:/run/wrappers/bin:${config.home.profileDirectory}/bin:/run/current-system/sw/bin"
      ];

      services.polybar = {
        enable = true;
        script = "polybar main &";
        settings =
          let
            pill =
              extra:
              {
                format-prefix = "";
                format-prefix-foreground = "\${colors.bg-alt}";
                format-suffix = "";
                format-suffix-foreground = "\${colors.bg-alt}";
                label-background = "\${colors.bg-alt}";
              }
              // extra;
            sep = "%{F\${colors.muted}} • %{F-}";
          in
          {
            "colors" = {
              bg = "#D90f071f";
              bg-alt = "#2e1547";
              fg = "#ebdbb2";
              accent = "#FEFEFE";
              muted = "#928374";
            };

            "bar/main" = {
              width = "100%";
              height = 25;
              background = "\${colors.bg}";
              foreground = "\${colors.fg}";
              padding-left = 1;
              padding-right = 1;
              module-margin = 1;
              fixed-center = true;
              font-0 = "Ubuntu Nerd Font:size=11;3";
              font-1 = "Ubuntu Nerd Font:size=15;4";
              modules-left = "logo app";
              modules-center = "apps";
              modules-right = "bspwm ram cpu temp date";
              wm-restack = "bspwm";
              cursor-click = "pointer";
            };

            "module/logo" = {
              type = "custom/text";
              format = "󱄅 ";
              format-font = 2;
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

            "module/apps" = pill {
              type = "custom/text";
              label = lib.concatStringsSep sep [
                "%{A1:kitty:}%{A}"
                "%{A1:librewolf:}󰈹%{A}"
                "%{A1:thunar:}%{A}"
                "%{A1:kitty -e yazi:}󰇥%{A}"
              ];
              label-padding = 1;
            };

            "module/bspwm" = {
              type = "internal/bspwm";
              format = "<label-state>";
              format-prefix = "";
              format-prefix-foreground = "\${colors.bg-alt}";
              format-suffix = "";
              format-suffix-foreground = "\${colors.bg-alt}";
              label-focused = "%name%";
              label-focused-background = "\${colors.accent}";
              label-focused-foreground = "\${colors.bg-alt}";
              label-focused-padding = 1;
              label-occupied = "%name%";
              label-occupied-background = "\${colors.bg-alt}";
              label-occupied-padding = 1;
              label-empty = "%name%";
              label-empty-background = "\${colors.bg-alt}";
              label-empty-foreground = "\${colors.muted}";
              label-empty-padding = 1;
            };

            "module/ram" = pill {
              type = "custom/script";
              exec = "${pkgs.writeShellScript "ram-info" ''
                free -m | awk 'NR==2 { printf " %.1f/%.1fGB\n", $3/1024, $2/1024 }'
              ''}";
              interval = 2;
              label = "%output%";
            };

            "module/cpu" = pill {
              type = "internal/cpu";
              interval = 2;
              label = " %percentage%%";
            };

            "module/temp" = pill {
              type = "custom/script";
              exec = "${pkgs.writeShellScript "cpu-temp" ''
                for d in /sys/class/hwmon/hwmon*; do
                  read -r name < "$d/name" 2>/dev/null || continue
                  case "$name" in
                    coretemp|k10temp|zenpower)
                      read -r t < "$d/temp1_input"
                      echo " $((t / 1000))°C"
                      exit 0 ;;
                  esac
                done
                echo " N/A"
              ''}";
              interval = 2;
              label = "%output%";
            };

            "module/date" = pill {
              type = "custom/script";
              exec = "${pkgs.writeShellScript "polybar-date" ''
                d=$(LC_TIME=es_ES.UTF-8 date '+%-d %b')
                t=$(LC_TIME=C date '+%-I:%M%P')
                d=''${d//./}
                echo " $d - $t"
              ''}";
              interval = 10;
              label = "%output%";
            };
          };
      };
    };
}
