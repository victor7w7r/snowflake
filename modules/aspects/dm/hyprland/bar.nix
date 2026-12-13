{
  den.aspects.hyprland.provides.to-users.homeManager =
    {
      isHandheld,
      lib,
      pkgs,
      self',
      ...
    }:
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
          height = 8;
          margin = "0 0 0 0";

          modules-left = [
            "custom/logo"
            "custom/app"
            "group/elements"
            "group/media"
            "custom/cava"
          ];

          modules-center = [ "hyprland/workspaces" ];

          modules-right = [
            "group/stats"
            "tray"
            "clock"
          ];

          "custom/logo" = {
            "format" = "";
            "on-click" = "";
            "tooltip" = false;
          };

          "custom/app" = {
            format = "{}";
            interval = 1;
            exec = "hyprctl activewindow -j | jq -r '.. | .class? | select(.)' | tail -n1";
          };

          "group/elements" = {
            orientation = "horizontal";
            modules = [
              "hyprland/language"
              "pulseaudio"
            ];
          };

          "hyprland/language" = {
            format = "  {}";
            format-en = "US";
            format-es = "ES";
            on-click = "hyprctl switchxkblayout all next";
          };

          pulseaudio = {
            format = "<span size='14pt'>{icon}</span>  {volume}%";
            format-bluetooth = "<span size='14pt'>{icon} 󰂯</span>  {volume}%  {format_source}";
            format-bluetooth-muted = "<span size='14pt'>󰝟 󰂯</span>  {format_source}";
            format-muted = "<span size='14pt'>󰝟</span>";
            format-source = "{volume}% <span size='14pt'>󰍬</span>";
            format-source-muted = "<span size='14pt'>󰍭</span>";
            format-icons = {
              headphone = "󰋋";
              default = [
                "󰕿"
                "󰖀"
                "󰕾"
              ];
            };
            scroll-step = 1;
            on-click = "pavucontrol";
          };

          "custom/cava" = {
            exec = "${pkgs.writeShellScript "waybar-cava" ''
              ${pkgs.cava}/bin/cava -p ${pkgs.writeText "waybar-cava.conf" ''
                [general]
                bars = 14

                [input]
                method = pipewire
                source = auto

                [output]
                method = raw
                raw_target = /dev/stdout
                data_format = ascii
                ascii_max_range = 7
              ''} |
                ${pkgs.gnused}/bin/sed -u 's/;//g;s/0/▁/g;s/1/▂/g;s/2/▃/g;s/3/▄/g;s/4/▅/g;s/5/▆/g;s/6/▇/g;s/7/█/g;'
            ''}";
            format = "{}";
            tooltip = false;
            on-click = "pkill waybar & waybar";
            layer = "below";
            output = "all";
          };

          "group/media" = {
            orientation = "horizontal";
            modules = [
              "custom/prev"
              "custom/play"
              "custom/next"
            ];
          };

          "custom/prev" = {
            format = "󰒮";
            on-click = "${pkgs.playerctl}/bin/playerctl previous";
            tooltip = false;
          };

          "custom/play" = {
            exec = "${pkgs.writeShellScript "waybar-play" ''
              if [ "$(${pkgs.playerctl}/bin/playerctl status 2>/dev/null)" = "Playing" ]; then
                echo '󰏤'
              else
                echo '󰐊'
              fi
            ''}";
            interval = 1;
            format = "{}";
            on-click = "${pkgs.playerctl}/bin/playerctl play-pause";
            tooltip = false;
          };

          "custom/next" = {
            format = "󰒭";
            on-click = "${pkgs.playerctl}/bin/playerctl next";
            tooltip = false;
          };

          "hyprland/workspaces" = {
            format = "{id}";
            persistent-workspaces."*" = 4;
          };

          "group/stats" = {
            orientation = "horizontal";
            modules = [
              "network"
              "cpu"
              "memory"
              "temperature"
            ]
            ++ lib.optional isHandheld "battery";
          };

          cpu = {
            format = "﬙{usage:>3}%";
            on-click = "kitty -e btop";
          };

          memory = {
            format = "{:>3}%";
            on-click = "kitty -e btop";
          };

          temperature = {
            hwmon-path = "/sys/class/hwmon/hwmon1/temp1_input";
            critical-threshold = 80;
            format = "{icon} {temperatureC}°C";
            format-icons = [
              ""
              ""
              ""
            ];
          };

          network = {
            format-wifi = " {essid} ({signalStrength}%)";
            format-ethernet = "<span size='large'></span>";
            format-linked = " (No IP) ";
            format-disconnected = "";
            on-click = "nm-connection-editor";
            interval = 1;
            tooltip = true;
            tooltip-format = "{ifname}";
          };

          battery = {
            states = {
              warning = 20;
              critical = 10;
            };
            format = "<span size='14pt'>{icon}</span>  {capacity}%";
            format-charging = "<span size='14pt'>󰂄</span>  {capacity}%";
            format-plugged = "<span size='14pt'>󰚥</span>  {capacity}%";
            format-full = "<span size='14pt'>󰁹</span>  {capacity}%";
            format-alt = "<span size='14pt'>{icon}</span>  {time}";
            format-icons = [
              "󰂎"
              "󰁺"
              "󰁻"
              "󰁼"
              "󰁽"
              "󰁾"
              "󰁿"
              "󰂀"
              "󰂁"
              "󰂂"
              "󰁹"
            ];
          };

          tray = {
            icon-size = 14;
            spacing = 5;
          };

          clock = {
            format = "{:%d/%m %I:%M %p}";
            locale = "en_US.UTF-8";
            tooltip-format = "<tt><small>{calendar}</small></tt>";
            calendar = {
              mode = "month";
              mode-mon-col = 3;
              weeks-pos = "right";
              on-scroll = 1;
              on-click-right = "mode";
              format = {
                months = "<span color='#ffead3'><b>{}</b></span>";
                days = "<span color='#ecc6d9'><b>{}</b></span>";
                weeks = "<span color='#99ffdd'><b>W{}</b></span>";
                weekdays = "<span color='#ffcc66'><b>{}</b></span>";
                today = "<span color='#ff6699'><b><u>{}</u></b></span>";
              };
            };
          };
        };

        style = /* css */ ''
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
            font-size: 11px;
            font-weight: bold;
            min-height: 0;
          }

          window#waybar {
            padding: 0;
            background-color: rgba(36, 39, 58, 0.9);
          }

          #custom-logo {
            background-color: @mauve;
            color: @base;
            font-size: 8px;
            margin: 0;
            padding: 0 1.5em 0 1em;
            border-radius: 0 8px 8px 0;
          }

          #custom-app {
            padding: 6px 8px 6px;
            border-style: solid;
            background-color: @mauve;
            color: @base;
            border-radius: 10px;
            margin: 6px 4px;
          }

          #custom-cava {
            border-radius: 10px;
            margin: 6px 6px;
            color: @mauve;
          }

          #workspaces {
            background-color: @surface0;
            border-radius: 8px;
            margin: 6px 6px;
            padding: 0 4px;
          }

          #workspaces button {
            background: transparent;
            padding: 0 7px;
          }

          #workspaces button label {
            color: @text;
            font-family: "UbuntuMono Nerd Font";
            font-size: 14px;
          }

          #workspaces button.active label {
            color: @mauve;
          }

          #custom-prev,
          #custom-play,
          #custom-next {
            color: @mauve;
            padding: 0 6px;
          }

          #elements,
          #stats,
          #tray,
          #media,
          #clock {
            padding: 6px 8px 6px;
            border-style: solid;
            background-color: @surface0;
            opacity: 1;
            border-radius: 10px;
            margin: 6px 4px;
          }

          #cpu,
          #memory,
          #network,
          #temperature,
          #pulseaudio {
            background: transparent;
            margin: 0;
            padding: 0 5px;
          }

          #cpu {
            color: @flamingo;
          }

          #memory {
            color: @sapphire;
          }

          #temperature {
            color: @green;
          }

          #temperature.critical {
            color: @red;
          }

          #custom-layout {
            color: @rosewater;
          }

          #pulseaudio {
            color: @pink;
          }

          #clock {
            color: @teal;
          }
        '';
      };
    };
}
