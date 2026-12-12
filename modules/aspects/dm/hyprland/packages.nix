{
  den.aspects.hyprland.provides.to-users.homeManager =
    { pkgs, self', ... }:
    {
      home.packages =
        with pkgs;
        with self'.packages;
        [
          brightnessctl
          corrupter
          dunst-timer
          grimblast
          networkmanagerapplet
          hypr-input-switcher
          hypr-zoom
          hyprdim
          hyprmixer
          hyprpicker
          hyprutils
          hyprviz
          slurp
          wl-freeze
          wayscriber
        ];
    };
}
