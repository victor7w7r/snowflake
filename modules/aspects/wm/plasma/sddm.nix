{ self, ... }: {
  den.aspects.plasma.sddm = { user, ... }: {
    nixos =
      {
        isHandheld,
        isPhone,
        lib,
        pkgs,
        ...
      }:
      lib.mkMerge [
        {
          environment = {
            persistence."/nix/persist" = {
              directories = [ "/var/lib/sddm" ];
              users."${user.name}".directories = [ ".local/share/sddm" ];
            };
            etc."xdg/kwinrc".source = (pkgs.formats.ini { }).generate "kwinrc" {
              Wayland."InputMethod[$e]" = "${pkgs.maliit-keyboard}/share/applications/com.github.maliit.keyboard.desktop";
              Wayland.VirtualKeyboardEnabled = "true";
              "org.kde.kdecoration2".NoPlugin = "true";
            };

            systemPackages = with pkgs; [
              (sddm-astronaut.override {
                themeConfig = {
                  Background = "${self}/assets/images/wallpaper.jpg";
                  ScreenWidth = "";
                  ScreenHeight = "";

                  FontSize = "9";
                  FormPosition = "center";
                  VirtualKeyboardPosition = "center";
                  KeyboardSize = "0.4";

                  PartialBlur = "false";
                  FullBlur = "false";
                  HaveFormBackground = "false";
                };
              })
            ];
          };
        }
        (lib.mkIf isPhone {
          environment.etc."xdg/kdeglobals".source = (pkgs.formats.ini { }).generate "kdeglobals" { KDE.LookAndFeelPackage = "org.kde.plasma.phone"; };

          services.displayManager = {
            sddm.settings.General.DisplayServer = "wayland";
            sessionPackages = with pkgs.kdePackages; [ plasma-mobile ];
            defaultSession = "plasma-mobile";
          };
        })

        (lib.mkIf isHandheld {
          services.displayManager.sddm = {
            package = lib.mkForce pkgs.kdePackages.sddm;
            theme = "sddm-astronaut-theme";
            wayland.enable = true;
            enableHidpi = true;
            extraPackages = [ pkgs.maliit-keyboard ];
            settings = {
              General = {
                GreeterEnvironment = "QT_WAYLAND_SHELL_INTEGRATION=layer-shell";
                InputMethod = "qtvirtualkeyboard";
              };
              Theme = {
                theme = "sddm-astronaut-theme";
                ThemeDir = "/run/current-system/sw/share/sddm/themes";
                FacesDir = "/var/lib/AccountsService/icons";
                Font = "Ubuntu Nerd Font";
                EnableAvatars = true;
                DisableAvatarsThreshold = 7;
              };
              Wayland = {
                CompositorCommand = "${pkgs.kdePackages.kwin}/bin/kwin_wayland --no-lockscreen --inputmethod ${pkgs.maliit-keyboard}/bin/maliit-keyboard";
                Session = "plasma";
              };
              Users = {
                RememberLastSession = true;
                RememberLastUser = true;
                ReuseSession = false;
              };
            };
          };
        })
      ];
  };
}
