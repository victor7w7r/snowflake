{
  den.aspects.handheld.default-packages = { user, ... }: {
    nixos = { lib, pkgs, ... }: {
      environment = {
        persistence."/nix/persist" = {
          directories = lib.mkAfter [
            "/etc/asusd"
            "/etc/hhd"
          ];
          users."${user.name}".directories = [ ".config/rog" ];
        };
        systemPackages = with pkgs; [
          amdgpu_top
          asusctl
          bolt
          brightnessctl
          kdePackages.plasma-thunderbolt
          qjoypad
          radeontop
          ryzenadj
          tbtools
          tbtools
          thunderbolt
        ];
      };

      programs.rog-control-center.enable = true;
      hardware = {
        firmware = with pkgs; lib.mkAfter [ xone-dongle-firmware ];
        xone.enable = true;
        amdgpu = {
          opencl.enable = true;
          initrd.enable = true;
        };
        cpu.amd.updateMicrocode = true;
      };
    };
  };
}
