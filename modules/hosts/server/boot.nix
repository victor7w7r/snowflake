{ kernel, ... }: {
  den.aspects.server.boot.nixos =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      boot = {
        kernelParams = [
          "pcie_aspm=off"
          "kvmfr.static_size_mb=128"
          "iommu=pt"
          "i915.enable_guc=2"
          "kvm_intel.nested=1"
          "intel_pstate=passive"
          "intel_iommu=on"
          "pcie_ports=compat"
          "libahci.ignore_sss=1"
          "ahci.mobile_lpm_policy=2"
          "page_poison=1"
          "oops=panic"
          "randomize_kstack_offset=on"
          "resume=${config.boot.resumeDevice}"
        ];
        extraModprobeConfig = ''
          options kvm-intel nested=1
          options kvm_intel emulate_invalid_guest_state=0
        '';
        kernelPackages = (kernel.hosts.server pkgs "server" "x86_64-linux" pkgs.stdenv.hostPlatform.system).server-kernelPackages;
        swraid = {
          enable = true;
          mdadmConf = ''
            MAILADDR root
            ARRAY /dev/md/raid0 metadata=1.2 spares=1 UUID=00a19bfc:a0b32154:4ed293e4:28565a8f
          '';
        };
        initrd = {
          supportedFilesystems = lib.mkAfter [ "xfs" ];
          kernelModules = [
            "aesni_intel"
            "ahci"
            "cryptd"
            "dm_crypt"
            "dm_mod"
            "dm_raid"
            "ehci_hcd"
            "encrypted_keys"
            "iptable_nat"
            "overlay"
            "uas"
            "uhci_hcd"
            "usb_storage"
            "usbcore"
            "usbhid"
            "xhci_hcd"
            "xhci_pci"
          ];

          services.lvm.enable = true;

          luks.devices =
            let
              partlabel = "/dev/disk/by-partlabel";
            in
            {
              bcache = {
                device = "/dev/bcache0";
                crypttabExtraOpts = [ "fido2-device=auto" ];
              };

              swapcrypt = {
                device = "${partlabel}/disk-nvme-swapcrypt";
                crypttabExtraOpts = [ "fido2-device=auto" ];
                allowDiscards = true;
              };

              cloudlogcrypt = {
                device = "${partlabel}/disk-nvme-cloudlogcrypt";
                crypttabExtraOpts = [ "fido2-device=auto" ];
              };

              cloudcachecrypt = {
                device = "${partlabel}/disk-nvme-cloudcachecrypt";
                crypttabExtraOpts = [ "fido2-device=auto" ];
                allowDiscards = true;
              };

              persist = {
                device = "${partlabel}/disk-nvme-persist";
                crypttabExtraOpts = [ "fido2-device=auto" ];
                allowDiscards = true;
              };
            };
        };
      };
    };
}
