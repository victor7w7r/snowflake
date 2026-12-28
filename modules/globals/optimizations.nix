{
  den.default.nixos =
    {
      isIntel,
      isVisual,
      lib,
      pkgs,
      ...
    }:
    {
      boot.kernel.sysctl = {
        "fs.aio-max-nr" = 1048576;
        "fs.inotify.max_user_instances" = 1048576;
        "fs.inotify.max_user_watches" = 1048576;
        "fs.inotify.max_queued_events" = 1048576;
        "fs.protected_fifos" = 2;
        "fs.protected_hardlinks" = 1;
        "fs.protected_regular" = 2;
        "fs.protected_symlinks" = 1;

        "kernel.dmesg_restrict" = 1;
        "kernel.keys.maxkeys" = 2000;
        "kernel.keys.maxbytes" = 2000000;
        "kernel.kptr_restrict" = 2;
        "kernel.nmi_watchdog" = 0;
        "kernel.printk" = "3 3 3 3";
        "kernel.split_lock_mitigate" = 0;
        "kernel.sysrq" = 1;
        "kernel.sched_cfs_bandwidth_slice_us" = 3000;
        "kernel.unprivileged_userns_clone" = 1;

        "net.bridge.bridge-nf-call-iptables" = 1;
        "net.bridge.bridge-nf-call-ip6tables" = 1;
        "net.core.bpf_jit_limit" = 1000000000;
        "net.core.default_qdisc" = "cake";
        "net.core.netdev_max_backlog" = 4096;
        "net.core.optmem_max" = 65536;
        "net.core.somaxconn" = 8192;
        "net.core.rmem_default" = 26214400;
        "net.core.rmem_max" = 26214400;
        "net.core.wmem_default" = 26214400;
        "net.core.wmem_max" = 26214400;

        "net.ipv4.conf.all.accept_redirects" = 0;
        "net.ipv4.conf.all.forwarding" = 1;
        "net.ipv4.conf.all.secure_redirects" = 0;
        "net.ipv4.conf.all.send_redirects" = 0;
        "net.ipv4.conf.all.rp_filter" = 0;
        "net.ipv4.conf.brint.rp_filter" = 0;
        "net.ipv4.conf.default.accept_redirects" = 0;
        "net.ipv4.conf.default.secure_redirects" = 0;
        "net.ipv4.conf.default.rp_filter" = 0;
        "net.ipv4.conf.default.send_redirects" = 0;
        "net.ipv4.icmp_echo_ignore_all" = 0;
        "net.ipv4.icmp_echo_ignore_broadcasts" = 1;
        "net.ipv4.icmp_ignore_bogus_error_responses" = 1;
        "net.ipv4.ip_forward" = 1;
        "net.ipv4.neigh.default.gc_thresh3" = 8192;
        "net.ipv4.tcp_congestion_control" = "bbr";
        "net.ipv4.tcp_fastopen" = 3;
        "net.ipv4.tcp_fin_timeout" = 10;
        "net.ipv4.tcp_keepalive_intvl" = 10;
        "net.ipv4.tcp_keepalive_probes" = 6;
        "net.ipv4.tcp_keepalive_time" = 600;
        "net.ipv4.tcp_rfc1337" = 1;
        "net.ipv4.tcp_rmem" = "4096 131072 26214400";
        "net.ipv4.tcp_max_syn_backlog" = 8192;
        "net.ipv4.tcp_max_tw_buckets" = 2000000;
        "net.ipv4.tcp_mtu_probing" = 1;
        "net.ipv4.tcp_slow_start_after_idle" = 0;
        "net.ipv4.tcp_tw_reuse" = 1;
        "net.ipv4.tcp_wmem" = "4096 65536 16777216";
        "net.ipv4.udp_rmem_min" = 8192;
        "net.ipv4.udp_wmem_min" = 8192;
        "net.ipv6.conf.all.accept_redirects" = 0;
        "net.ipv6.conf.default.accept_redirects" = 0;
        "net.ipv6.conf.default.forwarding" = 1;
        "net.ipv6.icmp.echo_ignore_all" = 1;

        "vm.dirty_background_bytes" = 67108864;
        "vm.dirty_bytes" = 268435456;
        "vm.dirty_expire_centisecs" = 3000;
        "vm.dirty_writeback_centisecs" = 1500;
        "vm.hugetlb_shm_group" = 0;
        "vm.max_map_count" = 2147483642;
        "vm.overcommit_memory" = 1;
        "vm.page-cluster" = 0;
        "vm.page_lock_unfairness" = 1;
        "vm.vfs_cache_pressure" = 50;
        "vm.swappiness" = 120;
        "vm.watermark_boost_factor" = 0;
        "vm.watermark_scale_factor" = 125;
      };

      systemd.tmpfiles.rules = [
        "R /srv - - - - -"
        "d /mnt 0755 root root - -"
        "w /sys/kernel/debug/sched/migration_cost_ns - - - - 500000"
        "w /sys/kernel/debug/sched/nr_migrate - - - - 8"
        "w /sys/kernel/mm/lru_gen/enabled - - - - 7"
        "w /sys/kernel/mm/transparent_hugepage/enabled - - - - madvise"
        "w /sys/kernel/mm/transparent_hugepage/defrag - - - - defer+madvise"
        "w /sys/kernel/mm/transparent_hugepage/khugepaged/max_ptes_none - - - - 409"
        "w /sys/kernel/mm/transparent_hugepage/shmem_enabled - - - - always"
      ];

      services.udev.extraRules = ''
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
          ACTION=="add|change", KERNEL=="sd[a-z]*|mmcblk[0-9]*", ATTR{queue/rotational}=="0", ATTR{queue/scheduler}="mq-deadline"
          ACTION=="add|change", KERNEL=="sd[a-z]", ATTR{queue/rotational}=="1", ENV{ID_BUS}=="ata", RUN+="${pkgs.hdparm}/bin/hdparm -B 254 -S 0 /dev/%k"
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
}
