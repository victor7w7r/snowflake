{
  den.aspects.virt.libvirt.nixos = { pkgs, ... }: {
    environment = {
      persistence."/nix/persist".directories = [
        "/var/lib/libvirt"
        "/var/lib/swtpm-localca"
      ];
      sessionVariables.LIBVIRT_DEFAULT_URI = [ "qemu:///system" ];
      systemPackages = with pkgs; [
        nemu
        #OVMFFull
        #qemu-utils
        virtnbdbackup
        x11_ssh_askpass
      ];
    };

    networking = {
      nat.internalInterfaces = [ "virbr0" ];
      firewall.trustedInterfaces = [ "virbr0" ];
    };

    nixpkgs.overlays = [
      (_: prev: {
        mdevctl = prev.mdevctl.overrideAttrs (old: {
          postInstall = builtins.replaceStrings [ "ln -s mdevctl.8" ] [ ": ln -s mdevctl.8" ] old.postInstall;
        });
      })
    ];
    programs = {
      mdevctl.enable = true;
      virt-manager.enable = true;
    };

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

    virtualisation = {
      spiceUSBRedirection.enable = true;
      libvirtd = {
        enable = true;
        qemu = {
          runAsRoot = true;
          vhostUserPackages = [ pkgs.virtiofsd ];
          swtpm.enable = true;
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
        };
      };
    };
  };
}
