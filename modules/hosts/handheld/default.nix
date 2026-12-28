{
  den,
  inputs,
  zram,
  ...
}:
{
  perSystem.packages.handheld-toplevel = inputs.self.nixosConfigurations.handheld.config.system.build.toplevel;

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
        handheld._
        plasma._
        programs._
        virt._
        zen._

        hardware.android
        hardware.audio
        hardware.bluetooth

        dev
        disks
        efi
        emulation
        fonts
        games
        graphics
        hyprland
        kmscon
        persistence
        root
        security
        tailscale
        victor7w7r
      ];

      nixos.networking.hostName = "v7w7r-rc71l";

      provides.to-users.homeManager = { config, ... }: {
        programs.looking-glass-client.enable = true;
        home.file."games".source = config.lib.file.mkOutOfStoreSymlink "/run/media/games";
      };
    };
  };
}
