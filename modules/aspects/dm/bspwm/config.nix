{
  den.aspects.bspwm.provides.to-users.homeManager.xsession = {
    enable = true;
    scriptPath = ".xsession-hm";
    windowManager.bspwm = {
      enable = true;
      extraConfig = ''
        systemctl --user start graphical-session-bspwm.target

        export gap=8

        bspc config window_gap $gap;
        bspc config top_padding -2
        bspc config left_padding -$gap
        bspc config right_padding -$gap
        bspc config bottom_padding -$gap

        bspc config gapless_monocle     false
        bspc config borderless_monocle  true
        bspc config single_monocle true
        bspc config remove_disabled_monitors true
        bspc config remove_unplugged_monitors true

        bspc monitor -d 1 2 3 4
        bspc config normal_border_color     "#3b195e"
        bspc config focused_border_color    "#5b288f"
        bspc config presel_feedback_color   "#4b2670"
        bspc config border_width 4
      '';
    };
  };
}
