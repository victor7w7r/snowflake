{ den, ... }: {
  den.aspects.main-mac.default-packages.darwin = { pkgs, ... }: {

    /*
      programs.mas = {
        enable = true;
        cleanup = true;
        packages = {
          "Amphetamine" = 937984704;
          "Apple Configurator" = 1037126344;
          "CCMenu" = 603117688;
          "DrCleaner" = 921458519;
          "Xcode" = 497799835;
          "Unzip One" = 1127253508;
        };
      };
    */

    environment.defaultPackages = with pkgs; [
      chafa
      coreutils-full
      findutils
      gnugrep
      gnused
      has
      lima
      m-cli
      moreutils
      ntfs3g
      osx-cpu-temp
      pbgopy
      podman
      podman-compose
      readline
      rm-improved
      tailscale
    ];
  };
}
