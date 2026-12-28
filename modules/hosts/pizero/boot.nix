{ kernel, ... }: {
  den.aspects.pizero.boot.nixos = { pkgs, ... }: {
    boot = {
      blacklistedKernelModules = [ "sun8i_ce" ];
      kernelModules = [
        "sprdbt_tty"
        "sprdwl_ng"
      ];
      kernelPackages = (kernel.hosts.pizero pkgs "pizero" "aarch64-linux" pkgs.stdenv.hostPlatform.system).pizero-kernelPackages;
      kernelParams = [
        "console=ttyS0,115200n8"
        "loglevel=3"
        #"resume=${config.boot.resumeDevice}"
      ];
      loader = {
        grub.enable = false;
        generic-extlinux-compatible.enable = true;
      };

      initrd = {
        kernelModules = [
          "ac200_phy"
          "ahci"
          "dm_crypt"
          "dm_mod"
          "musb_hdrc"
          "phy_generic"
          "sun50i_h6_prcm_ppu"
          "sunxi"
          "sunxi_addr"
          "uas"
          "usbhid"
        ];

        systemd.tpm2.enable = false;

        luks.devices = {
          swapcrypt = {
            device = "/dev/disk/by-partlabel/disk-sda-swapcrypt";
            crypttabExtraOpts = [ "fido2-device=auto" ];
            preLVM = true;
            allowDiscards = true;
          };
          system = {
            device = "/dev/disk/by-partlabel/disk-main-system";
            crypttabExtraOpts = [ "fido2-device=auto" ];
            preLVM = true;
            allowDiscards = true;
          };
        };
      };
    };
  };
}
