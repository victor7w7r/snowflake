{
  den.aspects.bspwm.provides.to-users.homeManager = { config, pkgs, ... }: {
    services.sxhkd = {
      enable = true;
      keybindings = {
        "super + f" = "thunar";
        "super + w" = "librewolf";
        "super + e" = "kitty -e yazi";
        "super + t" = "kitty";
        "super + r" = "rofi -show drun -modi drun";
        "super + q" = "bspc node -c";
        "super + shift + q" = "bspc node -k";
        "alt + Tab" = "rofi -show window";
        "super + l" = "${pkgs.writeShellScript "powermenu" ''
          rofi=${config.programs.rofi.finalPackage}/bin/rofi
          option=$(printf '%s\n' "Cerrar sesión" "Reiniciar" "Apagar" | $rofi -dmenu -i -p "Sistema")
          case "$option" in
            "Cerrar sesión") ${pkgs.bspwm}/bin/bspc quit ;;
            "Reiniciar")     ${pkgs.systemd}/bin/systemctl reboot ;;
            "Apagar")        ${pkgs.systemd}/bin/systemctl poweroff ;;
          esac
        ''}";

        "super + shift + t" = "bspc node -t '~pseudo_tiled'";
        "super + shift + f" = "bspc node -t '~fullscreen'";
        "super + shift + o" = "bspc node -g private";
        "super + shift + Escape" = "bspc node -g locked";

        "alt + {a,s,w,d}" =
          "bspc node -z {left -20 0 || bspc node -z right -20 0,bottom 0 20 || bspc node -z top 0 20,top 0 -20 || bspc node -z bottom 0 -20,right 20 0 || bspc node -z left 20 0}";
        "alt + {h,j,k,l}" =
          "bspc node -z {left -20 0 || bspc node -z right -20 0,bottom 0 20 || bspc node -z top 0 20,top 0 -20 || bspc node -z bottom 0 -20,right 20 0 || bspc node -z left 20 0}";
        "alt + {Left,Down,Up,Right}" =
          "bspc node -z {left -20 0 || bspc node -z right -20 0,bottom 0 20 || bspc node -z top 0 20,top 0 -20 || bspc node -z bottom 0 -20,right 20 0 || bspc node -z left 20 0}";

        "alt + ctrl + {a,s,w,d}" = "bspc node -p \~{west,south,north,east}";
        "alt + ctrl + {h,j,k,l}" = "bspc node -p \~{west,south,north,east}";
        "alt + ctrl + {Left,Down,Up,Right}" = "bspc node -p \~{west,south,north,east}";
        "alt + ctrl + space" = "bspc node -p cancel";
        "super + space" = "bspc node -t '~floating'";
        "super + m" = "bspc desktop -l next";

        "alt + ctrl + {1-9}" = "bspc node -o 0.{1-9}";
        "super + {_,shift + }{Left,Down,Up,Right}" = "bspc node -{f,s} {west,south,north,east}";
        "super + {_,shift + }{1-4}" = "bspc {desktop -f,node -d} '^{1-4}'";
      };
    };
  };
}
