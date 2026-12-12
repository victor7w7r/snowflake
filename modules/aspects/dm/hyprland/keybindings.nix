{
  den.aspects.hyprland.provides.to-users.homeManager =
    { lib, ... }:
    let
      mkLua = lib.generators.mkLuaInline;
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
          (bind "SUPER + ${key}" "hl.dsp.focus({ workspace = ${toString i} })")
          (bind "SUPER + SHIFT + ${key}" "hl.dsp.window.move({ workspace = ${toString i} })")
        ]
      ) (lib.range 1 10);
    in
    {
      wayland.windowManager.hyprland.settings = {
        mainMod._var = "ALT";
        bind = [
          (bind "SUPER + E" (exec "thunar"))
          (bind "SUPER + W" (exec "librewolf"))
          (bind "SUPER + Y" (exec "kitty -e yazi"))
          (bind "SUPER + T" (exec "kitty"))
          (bind "SUPER + R" (exec "wofi --show drun"))
          (bind "SUPER + L" (exec "wlogout"))

          (bind "SUPER + Q" "hl.dsp.window.close()")
          (bind "SUPER + SHIFT + Q" "hl.dsp.window.kill()")
          (bind "SUPER + V" ''hl.dsp.window.float({ action = "toggle" })'')
          (bind "SUPER + P" "hl.dsp.window.pseudo()")
          (bind "SUPER + S" ''hl.dsp.layout("togglesplit")'')
          (bind "SUPER + F" ''hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" })'')

          (bind "SUPER + H" ''hl.dsp.focus({ direction = "left" })'')
          (bind "SUPER + L" ''hl.dsp.focus({ direction = "right" })'')
          (bind "SUPER + K" ''hl.dsp.focus({ direction = "up" })'')
          (bind "SUPER + J" ''hl.dsp.focus({ direction = "down" })'')

          (bind "SUPER + Right" ''hl.dsp.window.resize({ x = 30, y = 0, relative = "true" })'')
          (bind "SUPER + Left" ''hl.dsp.window.resize({ x = -30, y = 0, relative = "true" })'')
          (bind "SUPER + Up" ''hl.dsp.window.resize({ x = 0, y = -30, relative = "true" })'')
          (bind "SUPER + Down" ''hl.dsp.window.resize({ x = 0, y = 30, relative = "true" })'')

          (bind "SUPER + mouse_down" ''hl.dsp.focus({ workspace = "e+1" })'')
          (bind "SUPER + mouse_up" ''hl.dsp.focus({ workspace = "e-1" })'')
          (bind "SUPER + Tab" ''hl.dsp.focus({ workspace = "e+1" })'')
          (bind "SUPER + SHIFT + Tab" ''hl.dsp.focus({ workspace = "e-1" })'')

          (bindOpts "SUPER + mouse:272" "hl.dsp.window.drag()" { mouse = true; })
          (bindOpts "SUPER + mouse:273" "hl.dsp.window.resize()" { mouse = true; })

          (bindOpts "XF86AudioRaiseVolume" (exec "amixer set Master 5%+") { repeating = true; })
          (bindOpts "XF86AudioLowerVolume" (exec "amixer set Master 5%-") { repeating = true; })
          (bind "XF86AudioMute" (exec "amixer set Master toggle"))
          (bind "XF86AudioPlay" (exec "playerctl play-pause"))
          (bind "XF86AudioNext" (exec "playerctl next"))
          (bind "XF86AudioPrev" (exec "playerctl previous"))
        ]
        ++ workspaceBinds;
      };
    };
}
