{
  flake-file.inputs = {
    batfetch = {
      url = "github:ashish-kus/batfetch";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    swiftfetch = {
      url = "github:ly-sec/swiftfetch";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  den.aspects.misc.fetch = {
    os =
      { pkgs, self', ... }:
      {
        environment.systemPackages =
          with pkgs;
          with self'.packages;
          [
            countryfetch
            freshfetch
            macchina
            nerdfetch
            octofetch
            onefetch
            pfetch-rs
            uwufetch
          ];
      };

    nixos =
      {
        inputs',
        pkgs,
        self',
        ...
      }:
      {
        environment.systemPackages =
          with pkgs;
          with self'.packages;
          [
            cpufetch
            customfetch
            envfetch
            microfetch
            ramfetch
            bestfetch
            frenzch
            hexfetch
            hwfetch
            kat-oh
            mfetch
            songfetch
            treefetch
            zeitfetch
            inputs'.batfetch.packages.default
            #inputs'.swiftfetch.packages.swiftfetch
          ];
      };

    provides.to-users.homeManager.programs.fastfetch = {
      enable = true;
    };
  };
}
