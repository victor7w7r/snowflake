{ kernel, ... }: {
  den.aspects.superlab.boot.nixos = { pkgs, ... }: {
    boot = {
      kernelParams = [ "usbcore.autosuspend=-1" ];
      extraModprobeConfig = "options usbcore autosuspend=-1";
      loader = {
        grub.enable = false;
        generic-extlinux-compatible.enable = true;
      };
      kernelPackages = (kernel.hosts.superlab pkgs "superlab" "aarch64-linux" pkgs.stdenv.hostPlatform.system).superlab-kernelPackages;

      initrd = {
        kernelModules = [
          "display_connector"
          "dm_crypt"
          "dm_mod"
          "rng_core"
          "rockchip_rng"
          "rockchipdrm"
          "spi_rockchip_sfc"
          "uas"
          "usbhid"
          #"rk_crypto2"
        ];

        services.udev.rules = ''KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="1050", MODE="0402", TAG+="uaccess"'';

        systemd = {
          tpm2.enable = false;
          fido2.enable = true;
        };

        luks.devices = {
          swapcrypt = {
            device = "/dev/disk/by-partlabel/disk-main-swapcrypt";
            crypttabExtraOpts = [ "fido2-device=auto" ];
            allowDiscards = true;
          };
          system = {
            device = "/dev/disk/by-partlabel/disk-main-system";
            crypttabExtraOpts = [ "fido2-device=auto" ];
            allowDiscards = true;
            preLVM = true;
          };
        };
      };
    };
  };
}
