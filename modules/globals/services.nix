{
  den.default.nixos =
    {
      hasVisualKeyboard,
      isWsl,
      isPersistent,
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
      users = lib.optionalAttrs isPersistent {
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

      environment = lib.optionalAttrs isPersistent {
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

      services = {
        chrony = {
          enable = true;
          initstepslew = {
            enabled = true;
            threshold = 1.0;
          };
          servers = [
            "1.1.1.1"
            "8.8.8.8"
            "time.cloudflare.com"
            "pool.ntp.org"
          ];
        };

        logrotate.enable = isPersistent;
        irqbalance.enable = false;
        orca.enable = lib.mkForce false;
        sysstat.enable = true;
        speechd.enable = false;
        nohang = lib.optionalAttrs (!hasVisualKeyboard) { enable = true; };
        ananicy = lib.optionalAttrs hasVisualKeyboard {
          enable = true;
          package = pkgs.ananicy-cpp;
          rulesProvider = pkgs.ananicy-rules-cachyos;
        };

        journald.settings.Journal = {
          Storage = "persistent";
          Compress = "yes";
          MaxLevelStore = "debug";
          SystemMaxUse = "500M";
          RuntimeMaxUse = "200M";
          ForwardToConsole = "no";
          MaxLevelConsole = "debug";
          TTYPath = "/dev/ttyS0";
        };
      };

      systemd = {
        enableEmergencyMode = !isWsl;
        network.wait-online.enable = false;
        settings.Manager = {
          DefaultTimeoutStartSec = "15s";
          DefaultTimeoutStopSec = "10s";
          DefaultTimeoutAbortSec = "5s";
          DefaultLimitNOFILE = "2048:2097152";
        };

        packages =
          with self'.packages;
          lib.optionals isPersistent [
            memavaild
            uresourced
          ];

        services = lib.optionalAttrs isPersistent {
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
    });
}
