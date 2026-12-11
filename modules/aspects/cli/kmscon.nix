{
  den.aspects.cli.kmscon.nixos =
    {
      isHandheld,
      isMain,
      lib,
      ...
    }:
    {
      services.kmscon = {
        enable = isHandheld || isMain;
        config = {
          font-size = 14;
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

        "getty@tty2" = {
          overrideStrategy = "asDropin";
          wantedBy = [ "getty.target" ];
        };
        "autovt@tty2".enable = false;
        "kmsconvt@tty2".enable = false;
      };
    };
}
