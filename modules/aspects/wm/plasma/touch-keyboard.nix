{
  den.aspects.plasma.touch-keyboard = {
    nixos = { pkgs, ... }: {
      environment = {
        systemPackages = with pkgs; [ kdePackages.plasma-keyboard ];
        etc."xdg/kwinrc".Wayland."InputMethod[$e]" = "${pkgs.kdePackages.plasma-keyboard}/share/applications/org.kde.plasma.keyboard.desktop";
      };
    };

    homeManager.programs.plasma.configFile.kwinrc.Wayland = {
      InputMethod = {
        shellExpand = true;
        value = "/run/current-system/sw/share/applications/org.kde.plasma.keyboard.desktop";
      };
      VirtualKeyboardEnabled = true;
    };
  };
}
