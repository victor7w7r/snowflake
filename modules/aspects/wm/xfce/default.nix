{
  den.aspects.xfce = {
    nixos = { lib, pkgs, ... }: {
      security.pam.services.gdm.enableGnomeKeyring = true;

      fonts.packages = with pkgs; [
        jetbrains-mono
        ubuntu-sans
      ];

      programs = {
        dconf.enable = true;
        thunar = {
          enable = true;
          plugins = with pkgs; [ thunar-archive-plugin ];
        };
      };

      services = {
        displayManager.defaultSession = "xfce";
        tumbler.enable = lib.mkForce false;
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
