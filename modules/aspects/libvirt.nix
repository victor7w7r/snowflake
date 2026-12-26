{
  den.aspects.libvirt.nixos = { lib, pkgs, ... }: {
    systemd.services = {
      libvirtd.environment.QEMU_TCG_THREAD = "multi";
      libvirt-default-network = {
        wantedBy = [ "multi-user.target" ];
        requires = [ "libvirtd.service" ];
        after = [ "libvirtd.service" ];
        path = [ pkgs.libvirt ];
        serviceConfig.Type = "oneshot";
        script = ''
          virsh -c qemu:///system net-autostart default
          virsh -c qemu:///system net-list --name | grep -qx default \
            || virsh -c qemu:///system net-start default
        '';
      };
    };

    environment = {
      persistence."/nix/persist".directories = lib.mkAfter [
        "/var/lib/libvirt"
        "/var/lib/qemu"
      ];
      sessionVariables.LIBVIRT_DEFAULT_URI = [ "qemu:///system" ];

      systemPackages = with pkgs; [
        nemu
        netcat-openbsd
        OVMFFull
        qemu-utils
        usbkvm
        virt-manager
        virt-viewer
        virtio-win
        virtnbdbackup
        virglrenderer
        win-spice
        x11_ssh_askpass
      ];
    };

    programs = {
      #mdevctl.enable = true;
      virt-manager.enable = true;
    };

    virtualisation = {
      spiceUSBRedirection.enable = true;
      libvirtd = {
        enable = true;
        onBoot = "start";
        qemu = {
          verbatimConfig = ''
            user = "victor7w7r"
            group = "users"
            max_queued = 1024
            namespaces = []
            cgroup_device_acl = [
              "/dev/null", "/dev/full", "/dev/zero", "/dev/random",
              "/dev/urandom", "/dev/ptmx", "/dev/kvm",
              "/dev/userfaultfd", "/dev/kvmfr0"
            ]
          '';
          runAsRoot = false;
          vhostUserPackages = with pkgs; [ virtiofsd ];
          swtpm.enable = true;
        };

        extraConfig = ''
          unix_sock_group = "libvirtd"
          unix_sock_ro_perms = "0777"
          unix_sock_rw_perms = "0770"
          auth_unix_ro = "none"
          auth_unix_rw = "none"
        '';
      };
    };
  };
}
