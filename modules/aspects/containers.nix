{
  den.aspects.containers = {

    nixos =
      { pkgs, ... }:
      {
        environment.systemPackages = with pkgs; [
          distrobox
          distrobox-tui
          fuse-overlayfs
          gomanagedocker
          oxker
          pods
        ];
      };

    os =
      { pkgs, ... }:
      {
        environment.systemPackages = with pkgs; [
          arion
          ctop
          container2wasm
          devbox
          dockmate
          dive
          kompose
          podman-tui
          #self'.packages.dockerfilegraph
          #self'.packages.dprs
          #self'.packages.supdock
          #self'.packages.runlike
        ];
      };
    provides.to-users.homeManager.programs.lazydocker.enable = true;
  };
}
