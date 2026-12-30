{
  tmux.ext.string.cpu-info =
    { lib, pkgs }:
    let
      gawk = lib.getExe pkgs.gawk;
    in
    /* sh */ ''
      normalize_percent_len() {
        local max_len=5
        local val="$1"
        local percent_len=''${#val}
        local diff_len=$((max_len - percent_len))

        if (( diff_len <= 0 )); then
          printf '%s\n' "$val"
          return
        fi

        local left_spaces=$(( (diff_len + 1) / 2 ))
        local right_spaces=$(( diff_len / 2 ))

        printf '%*s%s%*s\n' "$left_spaces" "" "$val" "$right_spaces" ""
      }

      get_percent() {
        case $(uname -s) in
          Linux)
            percent=$(LC_ALL=C sysstat 1 1 | ${gawk} '
              /Average:|Media:/ { idle=''${''$NF} }
              END {
                if (idle == "" || idle !~ /^[0-9.]+$/) { print "0%"; exit }
                usage = 100 - idle
                if (usage < 0) usage = 0
                if (usage > 100) usage = 100
                printf "%.0f%%\n", usage
              }
            ')
            normalize_percent_len "$percent"
          ;;

          Darwin)
            cpuusage=$(LC_ALL=C /usr/bin/top -l 2 -n 0 | ${gawk} -F'[:, ]+' '
              /CPU usage:/ { idle=''${''$(NF-1)} }
              END {
                gsub(/%/, "", idle)
                if (idle == "" || idle !~ /^[0-9.]+$/) { print 0; exit }
                usage = 100 - idle
                if (usage < 0) usage = 0
                if (usage > 100) usage = 100
                printf "%.0f\n", usage
              }
            ')
            percent="''${cpuusage}%"
            normalize_percent_len "$percent"
          ;;

         CYGWIN* | MINGW32* | MSYS* | MINGW*) ;;
        esac
      }
    '';
}
