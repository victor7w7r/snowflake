{
  den.aspects.hyprland.provides.to-users.homeManager =
    { pkgs, self', ... }:
    {
      home.packages = with self'.packages; [
        waybar-dunst
        pkgs.waybar-lyric # waybar-cava enable
        waybar-media
      ];

      programs.waybar = {
        enable = true;
        settings.mainBar = {
          position = "top";
          margin-top = 6;
          margin-right = 6;
          margin-bottom = 0;
          margin-left = 6;
          modules-left = [
            "wlr/workspaces"
            "cpu"
            "temperature"
            "memory"
          ];

          modules-center = [
            "custom/focused-app"
          ];

          modules-right = [
            "network"
            "pulseaudio"
            "tray"
            "battery"
            "clock"
          ];

          "custom/logo" = {
            format = "";
          };

          cpu = {
            format = "<span size='large'></span>  {usage}%";
            tooltip = false;
          };

          memory = {
            format = "<span size='large'></span>  {}%";
          };

          temperature = {
            critical-threshold = 80;
            format = "{icon} {temperatureC}°C";
            format-icons = [
              ""
              ""
              ""
            ];
          };

          "wlr/workspaces" = {
            format = "{icon}";
            on-click = "activate";
            format-icons = {
              format = "{name}";
              active-only = "true";
            };
          };

          clock = {
            format = "<span size='large'></span>  {:%a %d %b <span size='large'></span>  %H:%M}";
            interval = 1;
          };

          battery = {
            states = {
              warning = 30;
              critical = 15;
            };

            format = "{icon} {capacity}%";
            format-charging = " {capacity}%";
            format-plugged = "{capacity}%";
            format-alt = "{time} {icon}";
            format-full = " {capacity}%";
            format-icons = [
              ""
              ""
              ""
            ];
          };

          network = {
            width = 120;
            format-wifi = " {essid} ({signalStrength}%)";
            format-ethernet = "<span size='large'></span>   {bandwidthDownBits}  {bandwidthUpBits}";
            format-linked = " (No IP) ";
            format-disconnected = "睊";
            interval = 1;
            tooltip = true;
            tooltip-format = "{ifname}";
          };

          pulseaudio = {
            format = "<span size='large'>{icon}</span>  {volume}%";
            format-bluetooth = "{volume}% <span size='large'>{icon}</span>  {format_source}";
            format-bluetooth-muted = "<span size='large'>ﱝ{icon}</span>  {format_source}";
            format-muted = "<span size='large'>ﱝ</span>";
            format-source = "{volume}% <span size='medium'></span>";
            format-source-muted = "<span size='medium'></span>";
            format-icons = {
              headphones = "";
              default = [ "墳" ];
            };
            on-click = "pavucontrol";
          };

          tray = {
            spacing = 10;
          };

          "custom/focused-app" = {
            format = "{}";
            interval = 1;
            exec = "hyprctl activewindow -j | jq -r '.. | .class? | select(.)' | tail -n1";
          };
        };
        style = ''
          @define-color base   #24273a;
          @define-color mantle #1e2030;
          @define-color crust  #181926;

          @define-color text     #cad3f5;
          @define-color subtext0 #a5adcb;
          @define-color subtext1 #b8c0e0;

          @define-color surface0 #363a4f;
          @define-color surface1 #494d64;
          @define-color surface2 #5b6078;

          @define-color overlay0 #6e738d;
          @define-color overlay1 #8087a2;
          @define-color overlay2 #939ab7;

          @define-color blue      #8aadf4;
          @define-color lavender  #b7bdf8;
          @define-color sapphire  #7dc4e4;
          @define-color sky       #91d7e3;
          @define-color teal      #8bd5ca;
          @define-color green     #a6da95;
          @define-color yellow    #eed49f;
          @define-color peach     #f5a97f;
          @define-color maroon    #ee99a0;
          @define-color red       #ed8796;
          @define-color mauve     #c6a0f6;
          @define-color pink      #f5bde6;
          @define-color flamingo  #f0c6c6;
          @define-color rosewater #f4dbd6;

          * {
            font-family: Iosevka Nerd Font, Material Symbols Rounded;
            font-size: 11px;
            /* font-weight: bold; */
          }

          window#waybar {
            background-color: @surface0;
            margin: 6px 6px 0 6px;
            border-radius: 8px;
          }

          #workspaces {
            margin-right: 8px;
          }

          #workspaces button {
            color: @pink;
            box-shadow: inset 0 -3px transparent;
            transition: all 0.5s cubic-bezier(0.55, -0.68, 0.48, 1.68);
          }

          #workspaces button.active {
            color: @surface0;
            background-color: @mauve;
          }

          #workspaces button:hover {
            color: @rosewater;
          }

          #cpu {
            color: @green;
          }

          #temperature {
            color: @lavender;
          }

          #memory {
            color: @blue;
          }

          #cpu,
          #memory {
            padding: 0 10px;
          }

          #tray,
          #network,
          #backlight,
          #clock,
          #battery,
          #pulseaudio,
          #custom-lock,
          #custom-power {
            padding: 0 10px;
          }

          #custom-logo {
            padding: 0 14px 0 10px;
            background-color: @lavender;
          }

          /* special borders */
          #network {
            border-radius: 8px 0 0 8px;
          }

          #battery {
            color: @lavender;
          }

          #clock {
            color: @lavender;
          }

          #network {
            color: @flamingo;
          }

          #backlight {
            color: @yellow;
          }

          #pulseaudio {
            color: @pink;
          }

          #pulseaudio.muted {
            color: @red;
          }

          #custom-power {
            border-radius: 1rem;
            color: @red;
            margin-bottom: 1rem;
          }

          tooltip {
            background: @base;
            border: 1px solid @pink;
          }

          tooltip label {
            color: @text;
          }
        '';
      };
    };
}
