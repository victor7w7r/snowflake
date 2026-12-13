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
          layer = "top";
          height = 10;
          margin = "0 0 0 0";

          modules-left = [
            "custom/logo"
          ];
          modules-center = [ "hyprland/workspaces" ];
          modules-right = [
            "network"
            "tray"
            "clock"
          ];

          "custom/logo" = {
            "format" = "";
            return-type = "json";
            "on-click" = "";
            "tooltip" = false;
          };

          network = {
            # "interface" = "wlp2s0";
            format = "⚠  Disabled";
            format-wifi = "  {essid}";
            format-ethernet = "  Wired";
            format-disconnected = "⚠  Disconnected";
            on-click = "nm-connection-editor";
          };

          tray = {
            icon-size = 14;
            spacing = 5;
          };

          /*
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
          */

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
            color: @lavender;
            border: 0;
            padding: 0 0;
            font-family: UbuntuMono;
            font-size: 12px;
            font-weight: bold;
            min-height: 0;
          }

          #workspaces button {
            color: @base;
            border-radius: 50%;
            margin: 0px 0px;
            padding: 0 4px;
          }

          window#waybar {
            border: none;
            background-color: rgba(36, 39, 58, 0.6);
          }

          #custom-logo {
            background-color: @mauve;
            color: @base;
            padding-right: 1.5em;
            padding-left: 1em;
            margin-left: 0;
            border-radius: 0.5em;
          }

          #clock,
          #custom-swap,
          #custom-cava-internal,
          #battery,
          #cpu,
          #memory,
          #idle_inhibitor,
          #temperature,
          #custom-keyboard-layout,
          #backlight,
          #network,
          #pulseaudio,
          #mode,
          #tray,
          #custom-power,
          #custom-pacman,
          #custom-launcher,
          #mpd {
            padding: 5px 8px;
            border-style: solid;
            background-color: shade(@base, 1);
            opacity: 1;
            margin: 8px 0;
          }

          #clock {
            color: @sky;
            border-radius: 10px;
            margin: 8px 10px;
          }

          #tray {
            margin: 8px 10px;
            border-radius: 10px;
          }
        '';
      };
    };
}
