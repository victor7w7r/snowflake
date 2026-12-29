{ den, ... }: {
  den = {
    default = {
      nixos = { pkgs, options, ... }: {
        environment = {
          enableAllTerminfo = false;
          pathsToLink = [ "/share/applications" ];
          sessionVariables.NIXOS_OZONE_WL = "1";
          variables = {
            LANG = "es_ES.UTF-8";
            LC_ALL = "es_ES.UTF-8";
          };
        };

        time = {
          hardwareClockInLocalTime = false;
          timeZone = "America/Guayaquil";
        };

        console = {
          packages = options.console.packages.default ++ [ pkgs.terminus_font ];
          keyMap = "us-acentos";
        };

        users.groups.i2c = { };

        i18n = {
          defaultLocale = "es_ES.UTF-8";
          extraLocales = [ "en_US.UTF-8/UTF-8" ];
          extraLocaleSettings = {
            LC_ADDRESS = "es_ES.UTF-8";
            LC_IDENTIFICATION = "es_ES.UTF-8";
            LC_MEASUREMENT = "es_ES.UTF-8";
            LC_MONETARY = "es_ES.UTF-8";
            LC_NAME = "es_ES.UTF-8";
            LC_NUMERIC = "es_ES.UTF-8";
            LC_PAPER = "es_ES.UTF-8";
            LC_TELEPHONE = "es_ES.UTF-8";
            LC_TIME = "es_ES.UTF-8";
          };
        };

        security = {
          polkit.enable = true;
          sudo-rs = {
            enable = true;
            execWheelOnly = true;
            wheelNeedsPassword = false;
          };
        };
      };

      user =
        { lib, pkgs, ... }:
        lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux {
          linger = true;
          extraGroups = [
            "dialout"
            "feedbackd"
            "gamemode"
            "i2c"
            "incus-admin"
            "input"
            "kvm"
            "libvirtd"
            "podman"
            "video"
          ];
        };
    };

    aspects = {
      snowflake = {
        includes = [ den.batteries.host-aspects ];
        user = {
          description = "snowflake";
          hashedPassword = "$y$j9T$ieUYJ2thSsvR1M37kWe651$yt0z7Ga3..johS8fyA1Y9GaoddW.jfE838xXiFhcus1";
        };
      };
      root.user.initialHashedPassword = "$y$j9T$ieUYJ2thSsvR1M37kWe651$yt0z7Ga3..johS8fyA1Y9GaoddW.jfE838xXiFhcus1";

      victor7w7r = {
        includes = [ den.batteries.host-aspects ];
        user =
          {
            isPhone,
            lib,
            pkgs,
            ...
          }:
          {
            description = "victor7w7r";
            openssh.authorizedKeys.keys = [ "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINGTZ3iQqtjrClKVnqQ0w9Yn2sUoE9lAAW8ZYhR45nV5 arkano036@gmail.com" ];
          }
          // (lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux {
            hashedPassword =
              if isPhone then
                "$y$j9T$we5ItV5unuB7IZ2TAHbF1/$dQE6b45eBAyJrzdE65l/nS.ynywSF5ZmaIfExnj4RF3"
              else
                "$y$j9T$ieUYJ2thSsvR1M37kWe651$yt0z7Ga3..johS8fyA1Y9GaoddW.jfE838xXiFhcus1";

          });
      };
    };
  };
}
