{
  den.aspects.cli.img-process = {
    os =
      { pkgs, ... }:
      {
        environment.systemPackages = with pkgs; [
          asciinema-agg
          catimg
          dipc
          feh
          imgcat
          lsix
          mediainfo
          slides
          timg
          ttygif
          #vhs #DEPENDS CHROMIUM
        ];
      };
    nixos =
      { pkgs, ... }:
      {
        environment.systemPackages = with pkgs; [
          jfbview
          jp2a
          tuicam
        ];
      };
  };
}
