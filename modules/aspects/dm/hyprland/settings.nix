{ hypr-colors, self, ... }: {
  den.aspects.hyprland.provides.to-users.homeManager = { lib, ... }: {
    wayland.windowManager.hyprland.settings = {
      env = [
        {
          _args = [
            "XCURSOR_SIZE"
            "24"
          ];
        }
      ];

      on._args = [
        "hyprland.start"
        (lib.generators.mkLuaInline ''
          function()
            hl.exec_cmd("nm-applet")
            hl.exec_cmd("blueman-applet")
            hl.exec_cmd("swaybg -m fill ${self}/assets/images/wallpaper.jpg -i ")
            hl.exec_cmd("waybar")
          end
        '')
      ];

      monitor = [
        {
          output = "";
          mode = "preferred";
          position = "auto";
          scale = 1.25;
        }
        /*
          {
            output = "";
            mode = "1600x900";
            position = "0x0";
            scale = 1;
          }
        */
      ];

      /*
        workspace_rule = {
          workspace = "1";
          monitor = primaryMonitor;
          default = true;
        };
      */

      config = {
        input = {
          accel_profile = "flat";
          follow_mouse = 1;
          kb_layout = "us,es";
          kb_variant = "intl";
          numlock_by_default = true;
          sensitivity = 0;
          touchpad.natural_scroll = false;
        };

        general = {
          layout = "dwindle";
          gaps_in = 4;
          gaps_out = 8;
          border_size = 2;
          col = {
            active_border = {
              colors = [
                (hypr-colors.rgb "mauve")
                (hypr-colors.rgb "teal")
              ];
              angle = 45;
            };
            inactive_border = hypr-colors.rgba "surface0" "00";
          };
        };

        animations.enabled = false;
        dwindle.preserve_split = true;

        decoration = {
          rounding = 8;
          blur = {
            enabled = true;
            size = 5;
            passes = 1;
            new_optimizations = true;
          };
          shadow = {
            enabled = false;
            range = 4;
            render_power = 3;
            color = "rgba(1a1a1aee)";
          };
        };
      };

      window_rule = [
        {
          match.class = "^(kitty)$";
          workspace = "10";
          opacity = "0.85 0.94";
        }
        {
          match.class = "^(dolphin)$";
          opacity = "0.9 0.94";
        }
      ];
    };
  };
}
