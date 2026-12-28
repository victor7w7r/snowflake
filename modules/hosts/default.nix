{
  den,
  inputs,
  lib,
  ...
}:
{
  perSystem = { system, ... }: {
    packages = lib.mapAttrs' (n: _: lib.nameValuePair "${n}-toplevel" inputs.self.nixosConfigurations.${n}.config.system.build.toplevel) (
      lib.filterAttrs (_: h: h.class == "nixos") (den.hosts.${system} or { })
    );
  };

  den.aspects.role-base.includes = with den.aspects; [
    dev
    disks
    emulation
    games
    persistence
    root
    tailscale
    victor7w7r
  ];
}
