{ inputs, ... }: {
  flake-file.inputs = {
    nix-search-tv.url = "github:3timeslazy/nix-search-tv";
    nix-index-database = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-community/nix-index-database";
    };
  };

  den.default = {
    os = { pkgs, ... }: {
      environment.systemPackages = with pkgs; [
        cached-nix-shell
        comma
        lorri
        #nix-du
        nix-melt
        nix-output-monitor
        nix-search-cli
        nix-tree
        nvd
      ];
    };

    nixos = { inputs', ... }: {
      imports = [ inputs.nix-index-database.nixosModules.default ];
      environment.systemPackages = [ inputs'.nix-search-tv.packages.default ];
      programs = {
        nix-index-database.comma.enable = true;
        nix-index = {
          enable = true;
          enableZshIntegration = true;
        };
      };
    };
  };
}
