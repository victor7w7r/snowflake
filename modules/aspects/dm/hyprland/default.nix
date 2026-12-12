{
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

    provides.to-users.homeManager = { pkgs, ... }: {
      services = {
        cliphist.enable = true;
        dunst.enable = false;
        hypridle.enable = true;
        hyprpaper.enable = false;
        hyprpolkitagent.enable = true;
        hyprshell.enable = true;
        hyprsunset.enable = true;
        wl-clip-persist.enable = true;
        #network-manager-applet.enable = true;
        wob.enable = true;
      };

      systemd.user = {
        targets.hyprland-session.Unit.Wants = [ "xdg-desktop-autostart.target" ];
        services = {
          hyprshell.Unit.ConditionEnvironment = "XDG_CURRENT_DESKTOP=Hyprland";
          dunst.Unit.ConditionEnvironment = "XDG_CURRENT_DESKTOP=Hyprland";
        };
      };

      programs = {
        bemenu.enable = true;
        hyprshot.enable = true;
        wlogout.enable = true;
      };

      wayland.windowManager.hyprland = {
        enable = true;
        package = null;
        portalPackage = null;
        systemd.enable = false;
        xwayland.enable = true;
        plugins = with pkgs; [
          # hyprlandPlugins.hyprgrass
        ];
      };
    };
  };
}
