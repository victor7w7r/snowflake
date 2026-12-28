{ kernel, ... }: {
  den.aspects.handheld.boot.nixos = { config, pkgs, ... }: {
    boot = {
      kernelPackages = (kernel.hosts.handheld pkgs "handheld" "x86_64-linux" pkgs.stdenv.hostPlatform.system).handheld-kernelPackages;
      extraModprobeConfig = "options kvm-amd nested=1";
      kernelParams = [
        "mitigations=off"
        "nospectre_v1"
        "amdgpu.dcdebugmask=0x40010"
        "nospectre_v2"
        "spec_store_bypass_disable=off"
        "amdgpu.sg_display=0"
        "amd_iommu=on"
        "amd_pstate=passive"
        "resume=${config.boot.resumeDevice}"
      ];

      initrd = {
        availableKernelModules = [
          "dm_crypt"
          "dm_mod"
          "snd_soc_cs35l41_i2c"
        ];
        kernelModules = [
          "amdgpu"
          "cryptd"
          "dm_mod"
          "dm_crypt"
          "encrypted_keys"
          "usbhid"
        ];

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
          };
        };
      };
    };
  };
}
