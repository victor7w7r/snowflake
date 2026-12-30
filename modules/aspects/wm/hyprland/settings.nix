{ hypr-colors, ... }: {
  den.aspects.hyprland.homeManager =
    {
      lib,
      pkgs,
      isMain,
      ...
    }:
    {
      gtk.iconTheme = lib.mkForce {
        name = "Adwaita";
        package = pkgs.adwaita-icon-theme;
      };

      qt.platformTheme.name = lib.mkForce "kde";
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

        workspace_rule =
          if isMain then
            [
              {
                workspace = "1";
                monitor = "DP-1";
                persistent = true;
                default = true;
              }
              {
                workspace = "2";
                monitor = "DP-1";
                persistent = true;
              }

              {
                workspace = "3";
                monitor = "DP-3";
                persistent = true;
                default = true;
              }
              {
                workspace = "4";
                monitor = "DP-3";
                persistent = true;
              }
              {
                workspace = "5";
                monitor = "DP-3";
                persistent = true;
              }

              {
                workspace = "6";
                monitor = "DP-2";
                persistent = true;
                default = true;
              }
              {
                workspace = "7";
                monitor = "DP-2";
                persistent = true;
              }
            ]
          else
            [ ];

        monitor =
          if isMain then
            [
              {
                output = "DP-1";
                mode = "preferred";
                position = "0x132";
                scale = 1;
              }
              {
                output = "DP-3";
                mode = "1600x900@60";
                position = "1024x0";
              }
              {
                output = "DP-2";
                mode = "preferred";
                position = "2624x132";
              }
            ]
          else
            [
              {
                output = "";
                mode = "preferred";
                position = "auto";
                scale = 1;
              }
            ];

        config = {
          cursor = {
            no_warps = true;
            warp_on_change_workspace = 0;
          };

          input = {
            accel_profile = "flat";
            follow_mouse = 1;
            kb_layout = "us,latam";
            kb_variant = "altgr-intl,";
            kb_options = "grp:alt_shift_toggle";
            numlock_by_default = true;
            sensitivity = -0.2;
            touchpad.natural_scroll = false;
          };

          general = {
            layout = "dwindle";
            gaps_in = 4;
            gaps_out = 4;
            border_size = 2;
            col = {
              active_border = {
                colors = [
                  (hypr-colors.rgb "mauve")
                  (hypr-colors.rgb "teal")
                ];
                angle = 45;
              };
              inactive_border = {
                colors = [ (hypr-colors.rgba "surface0" "00") ];
                angle = 45;
              };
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
            "blur on, ignore_alpha 0.1, match:namespace wofi"
            "blur on, ignore_alpha 0.2, match:namespace swayosd"
          ];
        };

        window_rule = [
          {
            match.class = "^(rio)$";
            workspace = if isMain then "4" else "2";
            opacity = "1.0 override 1.0 override";
          }
          {
            match.title = "^(float_rio)$";
            float = true;
            center = true;
            size = "950 600";
          }
          {
            match.title = "org.pulseaudio.pavucontrol";
            float = true;
            size = "500 450";
          }
        ];
      };
    };
}
