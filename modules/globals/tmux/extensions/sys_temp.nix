{
  tmux.ext.string.temp = /* sh */ ''
    get_temp() {
      case "$(uname -s)" in
        Linux)
          if grep -q "Raspberry" /proc/device-tree/model 2>/dev/null; then
            echo "$(vcgencmd measure_temp | sed 's/temp=//')"
          else
            echo "$(( $(cat /sys/class/thermal/thermal_zone0/temp 2>/dev/null || echo 0) / 1000 ))°C"
          fi
          ;;
        Darwin)
          if command -v osx-cpu-temp >/dev/null 2>&1; then
            osx-cpu-temp
          elif command -v smc >/dev/null 2>&1; then
            smc -f | awk '/TC0P|TC0D|Tp09|Tp0T/ { print $NF "°C"; exit }'
          else
            echo "N/A"
          fi
          ;;
        *)
          echo "N/A"
          ;;
      esac
    }

    main() {
      echo "$(get_temp)"
      sleep 5
    }

    main
  '';
}
