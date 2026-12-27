{
  den.aspects.audio.default-config = {
    nixos = { pkgs, ... }: {

      environment.systemPackages = with pkgs; [
        alsa-plugins
        alsa-ucm-conf
        alsa-utils
        linuxwave
        musikcube
        spotdl
        sptlrx
        ytfzf
      ];

      services.pipewire = {
        enable = true;
        extraConfig.pipewire = {
          "10-clock-quantum"."context.properties"."default.clock.min-quantum" = 1024;
          "99-allowed-rates"."context.properties"."default.clock.allowed-rates" = [
            44100
            48000
            88200
            96000
            176400
            192000
          ];
        };
        alsa = {
          enable = true;
          support32Bit = true;
        };
        pulse.enable = true;
        socketActivation = true;
        wireplumber.enable = true;
      };

    };

    provides.to-users.homeManager = { pkgs, ... }: {
      home.packages = with pkgs; [
        lsp-plugins
        soundtouch
        zita-convolver
      ];

      programs = {
        cava.enable = true;
        ncspot.enable = true;
      };
    };
  };
}
