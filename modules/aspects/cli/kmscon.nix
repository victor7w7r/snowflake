{
  den.aspects.cli.kmscon.nixos =
    {
      isHandheld,
      isMain,
      lib,
      pkgs,
      ...
    }:
    {
      services.kmscon = {
        enable = isHandheld || isMain;
        config = {
          font-size = if isHandheld then 14 else 11;
          font-name = "JetBrainsMono Nerd Font Mono";
          sb-size = 10000;
          hwaccel = false;
          palette = "custom";
          palette-background = "30, 30, 46";
        };
      };

      systemd.services = lib.optionalAttrs (isHandheld || isMain) {
        "getty@tty7".enable = false;
        "autovt@tty7".enable = false;
        "kmsconvt@tty1".enable = false;
        "kmsconvt@tty7".enable = false;
        "getty@tty1".enable = false;
        "autovt@tty1".enable = false;
        "autovt@tty2".enable = false;
        "kmsconvt@tty2".enable = false;
        "getty@tty2" = {
          description = "Getty en tty2";
          wantedBy = [ "getty.target" ];
          after = [ "systemd-user-sessions.service" ];
          serviceConfig = {
            ExecStart = "${pkgs.util-linux}/bin/agetty --login-program ${pkgs.shadow}/bin/login --noclear tty2 linux";
            Type = "idle";
            Restart = "always";
            RestartSec = 0;
            StandardInput = "tty";
            StandardOutput = "tty";
            TTYPath = "/dev/tty2";
            TTYReset = true;
            TTYVHangup = true;
            TTYVTDisallocate = true;
            UtmpIdentifier = "tty2";
          };
        };
      };
    };
}
