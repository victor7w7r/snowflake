{
  den.aspects.plasma.touch-keyboard = {
    nixos = { pkgs, ... }: {
      environment = {
        systemPackages = with pkgs; [ kdePackages.plasma-keyboard ];
        etc."xdg/kwinrc".source = (pkgs.formats.ini { }).generate "kwinrc" {
          Wayland."InputMethod[$e]" = "${pkgs.kdePackages.plasma-keyboard}/share/applications/org.kde.plasma.keyboard.desktop";
          Wayland.VirtualKeyboardEnabled = "true";
          "org.kde.kdecoration2".NoPlugin = "true";
        };
      };
    };

    homeManager.programs.plasma.configFile = {
      plasmakeyboardrc.General = {
        enabledLocales = "es_ES,en_US";
        autoCapitalizationEnabled = "false";
      };
      kwinrc.Wayland = {
        InputMethod = {
          shellExpand = true;
          value = "/run/current-system/sw/share/applications/org.kde.plasma.keyboard.desktop";
        };
        VirtualKeyboardEnabled = true;
      };
    };
  };
}
