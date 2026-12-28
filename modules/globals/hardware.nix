{
  den.default = {
    os = { pkgs, ... }: {
      environment.systemPackages = with pkgs; [
        cpulimit
        cyme
        pciutils
        usbutils
      ];
    };

    nixos =
      {
        isGraphic,
        isX86,
        isPhone,
        lib,
        pkgs,
        ...
      }:
      {
        environment.systemPackages = with pkgs; [
          fan2go
          hwinfo
          iio-sensor-proxy
          lm_sensors
          lshw
        ];

        nixpkgs.overlays = [
          (_: prev: {
            makeModulesClosure = x: prev.makeModulesClosure (x // { allowMissing = true; });
            mbrola-voices = prev.mbrola-voices.override { languages = [ "*1" ]; };
            linux-firmware = prev.linux-firmware.overrideAttrs (_: {
              postInstall = ''
                rm -rf "$out"/lib/firmware/intel/iwlwifi
                rm -rf "$out"/lib/firmware/{ath11k,ath12k,libertas,nvidia,cxgb4,ti-connectivity,cypress,xe}
                rm -rf "$out"/lib/firmware/{mellanox,mrvl,netronome,dpaa2,qed,bnx2x,liquidio,rtw89,dpaa2,dell,LENOVO}
                find "$out/lib/firmware" -xtype l -print -delete
              '';
            });
          })
        ];

        hardware = lib.mkMerge [
          (lib.mkIf isGraphic { graphics.enable = true; })
          (lib.mkIf (isGraphic && isX86) { graphics.enable32Bit = true; })
          {
            wirelessRegulatoryDatabase = true;
            firmwareCompression = "none";
            sensor.iio.enable = true;
            ksm.enable = true;
            enableRedistributableFirmware = lib.mkForce false;
            firmware = lib.optional (isX86 || isPhone) pkgs.linux-firmware;
          }
        ];
        services = {
          power-profiles-daemon.enable = lib.mkForce true;
          tlp.enable = lib.mkForce false;
        };
        programs = {
          corefreq.enable = true;
          iotop.enable = true;
          usbtop.enable = true;
        };
      };
  };
}
