{
  den.default.nixos =
    {
      isIntel,
      isVisual,
      lib,
      pkgs,
      self',
      ...
    }:
    ''
      $MIN_MEM_AVAILABLE=2.5%

      $TARGET_MEM_AVAILABLE=3%
      $MAX_CORRECTION_STEP_MIB=50

      $CANCEL_LIMITS_ABOVE_MEM_AVAILABLE=4%
      $CANCEL_LIMITS_IN_TIME=20

      $CANCEL_LIMITS_BELOW_SWAP_FREE_MIB=100

      $MEM_FILL_RATE=4000
      $MAX_INTERVAL=3
      $MIN_INTERVAL=0.2
      $CORRECTION_INTERVAL=0.1

      $VERBOSITY=1

      $MIN_UID=1000
      @LIMIT  CGROUP=system.slice  MIN_MEM_HIGH_PERCENT=10  RELATIVE_SHARE=1
      @LIMIT  CGROUP=user.slice    MIN_MEM_HIGH_PERCENT=10  RELATIVE_SHARE=1
    ''
    |> (conf: {
      users = {
        groups = {
          uresourced = { };
          memavaild = { };
        };
        users = {
          memavaild = {
            description = "memavaild service user";
            isSystemUser = true;
            group = "memavaild";
          };

          uresourced = {
            description = "uresourced service user";
            isSystemUser = true;
            group = "uresourced";
          };
        };
      };

      environment = {
        systemPackages = with self'.packages; [
          memavaild
          uresourced
        ];
        etc = {
          "memavaild.conf".text = conf;
          "uresourced.conf".text = ''
            [Global]
            MaxMemoryMin=10%
            #MaxMemoryLow=0

            [ActiveUser]
            MemoryMin=250M
            #MemoryLow=0M
            IOWeight=500
            CPUWeight=500

            [SessionSlice]
            #MemoryMin=250M
            #MemoryLow=0M
            #IOWeight=500
            #CPUWeight=500

            [AppBoost]
            #DefaultCPUWeight=100
            #DefaultIOWeight=100
            ActiveCPUWeight=300
            ActiveIOWeight=300
            BoostCPUWeightInc=200
            BoostIOWeightInc=200
          '';
        };
      };

      systemd = {
        packages = with self'.packages; [
          memavaild
          uresourced
        ];
        services = {
          uresourced = {
            enable = true;
            wantedBy = [ "multi-user.target" ];
          };
          memavaild = {
            enable = true;
            wantedBy = [ "multi-user.target" ];
            restartTriggers = [ conf ];
            serviceConfig.User = "memavaild";
          };
        };
      };

      services = {
        udev.extraRules = ''
          ACTION=="add|change", KERNEL=="nvme[0-9]*", ATTR{queue/rotational}=="0", \
            ATTR{queue/scheduler}="none"
          KERNEL=="i2c-[0-9]*", GROUP="i2c", MODE="0660"

          ${lib.optionalString isVisual ''
            KERNEL=="rtc0", GROUP="audio"
            KERNEL=="hpet", GROUP="audio"
            DEVPATH=="/devices/virtual/misc/cpu_dma_latency", OWNER="root", GROUP="audio", MODE="0660"
          ''}

          ${lib.optionalString isIntel ''
            ACTION=="add|change", KERNEL=="sd[a-z]*", ATTR{queue/rotational}=="1", ATTR{queue/scheduler}="bfq"
            ACTION=="add|change", KERNEL=="sd[a-z]*|mmcblk[0-9]*", ATTR{queue/rotational}=="0", \
              ATTR{queue/scheduler}="mq-deadline"
            ACTION=="add|change", KERNEL=="sd[a-z]", ATTR{queue/rotational}=="1", \
              ATTRS{id/bus}=="ata", RUN+="${pkgs.hdparm}/bin/hdparm -B 254 -S 0 /dev/%k"
            ACTION=="add", SUBSYSTEM=="sound", KERNEL=="card*", DRIVERS=="snd_hda_intel", TEST!="/run/udev/snd-hda-intel-powersave", \
              RUN+="${pkgs.bash}/bin/bash -c 'touch /run/udev/snd-hda-intel-powersave; \
              [[ $$(cat /sys/class/power_supply/BAT0/status 2>/dev/null) != \"Discharging\" ]] && \
              echo $$(cat /sys/module/snd_hda_intel/parameters/power_save) > /run/udev/snd-hda-intel-powersave && \
              echo 0 > /sys/module/snd_hda_intel/parameters/power_save'"
            SUBSYSTEM=="power_supply", ENV{POWER_SUPPLY_ONLINE}=="0", TEST=="/sys/module/snd_hda_intel", \
              RUN+="${pkgs.bash}/bin/bash -c 'echo $$(cat /run/udev/snd-hda-intel-powersave 2>/dev/null || \
              echo 10) > /sys/module/snd_hda_intel/parameters/power_save'"
            SUBSYSTEM=="power_supply", ENV{POWER_SUPPLY_ONLINE}=="1", TEST=="/sys/module/snd_hda_intel", \
              RUN+="${pkgs.bash}/bin/bash -c '[[ $$(cat /sys/module/snd_hda_intel/parameters/power_save) != 0 ]] && \
              echo $$(cat /sys/module/snd_hda_intel/parameters/power_save) > /run/udev/snd-hda-intel-powersave; \
              echo 0 > /sys/module/snd_hda_intel/parameters/power_save'"
          ''}
        '';
      };
    });
}
