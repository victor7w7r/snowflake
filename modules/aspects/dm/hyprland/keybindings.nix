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
    in
    {
      wayland.windowManager.hyprland.settings.bind = [
        (bind "SUPER + F" (exec "thunar"))
        (bind "SUPER + W" (exec "librewolf"))
        (bind "SUPER + E" (exec "kitty -e yazi"))
        (bind "SUPER + T" (exec "kitty"))
        (bind "SUPER + R" (exec "wofi --show drun"))
        (bind "SUPER + Q" "hl.dsp.window.close()")
        (bind "SUPER + SHIFT + Q" "hl.dsp.window.kill()")
      ];
    };
}
