{
  den.aspects.handheld.services = { user, ... }: {
    nixos = { lib, ... }: {
      services = {
        acpid.enable = true;
        asusd.enable = true;
        #auto-cpufreq.enable = true;
        lact.enable = true;
        scx-loader = {
          enable = true;
          default_sched = "scx_lavd";
          default_mode = "Auto";
        };
        tuned.enable = false;
        inputplumber.enable = lib.mkForce false;
        powerstation.enable = false;
        upower.enable = true;
        btrfs.autoScrub.fileSystems = [ "/run/media/games" ];
        fwupd.enable = true;
        displayManager.sddm.enable = true;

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
