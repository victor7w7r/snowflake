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
          hyprshot
          hyprviz
          slurp
          wl-freeze
          wayscriber
          (pkgs.writeShellScriptBin "wlogout-menu" ''
            read -r w h < <(hyprctl -j monitors | ${pkgs.jq}/bin/jq -r '
              .[] | select(.focused)
              | (if .transform % 2 == 1 then [.height, .width] else [.width, .height] end) as [$w, $h]
              | "\($w / .scale | floor) \($h / .scale | floor)"')

            ${pkgs.wlogout}/bin/wlogout -b 6 \
              -T $((h * 25 / 100)) -B $((h * 25 / 100)) \
              -L $((w * 13 / 100)) -R $((w * 13 / 100))
          '')
        ];
    };
}
