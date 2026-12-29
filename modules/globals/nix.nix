{
  flake-config,
  nix-config,
  stateVersion,
  inputs,
  ...
}:
{
  _module.args = {
    armPkgs = import inputs.nixpkgs {
      localSystem = "x86_64-linux";
      crossSystem = "aarch64-linux";
    };

    x86Pkgs = import inputs.nixpkgs {
      localSystem = "aarch64-linux";
      crossSystem = "x86_64-linux";
    };
  };

  flake-file.inputs = {
    nix-search-tv.url = "github:3timeslazy/nix-search-tv";
    nix-index-database = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-community/nix-index-database";
    };
  };

  den.default = {
    nixos =
      {
        isPiZero,
        isSuperlab,
        inputs',
        ...
      }:
      {
        system.stateVersion = stateVersion;
        documentation.enable = false;
        imports = [ inputs.nix-index-database.nixosModules.default ];
        environment.systemPackages = [ inputs'.nix-search-tv.packages.default ];

        nixpkgs = {
          config.allowUnfree = true;
          flake = {
            setNixPath = false;
            setFlakeRegistry = false;
          };
        };

        nix = {
          settings = flake-config // nix-config;
          daemonCPUSchedPolicy = "idle";
          gc.automatic = false;
          daemonIOSchedClass = "idle";
          optimise = {
            automatic = true;
            dates = [ "weekly" ];
          };
        };

        programs = {
          nix-ld.enable = true;
          nix-index-database.comma.enable = true;
          nix-index = {
            enable = true;
            enableZshIntegration = true;
          };
          nh = {
            enable = true;
            clean = {
              enable = !isPiZero && !isSuperlab;
              dates = "weekly";
              extraArgs = "--keep 10 --keep-since 5d";
            };
            flake = "/etc/nixos";
          };
        };

        system.autoUpgrade = {
          enable = true;
          flake = "github:victor7w7r/snowflake";
          allowReboot = true;
          dates = "04:00";
          randomizedDelaySec = "30min";
          fixedRandomDelay = true;
          rebootWindow = {
            lower = "03:00";
            upper = "05:00";
          };
        };
      };

    os = { pkgs, isPersistent, ... }: {
      environment.systemPackages =
        with pkgs;
        [
          #nix-du
          cached-nix-shell
          lorri
          nix-melt
          nix-output-monitor
          nix-search-cli
        ]
        ++ (lib.optionals isPersistent [
          comma
          nvd
          nix-tree
        ]);
    };
  };
}
