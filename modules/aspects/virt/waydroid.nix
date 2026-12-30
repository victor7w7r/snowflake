{
  den.aspects.virt.waydroid = { user, ... }: {
    nixos = { pkgs, ... }: {
      virtualisation.waydroid.enable = true;
      environment = {
        persistence."/nix/persist" = {
          directories = [ "/var/lib/waydroid" ];
          users."${user.name}".directories = [ ".local/share/waydroid" ];
        };
        systemPackages = [ pkgs.waydroid-helper ];
      };
      systemd = {
        packages = [ pkgs.waydroid-helper ];
        services.waydroid-mount.wantedBy = [ "multi-user.target" ];
      };
    };
  };
}
