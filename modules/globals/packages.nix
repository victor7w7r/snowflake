{
  den.default = {
    os = { pkgs, isPersistent, ... }: {
      environment.systemPackages =
        with pkgs;
        [
          #self'.packages.hf
          #self'.packages.texoxide
          (python3.withPackages (ps: with ps; [ requests ]))
          brush
          chafa
          choose
          clolcat
          cmd-wrapped
          dipc
          file
          gnused
          gnutar
          lsof
          mommy
          p7zip
          phraze
          procs
          progress
          pv
          ripgrep
          rsyncy
          sd
          sig
          sshfs
          superfile
          tre-command
          viddy
          walk
          xz
        ]
        ++ (lib.optionals isPersistent [
          sampler
          wtfutil
        ]);
    };

    nixos =
      {
        inputs',
        pkgs,
        self',
        isPersistent,
        ...
      }:
      {
        environment.systemPackages =
          with pkgs;
          with self'.packages;
          [
            #procmux
            #socktop
            #kmon
            cod
            cryptsetup
            fman
            fzf-open
            inputs'.agenix.packages.default
            killall
            lazyjournal
            open
            pik
            progressline
            systemctl-tui
            sysstat
            ugm
            zps
          ]
          ++ (lib.optionals isPersistent [
            fatrace
            jfbview
            loop
            nchat
            stig
            termscp
            tuifimanager
          ]);

        programs = {
          bash.blesh.enable = true;
          less.enable = true;
          nano.enable = false;
          gnupg.agent = {
            enable = true;
            enableSSHSupport = true;
            pinentryPackage = pkgs.pinentry-tty;
          };
          pay-respects.enable = true;
        };
      };

    homeManager = { lib, isPersistent, ... }: {
      services.pueue.enable = isPersistent;
      programs = {
        atool.enable = isPersistent;
        bottom.enable = isPersistent;
        command-not-found.enable = lib.mkDefault false;
        fd.enable = true;
        fish.generateCompletions = lib.mkDefault false;
        navi.enable = isPersistent;
        rclone.enable = isPersistent;
        ripgrep-all.enable = isPersistent;
        tealdeer.enable = isPersistent;
        yazi.enable = isPersistent;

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
