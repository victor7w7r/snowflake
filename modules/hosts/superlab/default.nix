{
  den,
  lib,
  inputs,
  kernelFor,
  network,
  tarball,
  zram,
  ...
}:
{
  perSystem.packages = {
    superlab-image = inputs.self.nixosConfigurations.superlab-sdimage.config.system.build.sdImage;
    superlab-mktarball = inputs.self.nixosConfigurations.superlab-tarball.config.system.build.tarball;
    superlab-boot = inputs.self.nixosConfigurations.superlab-tarball.config.system.build.bootFiles;
  };

  den = {
    hosts.aarch64-linux = lib.genAttrs [ "superlab" "superlab-sdimage" "superlab-tarball" ] (_: {
      users.victor7w7r = { };
    });

    aspects = {
      superlab-sdimage.includes = with den.aspects; [ superlab.common ];
      superlab-tarball.includes = with den.aspects; [
        superlab.common
        (tarball.lib.call { })
      ];
      superlab = {
        includes = with den.aspects; [ superlab.common ];
        common = {
          includes = with den.aspects; [
            (zram {
              value = "4G";
              memoryPercent = 100;
            })
            (kernelFor "superlab")
            (network "enP4p65s0" "12")
            superlab._

            role-base
            security
          ];

          nixos = { self', ... }: {
            networking.hostName = "v7w7r-radxarock5b";

            hardware = {
              firmware = with self'.packages; [ armbian-firmware ];
              deviceTree.name = "rockchip/rk3588-rock-5b.dtb";
            };

            systemd.tmpfiles.rules = [
              "L+ /lib/firmware/rtl_nic - - - - /run/current-system/firmware/rtl_nic"
              "L+ /lib/firmware/arm - - - - /run/current-system/firmware/arm"
            ];
          };
        };
      };
    };
  };
}
