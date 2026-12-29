{
  den.aspects.handheld.services = { user, ... }: {
    nixos = { lib, pkgs, ... }: {
      services = {
        handheld-daemon = {
          enable = true;
          user = user.name;
          package = pkgs.handheld-daemon.overrideAttrs (_: {
            dontCheckPythonMetadata = true;
          });
          ui.enable = true;
          adjustor.enable = true;
        };

        asusd.enable = false;
        btrfs.autoScrub.fileSystems = [ "/run/media/games" ];
        displayManager.sddm.enable = true;
        inputplumber.enable = lib.mkForce false;

        scx-loader = {
          enable = true;
          config = {
            default_sched = "scx_lavd";
            default_mode = "Auto";
          };
        };

        tuned.enable = false;
        upower.enable = true;

        udev.extraRules = ''
          SUBSYSTEM=="usb", ATTR{idVendor}=="2808", ATTR{idProduct}=="a753", MODE="0660", GROUP="input"
          ACTION=="add", SUBSYSTEM=="pci", DRIVER=="amdgpu", ATTR{power_dpm_force_performance_level}="auto", MODE="0666"
        '';

        /*
          fprintd = {
            enable = true;
            package = pkgs.fprintd.override {
            libfprint = pkgs.callPackage ./custom/focaltech.nix { };
            };
          };
        */
      };
    };
  };
}
