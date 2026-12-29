{
  den.aspects.handheld.default-packages = { user, ... }: {
    nixos = { pkgs, ... }: {
      environment = {
        persistence."/nix/persist" = {
          directories = [
            "/etc/asusd"
            "/var/lib/upower"
            "/var/lib/power-profiles-daemon"
          ];
          users."${user.name}".directories = [
            ".config/rog"
            ".config/MangoHud"
          ];
        };
        systemPackages = with pkgs; [
          amdgpu_top
          ryzenadj
        ];
      };

      programs = {
        rog-control-center.enable = true;
        mangohud.enable = true;
      };

      hardware = {
        cpu.amd.updateMicrocode = true;
        amdgpu = {
          opencl.enable = true;
          initrd.enable = true;
        };
      };
    };
  };
}
