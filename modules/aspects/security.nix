{
  den.aspects.security.nixos = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      age
      pam_u2f
      veracrypt
    ];

    programs = {
      yubikey-manager.enable = true;
      firejail.enable = true;
    };

    services = {
      fail2ban.enable = true;
      pcscd.enable = true;
      udev.packages = [ pkgs.yubikey-personalization ];
      clamav = {
        daemon.enable = true;
        updater.enable = true;
        scanner.enable = true;
      };
    };

    security = {
      apparmor = {
        enable = true;
        enableCache = true;
      };
      pam.u2f = {
        enable = true;
        control = "sufficient";
        settings = {
          cue = true;
          authFile = "/etc/u2f_keys";
        };
      };
    };
  };
}
