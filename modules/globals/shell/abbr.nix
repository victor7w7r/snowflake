{
  den.default.homeManager.programs.zsh.zsh-abbr = {
    enable = true;
    abbreviations = {
      ":q" = "exit";
      ":wq" = "exit";

      tree = "ll --tree --level=2";
      t2 = "ll --tree --level=2";
      t2a = "ll --tree --level=2 -a";

      "664" = "chmod 664";
      "775" = "chmod 775";

      tt = "tmux attach || tmux new-session -s main";
      ta = "tmux attach -t";
      tn = "tmux new -s";
      tl = "tmux ls";
      tk = "tmux kill-session -t";

      dud = "du -d 1 -h";
      duf = "du -sh *";

      cpv = "rsync -a --no-o --no-g -h --info=progress2 -P";
      cpvr = "rsync -a --no-o --no-g -h --info=progress2 --append";
      clearf = "cat /dev/null >";
      clrf = "cat /dev/null >";
    };
  };
}
