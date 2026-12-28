{
  den.default = {
    os = { pkgs, ... }: {
      environment.systemPackages = with pkgs; [
        #self'.packages.hf
        #self'.packages.texoxide
        (python3.withPackages (ps: with ps; [ requests ]))
        atool
        brush
        bunster
        choose
        clolcat
        cmd-wrapped
        file
        gnused
        gnutar
        inxi
        lemmeknow
        lsof
        mommy
        p7zip
        phraze
        progress
        pv
        ripgrep
        rsyncy
        sampler
        chafa
        dipc
        sd
        sig
        sqlite
        sshfs
        tmux
        tre-command
        viddy
        superfile
        termscp
        walk
        wtfutil
        xz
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
            fzf-open
            inputs'.agenix.packages.default
            journalview
            killall
            jfbview
            #kmon
            lazyjournal
            lazysys
            lnav
            modprobed-db
            pik
            fman
            ugm
            nchat
            stig
            tuifimanager
            s-tui
            self'.packages.loop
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
          gnupg.agent = {
            enable = true;
            enableSSHSupport = true;
            pinentryPackage = pkgs.pinentry-tty;
          };
          #bash.blesh.enable = true;
          pay-respects.enable = true;
          skim.enable = true;
        };
      };

    provides.to-users.homeManager = { lib, ... }: {
      services.pueue.enable = true;
      programs = {
        bottom.enable = true;
        command-not-found.enable = lib.mkDefault false;
        fd.enable = true;
        fish.generateCompletions = lib.mkDefault false;
        navi.enable = true;
        rclone.enable = true;
        ripgrep-all.enable = true;
        tealdeer.enable = true;

        yazi.enable = true;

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
