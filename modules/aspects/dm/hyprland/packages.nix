{ inputs, ... }:
{
  flake-file.inputs = {
    hyprland-plugins = {
      url = "github:hyprwm/hyprland-plugins";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hyprfloat = {
      url = "github:nevimmu/hyprfloat";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hyprdvd = {
      url = "github:nevimmu/hyprdvd";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hyprpicker.url = "github:hyprwm/hyprpicker";
    pyprland.url = "github:hyprland-community/pyprland";
  };

  den.aspects.hyprland.provides.to-users.homeManager =
    { pkgs, self', ... }:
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
          swaybg
          wl-freeze
        ];
    };
}
