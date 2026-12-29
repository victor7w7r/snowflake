{
  den.aspects.plasma.maliit = {
    nixos = { pkgs, ... }: {
      programs.dconf.enable = true;

      environment = {
        systemPackages = with pkgs; [
          dconf-editor
          maliit-framework
          maliit-keyboard
        ];
      };
    };

    homeManager = { lib, pkgs, ... }: {
      programs.plasma.configFile.kwinrc.Wayland = {
        InputMethod = {
          shellExpand = true;
          value = "${pkgs.writeTextDir "share/applications/maliit-dark.desktop" ''
            [Desktop Entry]
            Type=Application
            Name=Maliit oscuro
            Exec=${pkgs.coreutils}/bin/env QT_QUICK_CONTROLS_STYLE=org.kde.desktop ${pkgs.maliit-keyboard}/bin/maliit-keyboard
            X-KDE-Wayland-VirtualKeyboard=true
            NoDisplay=true
          ''}/share/applications/maliit-dark.desktop";
        };
        VirtualKeyboardEnabled = true;
      };
      dconf.settings = {
        "org/maliit/keyboard/maliit" = {
          auto-capitalization = "false";
          auto-completion = "false";
          enabled-languages = lib.hm.gvariant.mkArray lib.hm.gvariant.type.string [
            "en"
            "es"
            "emoji"
          ];
          spell-checking = "false";
          theme = "BreezeDark";
          device = "tablet";
          opacity = 0.9;
        };
      };
    };
  };
}
