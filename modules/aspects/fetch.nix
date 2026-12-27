{
  den.aspects.fetch = {
    os = { pkgs, self', ... }: {
      environment.systemPackages =
        with pkgs;
        with self'.packages;
        [
          countryfetch
          macchina
          onefetch
        ];
    };

    nixos = { pkgs, self', ... }: {
      environment.systemPackages =
        with pkgs;
        with self'.packages;
        [
          bestfetch
          cpufetch
          hwfetch
          ramfetch
          songfetch
          treefetch
        ];
    };

    provides.to-users.homeManager.programs.fastfetch = {
      enable = true;
    };
  };
}
