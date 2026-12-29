{ inputs, ... }: {
  imports = [ (inputs.den.namespace "zellij" false) ];

  den.default.homeManager = { pkgs, ... }: {
    programs.zellij = {
      enable = true;
      enableZshIntegration = true;
      enableBashIntegration = true;
    };
  };
}
