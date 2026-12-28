{
  den,
  inputs,
  network,
  sdcard,
  tarball,
  zram,
  ...
}:
{
  #mount /dev/sde1 /mnt && rm -rf /mnt/* && tar --zstd -xvf boot.tar.zst -C /mnt/ --no-same-owner && sync && umount /dev/sde1 && udisksctl power-off -b /dev/sde
  #mount -o noatime,nodiratime,lazytime,discard=async,compress-force=zstd:3,subvol=@nix /dev/sde2 /mnt && rm -rf /mnt/store/* && tar --zstd -xvf store.tar.zst -C /mnt/store/ && sync && umount /dev/sde2 && udisksctl power-off -b /dev/sde

  perSystem.packages = {
    pizero-toplevel = inputs.self.nixosConfigurations.pizero.config.system.build.toplevel;
    pizero-image = inputs.self.nixosConfigurations.pizero-sdimage.config.system.build.sdImage;
    pizero-mktarball = inputs.self.nixosConfigurations.pizero-tarball.config.system.build.tarball;
    pizero-boot = inputs.self.nixosConfigurations.pizero-tarball.config.system.build.bootFiles;
  };

  den = {
    hosts.aarch64-linux = {
      pizero.users = {
        #root = { };
        victor7w7r = { };
      };
      pizero-sdimage.users = {
        #root = { };
        victor7w7r = { };
      };
      pizero-tarball.users = {
        #root = { };
        victor7w7r = { };
      };
    };

    aspects = {
      pizero-sdimage.includes = with den.aspects; [
        pizero.common
        (sdcard.lib.call { })
      ];
      pizero-tarball.includes = with den.aspects; [
        pizero.common
        (tarball.lib.call { })
      ];
      pizero = {
        includes = with den.aspects; [ pizero.common ];
        common = {
          includes = with den.aspects; [
            (zram {
              value = "256M";
              memoryPercent = 100;
            })
            (network "eth0" "11")
            pizero._

            dev
            disks
            emulation
            games
            persistence
            root
            tailscale
            victor7w7r
          ];

          nixos = { lib, ... }: {
            networking.hostName = "v7w7r-opizero2w";
            environment.persistence."/nix/persist" = {
              users = {
                "victor7w7r".directories = lib.mkForce [
                  "repositories"
                  "remote"
                  ".config/nix"
                  ".local/share/cod"
                  ".local/share/zoxide"
                  ".ssh"
                  ".gnupg"
                ];
                root.directories = lib.mkForce [ ".zsh" ];
              };
            };
          };
        };
      };
    };
  };
}
