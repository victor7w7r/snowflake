{
  den.aspects.handheld.services.nixos = { pkgs, lib, ... }: {
    systemd.services.inputplumber.path = [ pkgs.acl ];
    services = {
      asusd.enable = true;
      btrfs.autoScrub = {
        enable = lib.mkForce true;
        fileSystems = [ "/run/media/games" ];
      };
      displayManager.sddm.enable = true;
      inputplumber.enable = true;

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
}
