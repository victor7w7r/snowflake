{ __findFile, ... }: {
  flake-file.inputs = {
    siyuan-nix.url = "github:mtul0729/siyuan-nix";
    rustyard.url = "github:rustyardorg/rustyard";
  };

  den.aspects.programs.default-apps = { user, ... }: {
    #includes = [ (<den/insecure> [ "electron-40.10.5" ]) ];

    nixos = {
      environment.persistence."/nix/persist".users."${user.name}".directories = [
        ".config/legcord"
        ".config/siyuan"
        ".config/SiYuan-Electron"
        ".config/vlc"
        ".local/share/com.vixalien.sticky"
        ".local/share/jdownloader"
        ".local/share/PrismLauncher"
        ".local/share/vlc"
      ];

      programs.appimage = {
        enable = true;
        binfmt = true;
      };
    };

    provides.to-users.homeManager =
      {
        isPhone,
        isX86,
        isMain,
        lib,
        pkgs,
        self',
        inputs',
        ...
      }:
      {
        home.packages =
          with pkgs;
          with self'.packages;
          [
            #mission-center
            clamtk
            cool-retro-term
            czkawka-full
            fclones-gui
            gparted
            inputs'.rustyard.packages.rustyard
            inputs'.siyuan-nix.packages.siyuan-client
            qdiskinfo
            rnote
          ]
          ++ (lib.optionals (!isPhone) [
            #snapper-gui
            btrfs-assistant
            jdownloader
            kid3-kde
            legcord
            self'.packages.repair-usb-disc-gtk4
            sonic-visualiser
            sticky-notes
            telegram-desktop
            tenacity
            testdisk-qt
            vlc
            woeusb-ng
          ])
          ++ (lib.optionals isX86 [
            cpu-x
            xpipe
          ]);
      }
      // (lib.optionalAttrs isMain {
        xdg.configFile."autostart/siyuan.desktop".text = ''
          [Desktop Entry]
          Type=Application
          Name=Siyuan
          Exec=${inputs'.siyuan-nix.packages.siyuan-client}/bin/siyuan
          Terminal=false
        '';
      });
  };
}
