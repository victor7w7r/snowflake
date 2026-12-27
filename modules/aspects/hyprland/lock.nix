{ self, ... }: {
  den.aspects.hyprland.provides.to-users.homeManager = {
    services.hypridle = {
      enable = true;
      settings = {
        general = {
          lock_cmd = "pidof hyprlock || hyprlock";
          before_sleep_cmd = "loginctl lock-session";
          after_sleep_cmd = "hyprctl dispatch dpms on";
        };

        listener = [
          {
            timeout = 150;
            on-timeout = "brightnessctl set 10% --save";
            on-resume = "brightnessctl --restore";
          }
          {
            timeout = 3600;
            on-timeout = "loginctl lock-session";
          }
          {
            timeout = 380;
            on-timeout = "hyprctl dispatch dpms off";
            on-resume = "hyprctl dispatch dpms on";
          }
          /*
            {
              timeout = 3600;
              on-timeout = "systemctl suspend";
            }
          */
        ];
      };
    };

    programs.hyprlock = {
      enable = true;
      settings =
        let
          font = "Ubuntu Nerd Font";
          textAlpha = "cdd6f4";
          text = "rgba(${textAlpha}cc)";
        in
        {
          background = {
            monitor = "";
            path = "${self}/assets/images/wallpaper.jpg";
            color = "rgb(1e1e2e)";
            blur_passes = 2;
            blur_size = 4;
            brightness = 0.7;
            contrast = 0.9;
          };

          label = [
            {
              monitor = "";
              text = ''cmd[update:1000] LC_TIME=C date +"%-I:%M%p"'';
              color = text;
              font_size = 130;
              font_family = "${font} Bold";
              position = "0, 350";
              halign = "center";
              valign = "center";
            }
            {
              monitor = "";
              text = ''cmd[update:60000] date +"%A, %-d %B"'';
              color = text;
              font_size = 28;
              font_family = "${font} Bold";
              position = "0, 220";
              halign = "center";
              valign = "center";
            }
            {
              monitor = "";
              text = "Wena, $USER";
              color = text;
              font_size = 18;
              font_family = "${font} Bold";
              position = "0, -130";
              halign = "center";
              valign = "center";
            }
            {
              monitor = "";
              text = "";
              color = text;
              font_size = 48;
              font_family = font;
              position = "-90, 40";
              halign = "center";
              valign = "bottom";
              onclick = "systemctl suspend";
            }
            {
              monitor = "";
              text = "";
              color = text;
              font_size = 48;
              font_family = font;
              position = "0, 40";
              halign = "center";
              valign = "bottom";
              onclick = "systemctl reboot";
            }
            {
              monitor = "";
              text = "";
              color = text;
              font_size = 48;
              font_family = font;
              position = "90, 40";
              halign = "center";
              valign = "bottom";
              onclick = "systemctl poweroff";
            }
          ];

          image = {
            monitor = "";
            path = "${self}/assets/images/avatar.png";
            size = 120;
            rounding = -1;
            border_size = 0;
            position = "0, -20";
            halign = "center";
            valign = "center";
          };

          input-field = {
            monitor = "";
            size = "450, 60";
            outline_thickness = 2;
            rounding = -1;
            dots_size = 0.2;
            dots_spacing = 0.4;
            dots_center = true;
            outer_color = "rgba(00000000)";
            inner_color = "rgba(ffffff1a)";
            font_color = text;
            font_family = font;
            fade_on_empty = false;
            placeholder_text = ''<span foreground="##${textAlpha}"><i> Contraseña (/~w~)/ ... </i></span>'';
            hide_input = false;
            check_color = "rgb(cba6f7)";
            fail_color = "rgb(f38ba8)";
            fail_text = "<i>$FAIL <b>($ATTEMPTS)</b></i>";
            capslock_color = "rgb(f9e2af)";
            position = "0, -205";
            halign = "center";
            valign = "center";
          };
        };
    };
  };
}
