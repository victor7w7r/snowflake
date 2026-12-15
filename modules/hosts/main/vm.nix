{ main-domains, inputs, ... }:
{
  imports = [ (inputs.den.namespace "main-domains" false) ];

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
  };

  den.aspects.main.vm.nixos =
    { lib, pkgs, ... }:
    let
      gpu = "d83c6dac-72a7-4e1b-b4ec-807f44c040e1";
    in
    {
      imports = [ inputs.nixvirt.nixosModules.default ];

      boot.extraModprobeConfig = ''
        options kvm-intel nested=1
        options kvmfr static_size_mb=32
      '';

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
              definition = pkgs.writeText "win.xml" (main-domains.lib.win { inherit pkgs gpu; });
              active = false;
              restart = false;
            }
            /*
              {
                definition = pkgs.writeText "win.xml" (ain-domains.lib.macos {  });
                active = false;
                restart = false;
              }
            */
          ];
        };
      };
    };
}
