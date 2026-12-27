{ inputs, self, ... }: {
  flake-file.inputs.hyprdvd = {
    url = "github:nevimmu/hyprdvd";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  den.aspects.hyprland = {
    nixos = {
      environment.sessionVariables.NIXOS_OZONE_WL = "1";
      programs = {
        iio-hyprland.enable = true;
        hyprland = {
          enable = true;
          withUWSM = true;
          xwayland.enable = true;
        };
      };
    };

    provides.to-users.homeManager = { lib, pkgs, ... }: {
      imports = with inputs; [ hyprdvd.homeManagerModules.default ];

      services = {
        cliphist.enable = true;
        /*
          hyprdvd = {
            enable = true;
            autoStart = true;
          };
        */
        hyprpaper = {
          enable = true;
          settings = {
            ipc = true;
            splash = false;
            wallpaper = [
              {
                monitor = "";
                path = "${self}/assets/images/wallpaper.jpg";
                fit_mode = "cover";
              }
            ];
          };
        };
        hyprpolkitagent.enable = true;
        hyprsunset = {
          enable = true;
          settings.profile = [
            {
              time = "0:00";
              temperature = 4300;
            }
          ];
        };
        wl-clip-persist.enable = true;
      };

      systemd.user = {
        targets.hyprland-session.Unit.Wants = [ "xdg-desktop-autostart.target" ];
        services =
          lib.genAttrs
            [
              "cliphist"
              "cliphist-images"
              "dunst"
              "hypridle"
              "hyprpaper"
              "hyprpolkitagent"
              "hyprsunset"
              "swayosd"
              "wl-clip-persist"
            ]
            (_: {
              Unit.ConditionEnvironment = lib.mkForce "XDG_CURRENT_DESKTOP=Hyprland";
            });
      };

      home.pointerCursor = {
        enable = true;
        name = "rose-pine-hyprcursor";
        package = pkgs.rose-pine-hyprcursor;
        size = 24;
        gtk.enable = true;
        x11.enable = true;
        hyprcursor = {
          enable = true;
          size = 24;
        };
      };

      wayland.windowManager.hyprland = {
        enable = true;
        package = null;
        portalPackage = null;
        systemd.enable = false;
        xwayland.enable = true;
        plugins = with pkgs.hyprlandPlugins; [
          hyprfocus
          hyprspace
          hypr-dynamic-cursors
          #hyprtasking
        ];
      };
    };
  };
}
