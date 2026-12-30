{
  flake-file.inputs = {
    nix-gaming.url = "github:fufexan/nix-gaming";
    horizon = {
      url = "github:horizon-rust/horizon";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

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

    homeManager =
      {
        pkgs,
        self',
        inputs',
        ...
      }:
      {
        services.ludusavi.enable = true;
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
            inputs'.horizon.packages.horizon-launcher
          ];
        /*
          wineWowPackages.staging
            wineWowPackages.waylandFull
            wineWowPackages.fonts
        */
      };
  };
}
