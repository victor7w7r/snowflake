{ den, ... }: {
  flake-file.inputs.nixos-wsl = {
    url = "github:nix-community/nixos-wsl";
    inputs.nixpkgs.follows = "nixpkgs";
    inputs.flake-compat.follows = "";
  };

  den = {
    hosts.x86_64-linux.win-subsystem = {
      wsl.enable = true;
      users.victor7w7r = { };
    };

    aspects.wsl = {
      includes = with den.aspects; [
        pentest._

        role-base

        virt.pods
        fonts
        graphics
        mime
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
