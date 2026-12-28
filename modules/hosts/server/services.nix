{
  den.aspects.server.services.nixos = { lib, pkgs, ... }: {
    services = {
      cockpit = {
        enable = true;
        showBanner = false;
        openFirewall = true;
        plugins = with pkgs; [
          cockpit-files
          cockpit-machines
          cockpit-podman
        ];
        allowed-origins = [
          "https://192.168.100.10:9090"
          "http://192.168.100.10:9090"
          "https://100.64.0.1:9090"
          "http://100.64.0.1:9090"
        ];
        settings.WebService = {
          ProtocolHeader = "X-Forwarded-Proto";
          ForwardedForHeader = "X-Forwarded-For";
          AllowUnencrypted = true;
          LoginTo = true;
          AllowMultiHost = true;
        };
      };

      lvm.boot.thin.enable = true;
      rustdesk-server.enable = false;
      thermald.enable = true;
      scx-loader = {
        enable = true;
        config = {
          default_sched = "scx_bpfland";
          default_mode = "Auto";
        };
      };
      xserver.displayManager.lightdm.enable = lib.mkForce false;

      xrdp = {
        enable = true;
        defaultWindowManager = "${pkgs.writeShellScript "xrdp-session" ''
          exec ${pkgs.bash}/bin/bash -l "$HOME/.xsession-hm"
        ''}";
        openFirewall = true;
      };

      # nix-store --generate-binary-cache-key cache.v7w7r.local \
      #   /nix/persist/var/lib/secrets/harmonia.secret \
      #   /nix/persist/var/lib/secrets/harmonia.pub

      harmonia.cache = {
        enable = false;
        signKeyPaths = [ "/var/lib/secrets/harmonia.secret" ];
      };

      nginx = {
        enable = false;
        recommendedTlsSettings = true;
        virtualHosts."cache.v7w7r.local" = {
          enableACME = false;
          forceSSL = false;
          locations."/".extraConfig = ''
            proxy_pass http://127.0.0.1:5000;
            proxy_set_header Host $host;
            proxy_redirect http:// https://;
            proxy_http_version 1.1;
            proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
            proxy_set_header Upgrade $http_upgrade;
            proxy_set_header Connection $connection_upgrade;
          '';
        };
      };
    };
  };
}
