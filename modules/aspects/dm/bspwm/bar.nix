{
  den.aspects.bspwm.provides.to-users.homeManager = { pkgs, ... }: {
    services.polybar = {
      enable = true;
      script = "polybar main &";
      settings = {
        "colors" = {
          bg = "#E62E1547";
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
          font-0 = "Ubuntu Nerd Font:size=11;3";
          font-1 = "Ubuntu Nerd Font:size=15;4";
          modules-left = "logo app";
          modules-right = "bspwm ram cpu date";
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

        "module/temp" = {
          type = "custom/script";
          exec = "${pkgs.writeShellScript "cpu-temp" ''
            get_temp() {
              echo "$(( $(cat /sys/class/thermal/thermal_zone0/temp 2>/dev/null || echo 0) / 1000 ))°C"
            }
            echo "$(get_temp)"
          ''}";

          interval = 1;
          format-foreground = "";
        };

        "module/ram" = {
          type = "custom/script";
          exec = "${pkgs.writeShellScript "ram-info" ''
            ${pkgs.procps}/bin/free -m | ${pkgs.gawk}/bin/awk 'NR==2 {
              printf " %.1f/%.1fGB\n", $3/1024, $2/1024
            }'          
          ''}";
          interval = 1;
          format-foreground = "";
        };

        "module/cpu" = {
          type = "custom/script";
          exec = "${pkgs.writeShellScript "cpu-percent" ''
            normalize_percent_len() {
              max_len=5
              percent_len=''${#1}
              let diff_len=$max_len-$percent_len
              let left_spaces=($diff_len + 1)/2
              let right_spaces=($diff_len)/2
              printf "%''${left_spaces}s%s%''${right_spaces}s\n" "" $1 ""
            }

            percent=$(${pkgs.sysstat}/bin/mpstat 1 1 | ${pkgs.gawk}/bin/awk 'END{print 100 - $NF "%"}')
            normalize_percent_len "$percent"
            echo "$(get_percent)" 
          ''}";
          interval = 1;
          format-foreground = "";
        };

        "module/date" = {
          type = "custom/script";
          exec = "${pkgs.writeShellScript "polybar-date" ''
            d=$(LC_TIME=es_ES.UTF-8 ${pkgs.coreutils}/bin/date '+%a %-d %b')
            t=$(LC_TIME=C ${pkgs.coreutils}/bin/date '+%-I:%M%P')
            d=''${d//./}
            echo " ''${d^} $t"
          ''}";
          interval = 10;
          label = "%output%";
        };
      };
    };
  };
}
