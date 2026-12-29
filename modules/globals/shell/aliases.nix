{
  den.default.homeManager = { lib, ... }: {
    programs =
      {
        nix-clean = "sudo nix-env -p /nix/var/nix/profiles/system --delete-generations +1 && nix-collect-garbage -d";
        nix-optimize = "nix-store --optimise";
        nix-repair = "nix-store --verify --check-contents --repair";
        nix-compare = ''test "$(readlink -f /run/current-system)" = "$(readlink -f /nix/var/nix/profiles/system)" && echo "YES" || echo "NO"'';

        nvim = "TERM=xterm-kitty nvim";
        vim = "nvim";
        vi = "nvim";
        v = "nvim";

        sudo = "sudo --preserve-env=TMUX";
        _ = "sudo";
        clear = "clear && printf '\\e[3J'";
        c = "clear";
        ssh = "TERM=xterm-256color command ssh";
        cat = "bat -p";
        bat = "bat -P --paging=never";
        b = "bat";
        ncdu = "gdu";

        g = "git";
        lg = "lazygit";
        gg = "lg";

        o = "open .";
        t = "btop";
        top = "t";
        htop = "t";

        find = "fd";
        chmox = "chmod +x";
        mv = "mv -iv";
        rm = "rm -rvif";
        cp = "cp -rvi";
        cdy = "pwd | xclip -i";
        cdp = "cd (xclip -o)";
        cow = "customfortunes | cowsay $(random-opts) --random --super";
        mkdir = "mkdir -pv";
        tarls = "tar -tvf";
        untar = "tar -xf";
        du = "dust";
        biggest = "dust -d 1 -r";
        dux = "dust -x -d 1";
        dud = "dust -D -d 1";
        duf = "dust -d 1";
        grep = "rg -H --color=auto";
        rscp = "rsyncy -avhE --progress --partial --info=stats2 --inplace --no-i-r --numeric-ids --human-readable";
        rsmv = "rsyncy -avhE --no-compress --progress --remove-source-files --partial --info=stats2 --inplace --no-i-r --numeric-ids --human-readable";
        py = "python3";

        killn = "killall -q";
        beep = ''echo -e "\a"; sleep 0.1; echo -e "\a"'';
        space = "cat /dev/zero > zero.fill && sync && sleep 1 && sync && rm -f zero.fill";

        fastfetch = "fastfetch -c $HOME/.config/fastfetch/config.conf";
        faf = "fastfetch";
        fetch = "fastfetch";
        neofetch = "fastfetch";

        timestamp = "date '+%Y-%m-%d %H:%M:%S'";
        datestamp = "date '+%Y-%m-%d'";
        isodate = "date +%Y-%m-%dT%H:%M:%S%z";
        utc = "date -u +%Y-%m-%dT%H:%M:%SZ";
        unixepoch = "date +%s";

        meminfo = "free -m -l -t";
        memhog = "ps -eo pid,ppid,cmd,%mem --sort=-%mem | head";
        cpuhog = "ps -eo pid,ppid,cmd,%cpu --sort=-%cpu | head";
        cpuinfo = "lscpu";
        ports = "netstat -tulanp";

        print-fpath = "for fp in $fpath; do echo $fp; done; unset fp";
        print-path = ''echo $PATH | tr ":" "\n"'';
        print-functions = "print -l \${(k)functions[(I)[^_]*]} | sort";
        myip = "curl icanhazip.com";
        cheat = "curl cheat.sh/";
        joke = "curl https://icanhazdadjoke.com";
        hackernews = "curl hkkr.in";
        worldinternet = "curl https://status.plaintext.sh/t";
        path = ''echo $PATH | tr ":" "\n" | nl'';

        bmtop = ''btm $([ "$COLOR_SCHEME" = "light" ] && echo "--color default-light")'';

        l = "eza --icons --git --classify=auto --color --group-directories-first --sort=extension -a";
        ls = "l";
        ll = lib.mkForce "l -l --octal-permissions --no-permissions --header --group --created --modified";
        lsa = "ls -aG";
        ldot = "ls -ld .*";

        show = "defaults write com.apple.finder AppleShowAllFiles -bool true && killall Finder";
        hide = "defaults write com.apple.finder AppleShowAllFiles -bool false && killall Finder";

        btrfs-snap = "sudo btrfs subvolume snapshot / /snapshots/root_(date +'%Y-%m-%d_%H:%M')";
        s = "startx";

        colormap = ''for i in {0..255}; do print -Pn "%K{$i}  %k%F{$i}''${(l:3::0:)i}%f " ''${''${(M)$((i%6)):#3}:+$'\n'}; done'';
      }
      |> (shellAliases: {
        bash = { inherit shellAliases; };
        zsh = { inherit shellAliases; };
      });
  };
}
