{

  den.aspects.hyprland.provides.to-users.homeManager =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        waybar-dunst
        waybar-lyric # waybar-cava enable
        waybar-media
      ];

      programs.waybar = {
        enable = true;
      };
    };
}
