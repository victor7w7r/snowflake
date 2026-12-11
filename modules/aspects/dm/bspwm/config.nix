{ self, ... }: {
  den.aspects.bspwm.provides.to-users.homeManager = { pkgs, ... }: {
    xsession = {
      enable = true;
      scriptPath = ".xsession-hm";
      windowManager.bspwm = {
        enable = true;
        monitors = {
          focused = [
            "1"
            "2"
            "3"
            "4"
          ];
        };
        extraConfig = ''
          systemctl --user start graphical-session-bspwm.target

          export gap=8

          bspc config window_gap $gap;
          bspc config top_padding 15
          bspc config left_padding -$gap
          bspc config right_padding -$gap
          bspc config bottom_padding -$gap

          bspc config gapless_monocle     false
          bspc config borderless_monocle  true
          bspc config single_monocle true
          bspc config remove_disabled_monitors true
          bspc config remove_unplugged_monitors true

          bspc config normal_border_color     "#2e1547"
          bspc config focused_border_color    "#3b195e"
          bspc config presel_feedback_color   "#4b2670"
          bspc config border_width 2
          bspc config split_radio 0.5

          ${pkgs.feh}/bin/feh --no-fehbg --bg-fill "${self}/assets/images/wallpaper.jpg"
        '';
      };
    };
  };
}
