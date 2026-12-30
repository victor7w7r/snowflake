{
  den.aspects.hyprland.homeManager =
    { lib, pkgs, ... }:
    let
      mkLua = lib.generators.mkLuaInline;
      mod = "SUPER";
      osd = "${pkgs.swayosd}/bin/swayosd-client";
      exec = cmd: ''hl.dsp.exec_cmd("${cmd}")'';
      bind = key: action: {
        _args = [
          key
          (mkLua action)
        ];
      };
      bindOpts = key: action: opts: {
        _args = [
          key
          (mkLua action)
          opts
        ];
      };
      workspaceBinds = lib.concatMap (
        i:
        let
          key = if i == 10 then "0" else toString i;
        in
        [
          (bind "${mod} + ${key}" "hl.dsp.focus({ workspace = ${toString i} })")
          (bind "${mod} + SHIFT + ${key}" "hl.dsp.window.move({ workspace = ${toString i} })")
        ]
      ) (lib.range 1 10);
    in
    {
      wayland.windowManager.hyprland.settings = {
        mainMod._var = mod;
        bind = [
          (bind "${mod} + E" (exec "dolphin"))
          (bind "${mod} + W" (exec "zen-beta"))
          (bind "${mod} + Y" (exec "rio -e yazi"))
          (bind "${mod} + T" (exec "rio"))
          (bind "${mod} + R" (exec "wofi --show drun"))
          (bind "${mod} + SHIFT + L" (exec "wlogout-menu"))
          (bind "${mod} + SPACE" (exec "hyprctl switchxkblayout all next"))

          (bind "${mod} + Q" "hl.dsp.window.close()")
          (bind "${mod} + SHIFT + Q" "hl.dsp.window.kill()")
          (bind "${mod} + V" ''hl.dsp.window.float({ action = "toggle" })'')
          (bind "${mod} + P" "hl.dsp.window.pseudo()")
          (bind "${mod} + F" ''hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" })'')

          (bind "${mod} + SHIFT + C" (exec "hyprpicker | wl-copy"))
          (bind "${mod} + SHIFT + V" (exec "cliphist list | wofi --dmenu | cliphist decode | wl-copy"))
          (bind "Print" (exec "hyprshot -m region"))

          (bind "${mod} + H" ''hl.dsp.focus({ direction = "left" })'')
          (bind "${mod} + L" ''hl.dsp.focus({ direction = "right" })'')
          (bind "${mod} + K" ''hl.dsp.focus({ direction = "up" })'')
          (bind "${mod} + J" ''hl.dsp.focus({ direction = "down" })'')

          (bind "${mod} + Right" "hl.dsp.window.resize({ x = 30, y = 0, relative = true })")
          (bind "s${mod} + Left" "hl.dsp.window.resize({ x = -30, y = 0, relative = true })")
          (bind "${mod} + Up" "hl.dsp.window.resize({ x = 0, y = -30, relative = true })")
          (bind "${mod} + Down" "hl.dsp.window.resize({ x = 0, y = 30, relative = true })")

          (bind "${mod} + CTRL + H" ''hl.dsp.window.move({ direction = "left" })'')
          (bind "${mod} + CTRL + J" ''hl.dsp.window.move({ direction = "down" })'')
          (bind "${mod} + CTRL + K" ''hl.dsp.window.move({ direction = "up" })'')
          (bind "${mod} + CTRL + L" ''hl.dsp.window.move({ direction = "right" })'')

          (bind "${mod} + mouse_down" ''hl.dsp.focus({ workspace = "e+1" })'')
          (bind "${mod} + mouse_up" ''hl.dsp.focus({ workspace = "e-1" })'')
          (bind "${mod} + Tab" ''hl.dsp.focus({ workspace = "e+1" })'')
          (bind "ALT + Tab" ''hl.dsp.focus({ workspace = "e+1" })'')
          (bind "${mod} + SHIFT + Tab" ''hl.dsp.focus({ workspace = "e-1" })'')
          (bind "ALT + SHIFT + Tab" ''hl.dsp.focus({ workspace = "e-1" })'')

          (bindOpts "${mod} + mouse:272" "hl.dsp.window.drag()" { mouse = true; })
          (bindOpts "${mod} + mouse:273" "hl.dsp.window.resize()" { mouse = true; })

          (bindOpts "XF86AudioRaiseVolume" (exec "${osd} --output-volume raise") {
            repeating = true;
            locked = true;
          })
          (bindOpts "XF86AudioLowerVolume" (exec "${osd} --output-volume lower") {
            repeating = true;
            locked = true;
          })
          (bindOpts "XF86AudioMute" (exec "${osd} --output-volume mute-toggle") { locked = true; })
          (bindOpts "XF86AudioMicMute" (exec "${osd} --input-volume mute-toggle") { locked = true; })

          (bindOpts "XF86MonBrightnessUp" (exec "${osd} --brightness raise") {
            repeating = true;
            locked = true;
          })
          (bindOpts "XF86MonBrightnessDown" (exec "${osd} --brightness lower") {
            repeating = true;
            locked = true;
          })

          (bindOpts "XF86AudioPlay" (exec "${osd} --playerctl play-pause") { locked = true; })
          (bindOpts "XF86AudioNext" (exec "${osd} --playerctl next") { locked = true; })
          (bindOpts "XF86AudioPrev" (exec "${osd} --playerctl previous") { locked = true; })
        ]
        ++ workspaceBinds;
      };
    };
}
