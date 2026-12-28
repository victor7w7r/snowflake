{
  den.default.nixos = { isWsl, pkgs, ... }: {
    boot = {
      supportedFilesystems = [
        "btrfs"
        "ext4"
        "exfat"
        "f2fs"
        "ntfs"
        "vfat"
      ];
      modprobeConfig.enable = !isWsl;
      kernelParams = [
        "vt.default_red=30,243,166,249,137,245,148,186,88,243,166,249,137,245,148,166"
        "vt.default_grn=30,139,227,226,180,194,226,194,91,139,227,226,180,194,226,173"
        "vt.default_blu=46,168,161,175,250,231,213,222,112,168,161,175,250,231,213,200"
        "split_lock_detect=off"
        "nowatchdog"
        "zram.num_devices=2"
        "kvm.ignore_msrs=1"
        "kvm.report_ignored_msrs=0"
      ];
      blacklistedKernelModules = [
        "iTCO_wdt"
        "joydev"
        "mousedev"
        "mac_hid"
        "intel_hid"
      ];
      initrd = {
        services.lvm.enable = true;
        compressorArgs = [
          "-19"
          "-T0"
          "--check"
        ];
        supportedFilesystems = [
          "vfat"
          "exfat"
        ];
        availableKernelModules = [
          "exfat"
          "vfat"
          "nls_cp437"
          "nls_iso8859_1"
        ];
        kernelModules = [
          "loop"
          "erofs"
          "overlay"
          "ext4"
          "zram"
        ];
        network.enable = true;
        systemd = {
          emergencyAccess = true;
          users.root.shell = "${pkgs.bashInteractive}/bin/bash";
          contents."/etc/ssl/certs/ca-certificates.crt".source = "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt";
          settings.Manager = {
            DefaultTimeoutStartSec = "15s";
            DefaultTimeoutStopSec = "10s";
            DefaultTimeoutAbortSec = "5s";
            DefaultLimitNOFILE = "2048:2097152";
          };
          initrdBin = [ pkgs.coreutils ];
          storePaths = [ "${pkgs.bashInteractive}/bin/bash" ];
          extraBin = with pkgs; {
            blkid = "${util-linux}/bin/blkid";
            busybox = "${busybox-sandbox-shell}/bin/busybox";
            clear = "${ncurses}/bin/clear";
            cryptsetup = "${cryptsetup}/bin/cryptsetup";
            curl = "${curl}/bin/curl";
            dmesg = "${util-linux}/bin/dmesg";
            efibootmgr = "${efibootmgr}/bin/efibootmgr";
            fdisk = "${util-linux}/bin/fdisk";
            file = "${file}/bin/file";
            find = "${findutils}/bin/find";
            findmnt = "${util-linux}/bin/findmnt";
            losetup = "${util-linux}/bin/losetup";
            grep = "${gnugrep}/bin/grep";
            htop = "${htop}/bin/htop";
            ip = "${iproute2}/bin/ip";
            lsblk = "${util-linux}/bin/lsblk";
            lshw = "${lshw}/bin/lshw";
            lspci = "${pciutils}/bin/lspci";
            lsusb = "${usbutils}/bin/lsusb";
            nix = "${nix}/bin/nix";
            ping = "${iputils}/bin/ping";
            yazi = "${yazi-unwrapped}/bin/yazi";
          };

          services.emergency-overlay = {
            wantedBy = [ "initrd.target" ];
            before = [ "initrd-root-fs.target" ];
            after = [ "dev-zram1.device" ];
            unitConfig.DefaultDependencies = false;

            script = ''
              if grep -q "emergency-mode-on" /proc/cmdline; then
                mkdir -p /mnt/erofs-raw /mnt/overlay-rw /sysroot

                mount -o loop /emergency.erofs /mnt/erofs-raw

                TOTAL_MEM=$(grep MemTotal /proc/meminfo | ${pkgs.gawk}/bin/awk '{print $2 * 1024}')
                SIZE=$((TOTAL_MEM * 50 / 100))
                echo "$SIZE" > /sys/block/zram1/disksize
                ${pkgs.e2fsprogs}/bin/mkfs.ext4 -m 0 -O "^has_journal,^huge_file,^flex_bg" /dev/zram1

                mount -t ext4 -o discard,noatime /dev/zram1 /mnt/overlay-rw
                mkdir -p /mnt/overlay-rw/upper /mnt/overlay-rw/work

                mount -t overlay overlay \
                  -o lowerdir=/mnt/erofs-raw,upperdir=/mnt/overlay-rw/upper,workdir=/mnt/overlay-rw/work \
                  /sysroot
              fi
            '';
          };
        };
      };
    };
  };
}
