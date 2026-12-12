{
  den.aspects.xfce = {
    nixos = { pkgs, ... }: {
      security.pam.services.gdm.enableGnomeKeyring = true;

      fonts.packages = with pkgs; [
        jetbrains-mono
        ubuntu-sans
      ];

      programs = {
        dconf.enable = true;
        thunar = {
          enable = true;
          plugins = with pkgs; [
            thunar-archive-plugin
            thunar-volman
          ];
        };
      };

      services = {
        displayManager.defaultSession = "xfce";
        xserver = {
          excludePackages = with pkgs; [ xterm ];
          displayManager.lightdm.enable = true;
          desktopManager = {
            xterm.enable = false;
            xfce = {
              enable = true;
              enableScreensaver = false;
            };
          };
          xkb = {
            layout = "us";
            variant = "intl-unicode";
          };
        };
      };
    };
  };
}
