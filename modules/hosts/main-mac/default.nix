{
  den,
  flake-config,
  nix-config,
  inputs,
  ...
}:
{
  flake-file.inputs = {
    nixpkgs-darwin.url = "github:NixOS/nixpkgs/nixpkgs-26.05-darwin";

    darwin = {
      url = "github:nix-darwin/nix-darwin/nix-darwin-26.05";
      inputs.nixpkgs.follows = "nixpkgs-darwin";
    };
  };

  # sudo -H nix --extra-experimental-features "nix-command flakes" run nix-darwin/master#darwin-rebuild -- switch --flake .#macmini

  den = {
    hosts.main-mac = {
      system = "x86_64-darwin";
      users.victor7w7r = { };
    };
    aspects.main-mac = {
      includes = with den.aspects; [
        android
        main-mac._
        cli._
        containers
        dev
        disks
        games
        misc.fetch
        kitty
        tools
      ];
    };

    default.darwin =
      { lib, pkgs, ... }:
      {
        #determinateNix = determinate.inputs.nix.packages."x87_64-darwin".default;
        imports = [ inputs.determinate.darwinModules.default ];
        system = {
          checks.verifyBuildUsers = false;
          stateVersion = 6;
        };

        users.users.victor7w7r.shell = pkgs.zsh;

        nix = {
          enable = lib.mkForce false;
          nixPath = lib.mkDefault [ ];
          optimise.automatic = lib.mkDefault false;
        };

        determinateNix.customSettings = {
          flake-registry = "/etc/nix/flake-registry.json";
          sandbox = "relaxed";
        }
        // flake-config
        // nix-config;

        documentation = {
          enable = false;
          doc.enable = false;
          info.enable = false;
          man.enable = false;
        };
      };
  };
}
