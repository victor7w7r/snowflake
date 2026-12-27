{ inputs, ... }: {
  flake-file.inputs.ponysay.url = "github:CrystalSplitter/ponysay-modern";

  den.aspects.cli-games = {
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
            aalib
            astroterm
            chess-tui
            figlet
            #clidle
            # cfonts
            # nbsdgames
            neo
            # paclear
            # sxtetris
            terminaltexteffects
            # tmatrix
            toilet
            # tty-solitaire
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
            bollywood
            chalk-animation
            cemetery-escape
            cli-of-life
            conway-screensaver
            dvdbounce
            dvdts
            gof-rs
            go-life
            ncmatrix
            no-more-secrets
            rbonsai
            termsaver
            tuime
            sandscreen
            scope-tui
            cointop
            clock-rs
            ticker
          ]
          ++ (lib.optionals isX86 [ inputs.ponysay.packages.x86_64-linux.default ]);
      };
  };
}
