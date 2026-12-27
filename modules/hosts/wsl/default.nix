{ den, inputs, ... }: {
  flake-file.inputs.nixos-wsl = {
    url = "github:nix-community/nixos-wsl";
    inputs.nixpkgs.follows = "nixpkgs";
    inputs.flake-compat.follows = "";
  };

  perSystem.packages.wsl-toplevel = inputs.self.nixosConfigurations.wsl.config.system.build.toplevel;

  den = {
    hosts.x86_64-linux.win-subsystem = {
      wsl.enable = true;
      users.victor7w7r = { };
    };

    aspects.wsl = {
      includes = with den.aspects; [
        pentest._
        virt.pods

        dev
        disks
        emulation
        fonts
        games
        graphics
        nix-tools
        persistence
        root
        tailscale
        victor7w7r
      ];

      nixos = {
        wsl.wslConf.network.generateResolvConf = true;
        networking = {
          hostName = "v7w7r-wsl";
          resolvconf.enable = false;
        };
      };
    };
  };
}
