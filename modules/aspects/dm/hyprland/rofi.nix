{
  flake-file.inputs.rofi-tools.url = "github:szaffarano/rofi-tools";

  den.aspects.hyprland.provides.to-users.homeManager =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        inputs'.rofi-tools.packages.default
        rofi-bluetooth
        rofi-file-browser
        rofi-power-menu
        rofi-process-killer
        rofimoji
        #https://github.com/newmanls/rofi-themes-collection - userscript
      ];

      programs.rofi = {
        enable = true;
      };
    };
}
