{
  den.default.homeManager = { lib, ... }: {
    programs =
      {
        ngc = "sudo nix-env -p /nix/var/nix/profiles/system --delete-generations +1 && nix-collect-garbage -d";
        no = "nix-store --optimise";
        nr = "nix-store --verify --check-contents --repair";
        nfu = "nix flake update --flake /etc/nixos";
        nfl = "nix flake lock --flake /etc/nixos";
        ncomp = ''test "$(readlink -f /run/current-system)" = "$(readlink -f /nix/var/nix/profiles/system)" && echo "YES" || echo "NO"'';

        _ = "sudo";
        c = "clear";
        chmox = "chmod +x";
        clear = "clear && printf '\\e[3J'";
        cp = "cp -rvi";
        mkdir = "mkdir -pv";
        mv = "mv -iv";
        rm = "rm -rvif";
        sudo = "sudo --preserve-env=TMUX";
        rcp = "rsyncy -avhE --progress --partial --info=stats2 --inplace --no-i-r --numeric-ids --human-readable";
        rmv = "rsyncy -avhE --no-compress --progress --remove-source-files --partial --info=stats2 --inplace --no-i-r --numeric-ids --human-readable";

        "-" = "cd -";
        "~" = "cd ~";
        ".." = "cd ..";
        "..." = "cd ../..";
        "...." = "cd ../../..";
        "....." = "cd ../../../..";

        ssh = "TERM=xterm-256color command ssh";
        cat = "bat -p";
        bat = "bat -P --paging=never";
        b = "bat";
        find = "fd";
        ncdu = "gdu";
        lj = "lazyjournal";
        lsusb = "cyme";
        w = "viddy";
        man = "tldr";
        ps = "procs";
        watch = "viddy";

        o = "open .";
        t = "btop";
        top = "t";
        htop = "t";
        bmtop = ''btm $([ "$COLOR_SCHEME" = "light" ] && echo "--color default-light")'';

        g = "git";
        gs = "git status -sb";
        ga = "git add";
        gc = "git commit";
        gd = "git diff";
        gp = "git push";
        gl = "git log --oneline --graph --decorate -20";
        lg = "lazygit";
        gg = "lg";
        diff = "difftastic";

        l = "eza --icons --git --classify=auto --color --group-directories-first --sort=extension -a";
        ls = "l";
        ll = lib.mkForce "l -l --octal-permissions --no-permissions --header --group --created --modified";
        lsa = "ls -aG";
        ldot = "ls -ld .*";
        lt = "eza --tree --level=2 --icons";

        nvim = "TERM=xterm-kitty nvim";
        vim = "nvim";
        vi = "nvim";
        v = "nvim";

        sc = "sudo systemctl";
        scu = "systemctl --user";
        sct = "systemctl-tui";
        failed = "systemctl --failed";
        jerr = "journalctl -b -p err";

        fastfetch = "fastfetch -c $HOME/.config/fastfetch/config.conf";
        faf = "fastfetch";
        fetch = "fastfetch";
        neofetch = "fastfetch";

        path = ''echo $PATH | tr ":" "\n" | nl'';
        cow = "customfortunes | cowsay $(random-opts) --random --super";
        tarls = "tar -tvf";
        untar = "tar -xf";
        du = "dust";
        biggest = "dust -d 1 -r";
        dux = "dust -x -d 1";
        dud = "dust -D -d 1";
        duf = "dust -d 1";
        grep = "grep -H --color=auto";
        py = "python3";
        sx = "startx";

        killn = "killall -q";
        memhog = "ps -eo pid,ppid,cmd,%mem --sort=-%mem | head";
        cpuhog = "ps -eo pid,ppid,cmd,%cpu --sort=-%cpu | head";
        ports = "sudo ss -tulpn";
        beep = ''echo -e "\a"; sleep 0.1; echo -e "\a"'';
        timestamp = "date '+%Y-%m-%d %H:%M:%S'";
        isodate = "date +%Y-%m-%dT%H:%M:%S%z";

        space = "cat /dev/zero > zero.fill && sync && sleep 1 && sync && rm -f zero.fill";
        show = "defaults write com.apple.finder AppleShowAllFiles -bool true && killall Finder";
        hide = "defaults write com.apple.finder AppleShowAllFiles -bool false && killall Finder";
        bsnap = ''sudo btrfs subvolume snapshot / "/snapshots/root_$(date +%Y-%m-%d_%H-%M)"'';
        colormap = ''for i in {0..255}; do print -Pn "%K{$i}  %k%F{$i}''${(l:3::0:)i}%f " ''${''${(M)$((i%6)):#3}:+$'\n'}; done'';
      }
      |> (shellAliases: {
        bash = { inherit shellAliases; };
        zsh = { inherit shellAliases; };
      });
  };
}
