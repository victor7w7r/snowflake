{
  den.default = {
    os =
      { pkgs, self', ... }:
      {
        environment.systemPackages = with pkgs; [
          atool
          brush
          bunster
          choose
          clolcat
          file
          #self'.packages.hf
          gnused
          gnutar
          inxi
          lemmeknow
          self'.packages.loop
          lsof
          hexyl
          mommy
          p7zip
          phraze
          progress
          pv
          ripgrep
          rsyncy
          sshfs
          sd
          sig
          sqlite
          #self'.packages.texoxide
          tmux
          tre-command
          xz
          (python3.withPackages (
            ps: with ps; [
              requests
            ]
          ))
        ];
      };

    nixos =
      {
        inputs',
        pkgs,
        self',
        ...
      }:
      {
        environment.systemPackages =
          with pkgs;
          with self'.packages;
          [
            #procmux
            busybox
            cod
            cryptsetup
            fatrace
            fsarchiver
            gdown
            inputs'.agenix.packages.default
            journalview
            killall
            kmon
            lazyjournal
            lazysys
            lnav
            modprobed-db
            pik
            s-tui
            self'.packages.open
            self'.packages.progressline
            #socktop
            systemctl-tui
            sysz
            watchexec
            zps
          ];

        programs = {
          less.enable = true;
          nano.enable = false;
          #bash.blesh.enable = true;
          pay-respects.enable = true;
          skim.enable = true;
        };
      };

    provides.to-users.homeManager =
      { lib, ... }:
      {
        programs = {
          command-not-found.enable = lib.mkDefault false;
          fd.enable = true;
          fish.generateCompletions = lib.mkDefault false;
          rclone.enable = true;
          ripgrep-all.enable = true;

          bat = {
            enable = true;
            config = {
              pager = "less -FR";
              theme = "Dracula";
              "italic-text" = "always";
              style = "numbers";
            };
          };

          btop = {
            enable = true;
            settings = {
              color_theme = "dracula";
              theme_background = false;
              update_ms = 500;
            };
          };

          eza = {
            enable = true;
            enableZshIntegration = true;
            enableBashIntegration = true;
            colors = "always";
            extraOptions = [
              "--group-directories-first"
              "--header"
              "--no-quotes"
            ];
          };

          fzf = {
            enable = true;
            enableZshIntegration = true;
            enableBashIntegration = true;
            enableNushellIntegration = false;
            defaultOptions = [
              "--height 40%"
              "--reverse"
              "--border"
              "--color=16"
            ];
            defaultCommand = "rg --files --hidden --glob=!.git/";
          };

          zoxide = {
            enable = true;
            enableZshIntegration = true;
            enableBashIntegration = true;
            options = [ "--cmd cd" ];
          };
        };
      };
  };
}
