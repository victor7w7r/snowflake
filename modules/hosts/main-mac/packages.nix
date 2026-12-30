{
  den.aspects.main-mac.default-packages.darwin = { pkgs, ... }: {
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

    environment.defaultPackages = with pkgs; [
      apparency
      chafa
      cocoapods
      colima
      coreutils-full
      dua
      fd
      findutils
      fpp
      fsql
      gnugrep
      gnused
      gotty
      has
      hyperfine
      lima
      m-cli
      mc
      moreutils
      mprocs
      ntfs3g
      osx-cpu-temp
      pbgopy
      podman
      podman-compose
      process-compose
      readline
      rm-improved
      suspicious-package
      tailscale
      watch
      wimlib
      x-cmd
      xxh
    ];
  };
}
