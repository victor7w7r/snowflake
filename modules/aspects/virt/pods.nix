{
  den.aspects.virt.pods = { user, ... }: {
    os = { pkgs, ... }: {
      environment.systemPackages = with pkgs; [
        container2wasm
        ctop
        devbox
        dockmate
        podman-tui
        skopeo
        #self'.packages.dockerfilegraph
        #self'.packages.dprs
        #self'.packages.supdock
        #self'.packages.runlike
      ];
    };

    nixos = { pkgs, ... }: {
      environment.persistence."/nix/persist".users."${user.name}".directories = [ ".local/share/containers" ];

      environment.systemPackages = with pkgs; [
        distrobox-tui
        fuse-overlayfs
      ];

      virtualisation.podman = {
        enable = true;
        autoPrune.enable = true;
        dockerCompat = true;
        dockerSocket.enable = true;
        defaultNetwork.settings.dns_enabled = true;
        extraPackages = with pkgs; [
          podman-compose
          youki
        ];
      };
    };

    provides.to-users.homeManager = { pkgs, ... }: {
      programs.distrobox.enable = true;
      home.packages = [ pkgs.distroshelf ];
    };
  };
}
