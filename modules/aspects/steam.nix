{
  flake-file.inputs.nix-gaming.url = "github:fufexan/nix-gaming";

  den.aspects.steam = {
    nixos = { pkgs, ... }: {
      environment.persistence."/nix/persist".directories = [ ".steam" ];

      hardware.steam-hardware.enable = true;
      programs = {
        gamemode.enable = true;
        steam = {
          enable = true;
          dedicatedServer.openFirewall = false;
          extraCompatPackages = [ pkgs.proton-ge-bin ];
          extraPackages = with pkgs; [
            mangohud
            gamescope
          ];
          localNetworkGameTransfers.openFirewall = true;
          gamescopeSession.enable = true;
          protontricks.enable = true;
          remotePlay.openFirewall = true;
        };
      };
    };

    provides.to-users.homeManager = { pkgs, self', ... }: {
      services.ludusavi.enable = true;
      programs.mangohud.enable = true;
      home.packages =
        with pkgs;
        with self'.packages;
        [
          #bottles
          umu-launcher
          goverlay
          inotify-info
          #nyrna
          #xorg-xwininfo
          plasma-gamemode
          prismlauncher
          protonup-qt
          vkd3d-proton
          vkbasalt
          winetricks
        ];
      /*
        wineWowPackages.staging
          wineWowPackages.waylandFull
          wineWowPackages.fonts
      */
    };
  };
}
