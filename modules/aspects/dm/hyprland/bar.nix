{
  den.aspects.hyprland.provides.to-users.homeManager =
    { pkgs, self', ... }:
    {
      home.packages = with self'.packages; [
        waybar-dunst
        pkgs.waybar-lyric # waybar-cava enable
        waybar-media
      ];

      programs.waybar = {
        enable = true;
      };
    };
}
