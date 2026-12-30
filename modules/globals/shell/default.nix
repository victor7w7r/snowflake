{ den, ... }: {
  den.default = {
    includes = [ (den.batteries.unfree [ "zsh-abbr" ]) ];

    os.programs.zsh.enable = true;
    nixos.environment.pathsToLink = [ "/share/zsh" ];

    homeManager = { isPersistent, ... }: {
      programs = {
        /*
          intelli-shell = {
            enable = isPersistent;
            enableZshIntegration = isPersistent;
          };
        */
        bash = {
          enable = true;
          enableCompletion = true;
          enableVteIntegration = true;
          historyControl = [ "erasedups" ];
          historyFileSize = 1000000;
          historySize = 10000;
          historyIgnore = [
            "ls"
            "cd"
            "exit"
          ];
        };
        zsh = {
          autocd = true;
          enable = true;
          enableCompletion = true;
          autosuggestion.enable = true;

          syntaxHighlighting = {
            enable = true;
            styles = {
              "alias" = "fg=magenta,bold";
              "command" = "fg=cyan";
            };
          };
          history = {
            extended = true;
            path = "$HOME/.zsh_history";
            save = 10000;
            size = 10000;
            share = true;
          };
          dirHashes = {
            docs = "$HOME/Documentos";
          };
          cdpath = [ "~/repositories/snowflake" ];
        };

        atuin = {
          enable = isPersistent;
          enableBashIntegration = true;
          enableZshIntegration = true;
          flags = [
            "--disable-up-arrow"
            "--disable-ctrl-r"
          ];
          settings = {
            auto_sync = true;
            sync_frequency = "5m";
            sync_address = "http://100.64.0.13:8888";
            search_mode = "fuzzy";
            keymap_mode = "vim-insert";
            update_check = "false";
            style = "compact";
            theme = {
              name = "autumn";
            };
          };
        };
      };
    };
  };
}
