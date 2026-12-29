{
  den.aspects.plasma.maliit = {
    nixos = { pkgs, ... }: {
      programs.dconf.enable = true;

      environment = {
        sessionVariables.QT_QUICK_CONTROLS_STYLE = "org.kde.desktop";
        systemPackages = with pkgs; [
          dconf-editor
          maliit-framework
          maliit-keyboard
        ];
      };
    };

    homeManager = { lib, pkgs, ... }: {
      programs.plasma.configFile.kwinrc.Wayland = {
        InputMethod = "${pkgs.maliit-keyboard}/share/applications/com.github.maliit.keyboard.desktop";
        VirtualKeyboardEnabled = true;
      };
      dconf.settings = {
        "org/maliit/keyboard/maliit" = {
          enabled-languages = lib.hm.gvariant.mkArray lib.hm.gvariant.type.string [
            "en"
            "es"
            "emoji"
          ];
          auto-capitalization = false;
          theme = "BreezeDark";
        };
      };
    };
  };
}
