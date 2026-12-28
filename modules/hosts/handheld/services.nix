{
  den.aspects.handheld.services = { user, ... }: {
    nixos = { lib, ... }: {
      services = {
        acpid.enable = true;
        asusd.enable = true;
        #auto-cpufreq.enable = true;
        scx-loader = {
          enable = true;
          default_sched = "scx_lavd";
          default_mode = "Auto";
        };
        btrfs.autoScrub.fileSystems = [ "/run/media/games" ];
        displayManager.sddm.enable = true;
        fwupd.enable = true;
        lact.enable = true;

        inputplumber.enable = lib.mkForce false;
        powerstation.enable = false;
        tuned.enable = false;
        upower.enable = true;
        xserver.videoDrivers = lib.mkDefault [ "modesetting" ];

        udev.extraRules = ''
          ACTION=="add", SUBSYSTEM=="pci", DRIVER=="amdgpu", ATTR{power_dpm_force_performance_level}="auto", MODE="0666"
          SUBSYSTEM=="usb", ATTR{idVendor}=="2808", ATTR{idProduct}=="a753", MODE="0660", GROUP="input"
        '';
        fprintd = {
          enable = true;
          /*
            package = pkgs.fprintd.override {
              libfprint = pkgs.callPackage ./custom/focaltech.nix { };
              };
          */
        };

        handheld-daemon = {
          enable = true;
          user = user.name;
          ui.enable = true;
          adjustor.enable = true;
          adjustor.loadAcpiCallModule = true;
        };
      };
    };
  };
}
