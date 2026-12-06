{
  den = {
    aspects = {
      snowflake.user = {
        description = "snowflake";
        hashedPassword = "$y$j9T$ieUYJ2thSsvR1M37kWe651$yt0z7Ga3..johS8fyA1Y9GaoddW.jfE838xXiFhcus1";
      };
      root.user = {
        initialHashedPassword = "$y$j9T$ieUYJ2thSsvR1M37kWe651$yt0z7Ga3..johS8fyA1Y9GaoddW.jfE838xXiFhcus1";
      };
      victor7w7r.user =
        {
          isPhone,
          lib,
          pkgs,
          ...
        }:
        {
          description = "victor7w7r";
          openssh.authorizedKeys.keys = [
            "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINGTZ3iQqtjrClKVnqQ0w9Yn2sUoE9lAAW8ZYhR45nV5 arkano036@gmail.com"
          ];
        }
        // (lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux {
          hashedPassword =
            if isPhone then
              "$y$j9T$we5ItV5unuB7IZ2TAHbF1/$dQE6b45eBAyJrzdE65l/nS.ynywSF5ZmaIfExnj4RF3"
            else
              "$y$j9T$ieUYJ2thSsvR1M37kWe651$yt0z7Ga3..johS8fyA1Y9GaoddW.jfE838xXiFhcus1";

        });
    };

    default = {
      nixos.users.groups = {
        i2c = { };
        plugdev = { };
      };

      provides.to-users.user =
        { lib, pkgs, ... }:
        lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux {
          linger = true;
          extraGroups = [
            "adbusers"
            "audio"
            "dialout"
            "gamemode"
            "input"
            "kvm"
            "feedbackd"
            "incus-admin"
            "i2c"
            "libvirt-qemu"
            "libvirtd"
            "plugdev"
            "power"
            "qemu"
            "qemu-libvirtd"
            "podman"
            "realtime"
            "storage"
            "tty"
            "video"
          ];
        };
    };
  };
}
