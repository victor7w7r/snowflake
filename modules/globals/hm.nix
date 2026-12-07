{ stateVersion, lib, ... }:
{
  flake-file.inputs.home-manager = {
    url = "github:nix-community/home-manager";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  den = {
    schema.user.classes = lib.mkDefault [ "homeManager" ];

    default = {
      os.home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        backupFileExtension = "hm-backup";
        sharedModules = [
          (
            { ... }:
            {
              programs.home-manager.enable = true;
              home = {
                enableNixpkgsReleaseCheck = false;
                language.base = "es_ES.UTF-8";
              };
              manual = {
                html.enable = lib.mkDefault false;
                json.enable = lib.mkDefault false;
                manpages.enable = lib.mkDefault false;
              };
            }
          )
        ];
      };

      darwin.home-manager.sharedModules = [
        {
          home.stateVersion = "26.05";
          targets.darwin.copyApps.enable = true;
        }
      ];

      nixos = {
        home-manager = {
          #backupCommand = "${pkgs.trash-cli}/bin/trash";
          sharedModules = [
            (
              { ... }:
              {
                systemd.user.startServices = "sd-switch";
                home.stateVersion = stateVersion;
              }
            )
          ];
        };
      };

      provides.to-users.homeManager = { config, pkgs, ... }: {
        home = {
          packages = with pkgs; [ home-manager ];
        }
        // (
          if pkgs.stdenv.hostPlatform.isLinux then
            {
              file."repositories/snowflake".source = config.lib.file.mkOutOfStoreSymlink "/etc/nixos";
            }
          else
            { }
        );
      };
    };
  };
}
