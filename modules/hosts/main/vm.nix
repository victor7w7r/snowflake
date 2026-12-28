{
  inputs,
  win-domain,
  macos-domain,
  ...
}:
{
  flake-file.inputs = {
    nixvirt = {
      url = "https://flakehub.com/f/AshleyYakeley/NixVirt/*.tar.gz";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    macos-kvm = {
      url = "github:Coopydood/ultimate-macOS-KVM";
      flake = false;
    };

    osx-kvm = {
      url = "github:kholia/OSX-KVM";
      flake = false;
    };

    nixpkgs-qemu9.url = "github:NixOS/nixpkgs/fcb54ddcc974cff59bdfb7c1ac9e080299763d2d";
  };

  den.aspects.main.vm = {
    nixos =
      {
        config,
        lib,
        pkgs,
        inputs',
        ...
      }:
      let
        gpu = "d83c6dac-72a7-4e1b-b4ec-807f44c040e1";
      in
      {
        imports = [ inputs.nixvirt.nixosModules.default ];

        boot = {
          extraModprobeConfig = ''
            options kvm-intel nested=1
            options kvmfr static_size_mb=32
          '';
          extraModulePackages = [ config.boot.kernelPackages.kvmfr ];
        };

        services.udev.extraRules = ''SUBSYSTEM=="kvmfr", KERNEL=="kvmfr0", OWNER="qemu-libvirtd", GROUP="kvm", MODE="0660"'';
        systemd.tmpfiles.rules = lib.mkAfter [
          "d /var/lib/libvirt/roms 0755 libvirt-qemu kvm -"
          "d /var/lib/libvirt/images 0755 libvirt-qemu kvm -"
        ];

        virtualisation = {
          kvmgt = {
            enable = true;
            vgpus."i915-GVTg_V5_4".uuid = [ gpu ];
          };
          libvirt = {
            enable = true;
            swtpm.enable = true;
            connections."qemu:///system".domains = [
              {
                definition = pkgs.writeText "win.xml" (win-domain {
                  inherit pkgs gpu;
                });
                active = false;
                restart = false;
              }
              {
                definition = pkgs.writeText "win.xml" (macos-domain {
                  inherit gpu;
                });
                active = false;
                restart = false;
              }
            ];
          };
          libvirtd.qemu.package =
            (pkgs.qemu_full.override {
              cephSupport = false;
              enableDocs = false;
              xenSupport = false;
              hostCpuTargets = [
                "i386-softmmu"
                "x86_64-softmmu"
                "aarch64-softmmu"
              ];
            }).overrideAttrs
              (
                _: __: {
                  version = inputs'.nixpkgs-qemu9.legacyPackages.qemu_full.version;
                  src = inputs'.nixpkgs-qemu9.legacyPackages.qemu_full.src;
                  patches =
                    (map (patch: "${inputs.nixpkgs-qemu9}/pkgs/applications/virtualization/qemu/${patch}.patch") [
                      "fix-qemu-ga"
                      "provide-fallback-for-utimensat"
                      "revert-ui-cocoa-add-clipboard-support"
                      "revert-ui-cocoa-use-the-standard-about-panel"
                      "remove-ui-cocoa-use-safe-area-insets"
                    ])
                    ++ [
                      (pkgs.fetchpatch {
                        url = "https://gitlab.com/qemu-project/qemu/-/commit/3e4546d5bd38a1e98d4bd2de48631abf0398a3a2.diff";
                        sha256 = "sha256-oC+bRjEHixv1QEFO9XAm4HHOwoiT+NkhknKGPydnZ5E=";
                        revert = true;
                      })
                    ];
                }
              );
        };
      };

    provides.to-users.homeManager.programs.looking-glass-client = {
      enable = true;
      settings = {
        input = {
          rawMouse = "yes";
          escapeKey = "KEY_RIGHTCTRL";
        };
        spice = {
          enable = "yes";
          captureOnStart = "yes";
        };
      };
    };
  };
}
