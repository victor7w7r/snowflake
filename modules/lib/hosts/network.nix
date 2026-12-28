{
  _module.args.hosts.lib.network = iface: address: {
    nixos.networking.networkmanager.ensureProfiles.profiles."static-network" = {
      connection = {
        id = "static-network";
        type = "ethernet";
        interface-name = iface;
        autoconnect = true;
      };
      ipv6.method = "disabled";
      ipv4 = {
        method = "manual";
        addresses = "192.168.100.${address}";
        gateway = "192.168.100.1";
        dns = "1.1.1.1;8.8.8.8;";
      };
    };
  };
}
