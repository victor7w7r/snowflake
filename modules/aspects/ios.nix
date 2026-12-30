{
  den.aspects.ios = {
    nixos =
      {
        lib,
        pkgs,
        user,
        self',
        ...
      }:
      {
        environment = {
          sessionVariables = {
            LIBCLANG_PATH = "${pkgs.libclang.lib}/lib";
            PROTOC = "${pkgs.protobuf}/bin/protoc";
            PROTOC_INCLUDE = "${pkgs.protobuf}/include";
          };
          systemPackages = with pkgs; [
            binutils
            clang
            gcc
            llvm
            nodejs_24
            pkg-config
            pnpm
            protobuf
            sqlite
            self'.packages.x86sim
          ];

          persistence."/nix/persist".users."${user.name}".directories = lib.mkAfter [
            ".cache/omarchy-apple-dev"
            ".cache/org.swift.swiftpm"
            ".cache/x86sim"
            ".cache/x86sim-appimage"
            ".config/bruno"
            ".config/x86sim"
            ".config/xtool"
            ".local/lib/omarchy-apple-dev"
            ".local/share/omarchy-apple-dev"
            ".local/share/x86sim"
            ".local/share/x86sim-dev"
            ".swiftpm"
            "/var/tmp"
            "pymobile3-venv"
          ];
        };

        networking.firewall.allowedTCPPorts = [
          4004
          7380
        ];

        systemd.tmpfiles.rules = [
          "d /opt 0755 root root -"
          "d /home/${user.name}/.cache/omarchy-apple-dev/konan 0755 ${user.name} users -"
          "L /home/${user.name}/.konan - - - - /home/${user.name}/.cache/omarchy-apple-dev/konan"
        ];
      };

    homeManager = { pkgs, ... }: { home.packages = [ pkgs.bruno ]; };
  };
}
