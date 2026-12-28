{
  den.aspects.dev = { user, ... }: {

    os = { pkgs, ... }: {
      environment.systemPackages = with pkgs; [
        atac
        dos2unix
        dblab
        posting
      ];
      programs.direnv = {
        enable = true;
        enableZshIntegration = true;
        nix-direnv.enable = true;
      };
    };

    nixos =
      {
        config,
        pkgs,
        self',
        ...
      }:
      {
        environment = {
          persistence."/nix/persist".users."${user.name}".directories = [
            ".cache/mise"
            ".cargo"
            ".copilot"
            ".go"
            ".gradle"
            ".local/share/mise"
            ".npm"
            ".rustup"
          ];

          systemPackages =
            with pkgs;
            with self'.packages;
            [
              loc
              jwtui
            ];
        };

        programs.ccache.enable = true;

        nixpkgs.overlays = [
          (_: prev: {
            ccacheWrapper = prev.ccacheWrapper.override {
              extraConfig = ''
                export CCACHE_COMPRESS=1
                export CCACHE_DIR="${config.programs.ccache.cacheDir}"
                export CCACHE_UMASK="007"
                export CCACHE_SLOPPINESS=random_seed
                export CCACHE_PREFIX="${prev.strace}/bin/strace -e trace=file,process -o /tmp/ccache_strace.log"
              '';
            };
          })
        ];

        systemd.tmpfiles.rules = [
          "d ${config.programs.ccache.cacheDir}                        770 root    nixbld  - -"
          "d /var/cache/sccache                        770 root    nixbld  - -"
          "d /var/cache/gocache                        770 root    nixbld  - -"
        ];

        nix.settings.extra-sandbox-paths = [
          config.programs.ccache.cacheDir
          "/var/cache/sccache"
          "/var/cache/gocache"
        ];
      };

    provides.to-users.homeManager.programs = {
      jq.enable = true;
      lazysql.enable = true;
      mise = {
        enable = true;
        enableZshIntegration = true;
        enableBashIntegration = true;
        globalConfig.settings = {
          trusted_config_paths = [ "~/repositories" ];
          node.compile = false;
          npm.bun = true;
        };
      };
    };
  };
}
