{
  den.aspects.hyprland.provides.to-users.homeManager =
    {
      pkgs,
      ...
    }:
    {
      systemd.user.targets.hyprland-session.Unit.Wants = [ "xdg-desktop-autostart.target" ];

      services = {
        cliphist.enable = true;
        dunst.enable = true;
        hypridle.enable = true;
        hyprpolkitagent.enable = true;
        hyprpaper.enable = true;
        hyprshell.enable = true;
        #hyprshot.enable = true;
        hyprsunset.enable = true;
        network-manager-applet.enable = true;
        wob.enable = true;
      };

      programs = {
        wlogout.enable = true;
        #uwsm.enable = true;
        bemenu.enable = true;
        #iio-hyprland.enable = true;
        tofi.enable = true;
        waybar.enable = true;
      };

      wayland.windowManager.hyprland = {
        systemd.enable = true;
        enable = true;
        xwayland.enable = true;
        plugins = with pkgs; [
          # hyprlandPlugins.hyprgrass
        ];
      };
    };
}
