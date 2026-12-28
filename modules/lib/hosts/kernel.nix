{ kernel, ... }: {
  _module.args.kernelFor = name: {
    nixos =
      { pkgs, ... }:
      let
        s = pkgs.stdenv.hostPlatform.system;
      in
      {
        boot.kernelPackages = (kernel.hosts.${name} pkgs name s s)."${name}-kernelPackages";
      };
  };
}
