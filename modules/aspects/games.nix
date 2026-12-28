{ inputs, ... }: {
  flake-file.inputs.ponysay.url = "github:CrystalSplitter/ponysay-modern";

  den.aspects.games = {
    os =
      {
        isPersistent,
        lib,
        pkgs,
        self',
        ...
      }:
      {
        environment.systemPackages =
          with pkgs;
          with self'.packages;
          [
            asciiquarium-transparent
            cmatrix
            genact
            lavat
            neo-cowsay
            pipes-rs
            sl
            ternimal
          ]
          ++ lib.optionals isPersistent [
            astroterm
            chess-tui
            figlet
            #clidle
            #cfonts
            #nbsdgames
            kyun
            neo
            #sxtetris
            terminaltexteffects
            #tmatrix
            toilet
            sha256-animation
            countryfetch
            macchina
            onefetch
            #tty-solitaire
          ];
      };

    nixos =
      {
        isPersistent,
        lib,
        isX86,
        pkgs,
        self',
        ...
      }:
      {
        environment.systemPackages =
          with pkgs;
          with self'.packages;
          lib.optionals isPersistent [
            bestfetch
            bollywood
            cemetery-escape
            chalk-animation
            cli-of-life
            clock-rs
            conway-screensaver
            cpufetch
            dvdbounce
            dvdts
            go-life
            gof-rs
            hwfetch
            ncmatrix
            no-more-secrets
            ramfetch
            rbonsai
            sandscreen
            scope-tui
            songfetch
            termsaver
            ticker
            treefetch
          ]
          ++ (lib.optionals isX86 [ inputs.ponysay.packages.x86_64-linux.default ]);
      };

    provides.to-users.homeManager.programs.fastfetch = {
      enable = true;
    };
  };
}
