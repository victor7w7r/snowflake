{ kernel, self, ... }: {
  den.aspects.main.boot.nixos =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      boot = {
        kernelPackages = (kernel.hosts.main pkgs "main" "x86_64-linux" pkgs.stdenv.hostPlatform.system).main-kernelPackages;
        supportedFilesystems = lib.mkAfter [ "zfs" ];
        zfs = {
          package = pkgs.zfs_unstable;
          forceImportAll = false;
          forceImportRoot = true;
          requestEncryptionCredentials = false;
        };
        kernelParams = [
          "ahci.mobile_lpm_policy=2"
          "intel_iommu=on"
          "intel_pstate=passive"
          "iommu=pt"
          "i915.enable_gvt=1"
          "i915.enable_guc=0"
          "i915.enable_fbc=0"
          "kvmfr.static_size_mb=128"
          "coherent_pool=64M"
          "cma=256M"
          "swiotlb=64M"
          "libahci.ignore_sss=1"
          "pcie_ports=compat"
          "video=DP-3:1600x900@60e"
          "zfs.zfs_arc_max=${toString (12 * 1024 * 1024 * 1024)}"
          "zfs.zfs_arc_min=${toString (2 * 1024 * 1024 * 1024)}"
          #"resume=${config.boot.resumeDevice}"
        ];

        initrd = {
          kernelModules = [
            "aesni_intel"
            "ahci"
            "apfs"
            "apple-bce"
            "brcmfmac"
            "brcmfmac_wcc"
            "cryptd"
            "dm_crypt"
            "dm_mod"
            "dm_raid"
            "ehci-hcd"
            "encrypted_keys"
            "kvm_intel"
            "kvmfr"
            "uas"
            "uhci_hcd"
            "usb_storage"
            "usbhid"
            "xhci_hcd"
            "zfs"
          ];

          services.udev.packages = [ pkgs.libfido2 ];

          systemd = {
            contents = {
              "/etc/zfs-fido/assert_param_1".source = "${self}/assets/secrets/assert_param_1";
              "/etc/zfs-fido/assert_param_2".source = "${self}/assets/secrets/assert_param_2";
              "/etc/zfs-fido/blob_1".source = "${self}/assets/secrets/blob_1";
              "/etc/zfs-fido/blob_2".source = "${self}/assets/secrets/blob_2";
            };
            extraBin = {
              fido2-assert = "${pkgs.libfido2}/bin/fido2-assert";
              fido2-token = "${pkgs.libfido2}/bin/fido2-token";
              openssl = "${pkgs.openssl}/bin/openssl";
            };
            tpm2.enable = false;
            services = {
              zfs-import-zroot.enable = false;
              zfs-import-zmini.enable = false;
              zfs-import-zstorage.enable = false;
              zfs-setimport = {
                wantedBy = [ "initrd.target" ];
                before = [
                  #"rollback-zfs.service"
                  "initrd-fs.target"
                  "sysroot.mount"
                ];
                after = [
                  "systemd-modules-load.service"
                  "systemd-udev-settle.service"
                  "dev-disk-by-id.device"
                ];
                wants = [ "systemd-udev-settle.service" ];
                unitConfig.DefaultDependencies = false;
                path = with pkgs; [
                  config.boot.zfs.package
                  util-linux
                  systemd
                  gnugrep
                  openssl
                  libfido2
                  coreutils
                ];
                serviceConfig = {
                  Type = "oneshot";
                  RemainAfterExit = true;
                };
                script = ''
                  zfs_unlock() {
                    zpool import -f -N -a -d /dev/disk/by-id
                    zfs rollback -r zroot/local/root@empty

                    cat /tmp/secret.key | zfs load-key zmini/safe/persist
                    cat /tmp/secret.key | zfs load-key zmini/safe/swap

                    if zpool list zstorage >/dev/null 2>&1; then
                      zfs load-key zstorage/safe/storage < /tmp/secret.key || echo "zstorage is not available"
                    fi

                    rm -f /tmp/secret.key
                  }

                  if [ -s /tmp/secret.key ]; then
                    zfs_unlock && exit 0
                  fi

                  for i in $(seq 1 60); do
                    for dev in $(fido2-token -L 2>/dev/null | grep -o '^/dev/hidraw[0-9]*'); do
                      for n in 1 2; do
                        H=$(fido2-assert -G -h -i /etc/zfs-fido/assert_param_$n "$dev" 2>/dev/null | tail -n1)
                        [ -n "$H" ] || continue
                        export H
                        P=$(openssl enc -d -aes-256-cbc -pbkdf2 -base64 -A -pass env:H -in /etc/zfs-fido/blob_$n 2>/dev/null) || continue
                        [ -n "$P" ] || continue
                        printf '%s' "$P" > /tmp/secret.key
                        zfs_unlock
                        exit 0
                      done
                    done
                    sleep 1
                  done
                  exit 1
                '';
              };
            };
          };
        };
      };
    };
}
