{
  den.default.provides.to-users.homeManager = { pkgs, self', ... }: {
    home.packages =
      with pkgs;
      pkgs.symlinkJoin {
        name = "fortune-cookies";
        paths =
          with self'.packages;
          [
            fortune-anti-jokes
            fortune-mod-anarchism
            fortune-mod-archlinux
            fortune-mod-billwurtz
            fortune-mod-bofh-excuses
            fortune-mod-calvin
            fortune-mod-canada-nctr
            fortune-mod-confucius
            fortune-mod-darkknight
            fortune-mod-dhammapada
            fortune-mod-doctorwho-classic-series
            fortune-mod-doctorwho-new-series
            fortune-mod-es
            fortune-mod-futurama
            fortune-mod-g
            fortune-mod-helluva
            fortune-mod-husse
            fortune-mod-issa-haiku
            fortune-mod-leftism
            fortune-mod-limetricks
            fortune-mod-matrix
            fortune-mod-portal-game
            fortune-mod-protolol
            fortune-mod-starwars
            fortune-mod-vimtips
          ]
          ++ (if pkgs.stdenv.hostPlatform.isLinux then [ pkgs.fortune ] else [ pkgs.fortune-mod ]);
      }
      |> (cookies: [
        (pkgs.writeShellScriptBin "fortune" ''
          exec ${
            (if pkgs.stdenv.hostPlatform.isLinux then pkgs.fortune else pkgs.fortune-mod).override {
              withOffensive = true;
            }
          }/bin/fortune -s "${cookies}/share/games/fortunes" "$@"
        '')
      ]);
  };
}
