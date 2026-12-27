{
  flake-file.inputs.nixpkgs-gtk2.url = "github:NixOS/nixpkgs/48199e04590301db3a47603919037df65c828797";

  den.aspects.graphics = {
    nixos = { lib, pkgs, ... }: {
      environment = {
        systemPackages = with pkgs; [
          libinput
          evemu
        ];
        pathsToLink = [ "/share/xdg-desktop-portal" ];
      };
      hardware.uinput.enable = true;
      services = {
        gvfs.enable = true;
        xserver.enable = lib.mkForce true;
        libinput = {
          enable = true;
          mouse.accelProfile = "flat";
          touchpad = {
            naturalScrolling = true;
            accelProfile = "flat";
            tapping = true;
            accelSpeed = "0.75";
          };
        };
      };
      xdg = {
        mime.enable = true;
        autostart.enable = true;
        menus.enable = true;
        sounds.enable = true;
        icons.enable = true;
        terminal-exec.enable = true;
        portal = {
          enable = true;
          config.common.default = "*";
          xdgOpenUsePortal = true;
          extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
        };
      };
    };

    provides.to-users.homeManager =
      {
        config,
        pkgs,
        inputs',
        ...
      }:
      {
        xdg = {
          configFile = {
            "xkb/symbols/custom".text = ''
               hidden partial modifier_keys
               xkb_symbols "caps_lock_instant" {
              	key <CAPS> {
               		type="ALPHABETIC",
               		repeat=No,
               		symbols[Group1] = [ Caps_Lock, Caps_Lock ],
               		actions[Group1] = [ LockMods(modifiers=Lock),
              			LockMods(modifiers=Shift+Lock,affect=unlock) ]
              	};
               };
            '';
            "mimeapps.list".force = true;
            "xkb/rules/evdev".text = ''
              ! option                  = symbols
                custom:caps_lock_instant = +custom(caps_lock_instant)
              ! include %S/evdev
            '';
          };
          mimeApps.enable = true;
          configFile.userDirs = {
            enable = true;
            createDirectories = true;
            download = "${config.home.homeDirectory}/Descargas";
            documents = "${config.home.homeDirectory}/Documentos";
            pictures = "${config.home.homeDirectory}/Imagenes";
            projects = null;
            music = null;
            videos = null;
            templates = null;
            publicShare = null;
          };
        };

        gtk = {
          enable = true;
          font = {
            name = "JetBrainsMono Nerd Font";
            size = 11;
          };
          cursorTheme = {
            package = pkgs.capitaine-cursors;
            name = "capitaine-cursors";
            size = 24;
          };
          iconTheme = {
            name = "Colloid-Purple-Catppuccin-Dark";
            package = pkgs.colloid-icon-theme.override {
              schemeVariants = [ "catppuccin" ];
              colorVariants = [ "purple" ];
            };
          };
          theme = {
            name = "Layan-Dark";
            package = inputs'.nixpkgs-gtk2.legacyPackages.layan-gtk-theme;
          };
          gtk2.extraConfig = "
            gtk-primary-button-wraps-slider = 1
            gtk-toolbar-style = 3
            gtk-menu-images = 1
            gtk-button-images = 1
            gtk-enable-mnemonics = 0
          ";
          gtk3.extraConfig = {
            gtk-application-prefer-dark-theme = true;
            gtk-button-images = true;
            gtk-menu-images = true;
            gtk-toolbar-style = 3;
          };
          gtk4.extraConfig.Settings = "gtk-application-prefer-dark-theme=1";
        };

        home.packages = with pkgs; [
          dconf
          inputs'.nixpkgs-gtk2.legacyPackages.gtk-engine-murrine
          inputs'.nixpkgs-gtk2.legacyPackages.layan-gtk-theme
          (colloid-icon-theme.override {
            schemeVariants = [ "catppuccin" ];
            colorVariants = [ "purple" ];
          })
          capitaine-cursors
          capitaine-cursors-themed
        ];
      };
  };
}
