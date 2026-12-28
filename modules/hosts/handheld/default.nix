{
  den,
  kernelFor,
  zram,
  ...
}:
{
  den = {
    hosts.x86_64-linux.handheld.users = {
      #root = { };
      victor7w7r = { };
    };

    aspects.handheld = {
      includes = with den.aspects; [
        (zram {
          value = "8G";
          memoryPercent = 100;
        })
        (kernelFor "handheld")
        handheld._
        plasma._
        programs._
        virt._
        zen._

        hardware.android
        hardware.audio
        hardware.bluetooth

        role-base

        efi
        fonts
        graphics
        hyprland
        kmscon
        security
      ];

      nixos.networking.hostName = "v7w7r-rc71l";

      provides.to-users.homeManager = { config, ... }: {
        programs.looking-glass-client.enable = true;
        home.file."games".source = config.lib.file.mkOutOfStoreSymlink "/run/media/games";
      };
    };
  };
}
