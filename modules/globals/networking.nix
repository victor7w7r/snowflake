{
  den.default = {
    nixos =
      {
        isPersistent,
        isPhone,
        isLive,
        isWsl,
        lib,
        pkgs,
        self',
        ...
      }:
      {
        environment = lib.optionalAttrs isPersistent {
          persistence."/nix/persist".directories = lib.mkAfter [
            "/etc/NetworkManager"
            "/var/lib/NetworkManager"
          ];
          systemPackages = with pkgs; [
            axel
            ethtool
            iptables
            netscanner
            net-tools
            wget2
            slirp4netns
            self'.packages.ssh-list
            self'.packages.aim
          ];
        };

        networking = {
          dhcpcd = {
            enable = !isWsl;
            wait = "background";
          };
          firewall = {
            enable = true;
            allowPing = true;
            checkReversePath = "loose";
            logRefusedPackets = true;
            logRefusedConnections = false;
            logReversePathDrops = true;
            allowedTCPPorts = [
              22
              53
              67
            ];
            allowedUDPPorts = [
              53
              67
            ];
          };

          nftables = {
            enable = !isPhone;
            ruleset = ''
              table ip custom_nat {
                chain postrouting {
                  type nat hook postrouting priority srcnat; policy accept;
                  oifname "enp1s0" ip saddr 10.200.0.0/16 masquerade
                }
              }
            '';
          };
          nat.enable = true;
          modemmanager.enable = lib.mkForce isPhone;
          networkmanager = {
            enable = !isWsl;
            insertNameservers = [
              "8.8.8.8"
              "1.1.1.1"
            ];
            dhcp = "dhcpcd";
          };
        }
        // (lib.optionalAttrs (!isWsl) {
          nameservers = [
            "8.8.8.8"
            "1.1.1.1"
          ];
          extraHosts = ''
            192.168.100.11 passbolt.local
            100.64.0.4 passbolt.local
          '';
        });

        programs = lib.optionalAttrs isPersistent {
          bandwhich.enable = true;
          trippy.enable = true;
        };

        services.openssh = lib.mkForce {
          enable = true;
          settings = {
            AcceptEnv = null;
            PermitRootLogin = if (isPhone || isLive) then "yes" else lib.mkDefault "prohibit-password";
            PasswordAuthentication = true;
            MaxAuthTries = 3;
            ClientAliveInterval = 300;
            ClientAliveCountMax = 2;
          };
        };
      };

    os = { pkgs, ... }: {
      environment.systemPackages = with pkgs; [
        #ariang
        screego
        curlFull
        doggo
        #self'.packages.goto
        gping
        inetutils
        lazyssh
        openresolv
        speedtest-cli
        sshs
        tcpdump
        wget
        wol
      ];
    };
  };
}
