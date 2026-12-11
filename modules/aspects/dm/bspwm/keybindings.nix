{
  den.aspects.bspwm.provides.to-users.homeManager.services.sxhkd = {
    enable = true;
    keybindings = {
      "super + f" = "thunar";
      "super + w" = "librewolf";
      "super + e" = "kitty -e yazi";
      "super + t" = "kitty";
      "super + r" = "rofi -show drun -modi drun";
      "super + {_,shift + }q" = "bspc node -{c,k}";

      "alt + Tab" = "rofi -show window";
      "alt + f" = ''bspc node -t "~"{floating,tiled}'';
      "super + ctrl + {x,y,z}" = "bspc node -g {locked,sticky,private}";

      "super + {_,shift + }{Left,Down,Up,Right}" = "bspc node -{f,s} {west,south,north,east}";

      "super + ctrl + {h,j,k,l}" = "bspc node -p {west,south,north,east}";
      "super + ctrl + {1-9}" = "bspc node -o 0.{1-9}";
      "super + ctrl + space" = "bspc node -p cancel";
      "super + ctrl + shift + space" = "bspc query -N -d | xargs -I id -n 1 bspc node id -p cancel";

      "space + shift + {Left,Down,Up,Right}" =
        "bspc node -z {left -20 0,bottom 0 20,top 0 -20,right 20 0}";
      "super + alt + shift + {h,j,k,l}" = "bspc node -z {right -20 0,top 0 20,bottom 0 -20,left 20 0}";

    };
  };
}
