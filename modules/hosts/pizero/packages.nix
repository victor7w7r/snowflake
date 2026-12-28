{ inputs, ... }: {
  den.aspects.pizero.default-packages = {
    nixos = { lib, self', ... }: {
      nix.settings.max-jobs = lib.mkDefault 2;
      systemd.tmpfiles.rules = [
        "L+ /lib/firmware/uwe5622 - - - - /run/current-system/firmware"
        "L+ /lib/firmware/wcnmodem.bin - - - - /run/current-system/firmware/wcnmodem.bin"
        "L+ /lib/firmware/wifi_2355b001_1ant.ini - - - - /run/current-system/firmware/wifi_2355b001_1ant.ini"
      ];

      system.autoUpgrade.enable = lib.mkForce false;

      hardware = {
        firmware = with self'.packages; lib.singleton uwe5622-firmware;
        deviceTree = {
          name = "allwinner/sun50i-h618-orangepi-zero2w.dtb";
          overlays =
            map
              (dtso: {
                name = "${inputs.armbian}/patch/kernel/archive/sunxi-6.18/overlay_64/sun50i-h616-${dtso}";
                dtsFile = "${inputs.armbian}/patch/kernel/archive/sunxi-6.18/overlay_64/sun50i-h616-${dtso}.dtso";
              })
              [
                "i2c2-ph"
                "i2c3-pg"
                "i2c3-ph"
                "i2c4-pg"
                "i2c4-ph"
                "keys"
                "pwm1-ph3"
                "pwm1-pi11"
                "pwm2-ph2"
                "pwm2-pi12"
                "pwm3-ph0"
                "pwm3-pi13"
                "uart2-pg"
                "uart2-pg-rts-cts"
                "uart2-ph"
                "uart2-ph-rts-cts"
                "uart2-pi"
                "uart2-pi-rts-cts"
                "uart3-pi"
                "uart3-pi-rts-cts"
                "uart4-pi"
                "uart4-pi-rts-cts"
                "uart5"
              ];
        };
      };
    };
  };
}
