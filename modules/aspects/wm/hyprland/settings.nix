{ hypr-colors, ... }: {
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
            hl.exec_cmd("hypridle")
            hl.exec_cmd("cliphist")
            hl.exec_cmd("hyprsunset")
            hl.exec_cmd("waybar")
          end
        '')
      ];

      monitor = [
        {
          output = "";
          mode = "preferred";
          position = "auto";
          scale = 1.6;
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

      config = {
        input = {
          accel_profile = "flat";
          follow_mouse = 1;
          kb_layout = "us,es";
          kb_variant = "intl";
          kb_options = "grp:alt_shift_toggle";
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

        dwindle = {
          force_split = 0;
          special_scale_factor = 1.0;
          split_width_multiplier = 1.0;
          use_active_for_splits = true;
          preserve_split = true;
        };

        misc = {
          animate_manual_resizes = false;
          disable_autoreload = true;
          disable_hyprland_logo = true;
          layers_hog_keyboard_focus = true;
          enable_swallow = true;
          focus_on_activate = true;
        };

        decoration = {
          rounding = 4;
          blur = {
            enabled = true;
            size = 6;
            passes = 2;
            noise = 0;
            contrast = 1.400;
            new_optimizations = true;
          };
          shadow = {
            enabled = false;
            range = 4;
            render_power = 3;
            color = "rgba(1a1a1aee)";
          };
        };

        layerrule = [
          "blur on, ignore_alpha 0.1, match:namespace waybar"
          "blur on, ignore_alpha 0.2, match:namespace wofi"
          "blur on, ignore_alpha 0.2, match:namespace swayosd"
        ];
      };

      window_rule = [
        {
          match.class = "^(kitty)$";
          workspace = "10";
          opacity = "0.85 0.94";
        }
        {
          match.title = "^(float_kitty)$";
          float = true;
          center = true;
          size = "950 600";
        }
        {
          match.class = "^(dolphin)$";
          opacity = "0.9 0.94";
        }
      ];
    };
  };
}
