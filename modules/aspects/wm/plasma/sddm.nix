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
                  Locale = "es";
                  FontSize = "9";
                  FormPosition = "center";
                  VirtualKeyboardPosition = "center";
                  KeyboardSize = "0.4";

                  PartialBlur = "true";
                  FullBlur = "false";
                  HaveFormBackground = "false";

                  HeaderTextColor = "#ffffff";
                  DateTextColor = "#ffffff";
                  TimeTextColor = "#ffffff";

                  FormBackgroundColor = "#21222C";
                  BackgroundColor = "#21222C";
                  DimBackgroundColor = "#21222C";

                  LoginFieldBackgroundColor = "#222222";
                  PasswordFieldBackgroundColor = "#222222";
                  LoginFieldTextColor = "#ffffff";
                  PasswordFieldTextColor = "#ffffff";
                  UserIconColor = "#ffffff";
                  PasswordIconColor = "#ffffff";

                  PlaceholderTextColor = "#bbbbbb";
                  WarningColor = "#343746";

                  LoginButtonTextColor = "#ffffff";
                  LoginButtonBackgroundColor = "#343746";
                  SystemButtonsIconsColor = "#F8F8F2";
                  SessionButtonTextColor = "#F8F8F2";
                  VirtualKeyboardButtonTextColor = "#F8F8F2";

                  DropdownTextColor = "#ffffff";
                  DropdownSelectedBackgroundColor = "#343746";
                  DropdownBackgroundColor = "#21222C";

                  HighlightTextColor = "#bbbbbb";
                  HighlightBackgroundColor = "#343746";
                  HighlightBorderColor = "#343746";

                  HoverUserIconColor = "#b7cef1";
                  HoverPasswordIconColor = "#b7cef1";
                  HoverSystemButtonsIconsColor = "#b7cef1";
                  HoverSessionButtonTextColor = "#b7cef1";
                  HoverVirtualKeyboardButtonTextColor = "#b7cef1";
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
