{
  den.aspects.bspwm.provides.to-users.homeManager = { config, pkgs, ... }: {
    services.sxhkd = {
      enable = true;
      keybindings = {
        "super + e" = "thunar";
        "super + w" = "librewolf";
        "super + y" = "kitty -e yazi";
        "super + t" = "kitty";
        "super + r" = "rofi -show drun";
        "alt + Tab" = "rofi -show window";
        "super + shift + l" = "${pkgs.writeShellScript "powermenu" ''
          rofi=${config.programs.rofi.finalPackage}/bin/rofi
          option=$(printf '%s\n' "Cerrar sesión" "Reiniciar" "Apagar" | $rofi -dmenu -i -p "Sistema")
          case "$option" in
            "Cerrar sesión") ${pkgs.bspwm}/bin/bspc quit ;;
            "Reiniciar")     ${pkgs.systemd}/bin/systemctl reboot ;;
            "Apagar")        ${pkgs.systemd}/bin/systemctl poweroff ;;
          esac
        ''}";

        "super + q" = "bspc node -c";
        "super + v" = "bspc node -t '~floating'";
        "super + p" = "bspc node -t '~pseudo_tiled'";
        "super + s" = "bspc node @parent -R 90";
        "super + f" = "bspc desktop -l next";
        "super + shift + q" = "bspc node -k";
        "super + shift + f" = "bspc node -t '~fullscreen'";
        "super + shift + o" = "bspc node -g private";
        "super + shift + Escape" = "bspc node -g locked";

        "super + shift + c" = "${pkgs.xcolor}/bin/xcolor --selection clipboard";
        "super + shift + v" = "CM_LAUNCHER=rofi ${pkgs.clipmenu}/bin/clipmenu";
        "Print" = "${pkgs.writeShellScript "screenshot-region" ''
          dir="$HOME/Pictures"
          mkdir -p "$dir"
          file="$dir/$(date +%Y%m%d-%H%M%S).png"
          ${pkgs.maim}/bin/maim -s "$file" && ${pkgs.xclip}/bin/xclip -selection clipboard -t image/png -i "$file"
        ''}";

        "super + {h,j,k,l}" = "bspc node -f {west,south,north,east}";
        "super + ctrl + {h,j,k,l}" = "bspc node -s {west,south,north,east}";
        "super + {Left,Down,Up,Right}" =
          "bspc node -z {left -30 0 || bspc node -z right -30 0,bottom 0 30 || bspc node -z top 0 30,top 0 -30 || bspc node -z bottom 0 -30,right 30 0 || bspc node -z left 30 0}";

        "alt + ctrl + {h,j,k,l}" = "bspc node -p '~{west,south,north,east}'";
        "alt + ctrl + space" = "bspc node -p cancel";
        "alt + ctrl + {1-4}" = "bspc node -o 0.{1-4}";

        "super + {1-4,0}" = "bspc desktop -f '^{1-4,10}'";
        "super + shift + {1-4,0}" = "bspc node -d '^{1-4,10}' --follow";
        "super + {_,shift + }Tab" = "bspc desktop -f {next,prev}.occupied.local";
        "super + button{5,4}" = "bspc desktop -f {next,prev}.occupied.local";
      };
    };
  };
}
