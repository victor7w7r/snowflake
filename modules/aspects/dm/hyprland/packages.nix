{ inputs, ... }:
{
  flake-file.inputs = {
    hyprland.url = "https://flakehub.com/f/hyprwm/Hyprland/0.57.2";

    hyprland-plugins = {
      url = "github:hyprwm/hyprland-plugins";
      inputs.hyprland.follows = "hyprland";
    };

    hyprfloat = {
      url = "github:nevimmu/hyprfloat";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hyprdvd = {
      url = "github:nevimmu/hyprdvd";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    rofi-tools.url = "github:szaffarano/rofi-tools";
    hyprpicker.url = "github:hyprwm/hyprpicker";
    pyprland.url = "github:hyprland-community/pyprland";
  };

  den.aspects.hyprland.provides.to-users.homeManager =
    {
      pkgs,
      self',
      inputs',
      ...
    }:
    {
      imports = with inputs; [
        hyprfloat.homeManagerModules.default
        hyprdvd.homeManagerModules.default
      ];

      home.packages =
        with pkgs;
        with self'.packages;
        [
          #pyprland.packages."x86_64-linux".pyprland
          brightnessctl
          corrupter
          dmenu-rs
          dunst-timer
          figlet
          glib
          grimblast
          hypr-input-switcher
          hypr-zoom
          hyprdim
          hyprlock
          hyprmixer
          hyprmon
          hyprnome
          hyprpicker
          hyprutils
          hyprviz
          inputs'.rofi-tools.packages.default
          rofi-bluetooth
          rofi-calc
          rofi-emoji
          rofi-file-browser
          rofi-power-menu
          rofi-process-killer
          rofi-tmux
          rofimoji
          slurp
          spofi
          swaybg
          swaylock-effects
          swaylock-fancy
          waybar-dunst
          waybar-lyric # waybar-cava enable
          waybar-media
          wf-recorder
          wl-clip-persist
          wl-freeze
          #https://github.com/newmanls/rofi-themes-collection - userscript
        ];
    };
}
