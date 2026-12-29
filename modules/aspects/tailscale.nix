{
  den.aspects.tailscale = {
    nixos = {
      networking.firewall.trustedInterfaces = [ "tailscale0" ];
      systemd.services.tailscaled = {
        after = [ "network-online.target" ];
        wants = [ "network-online.target" ];
      };
      services.tailscale = {
        enable = true;
        openFirewall = true;
        useRoutingFeatures = "server";
        extraUpFlags = [
          "--advertise-exit-node"
          "--ssh"
          "--accept-dns=true"
          "--accept-routes"
        ];
      };
    };

    homeManager.services.pbgopy.enable = true;
  };
}
