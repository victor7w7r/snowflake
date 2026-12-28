{
  den.aspects.handheld.default-packages = { user, ... }: {
    nixos = { pkgs, ... }: {
      environment = {
        persistence."/nix/persist" = {
          directories = [ ];
          users."${user.name}".directories = [
            "/etc/hhd"
            ".config/hhd"
          ];
        };
        systemPackages = with pkgs; [
          amdgpu_top
          radeontop
          ryzenadj
        ];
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
