{ hypr-colors, self, ... }:
let
  c = hypr-colors.hex;
  assets = "${self}/modules/aspects/dm/hyprland/assets";
  names = [
    "lock"
    "logout"
    "suspend"
    "shutdown"
    "hibernate"
    "reboot"
  ];
  icons = builtins.concatStringsSep "\n" (
    map (n: ''
      #${n} { background-image: image(url("${assets}/${n}.png")); }
    '') names
  );
in
{
  den.aspects.hyprland.provides.to-users.homeManager.programs.wlogout = {
    enable = true;
    layout = [
      {
        label = "lock";
        action = "loginctl lock-session";
        text = "Bloquear";
        keybind = "l";
      }
      {
        label = "logout";
        action = "uwsm stop";
        text = "Cerrar Sesión";
        keybind = "e";
      }
      {
        label = "suspend";
        action = "systemctl suspend";
        text = "Reposo";
        keybind = "u";
      }
      {
        label = "shutdown";
        action = "systemctl poweroff";
        text = "Apagar";
        keybind = "s";
      }
      {
        label = "hibernate";
        action = "systemctl hibernate";
        text = "Hibernar";
        keybind = "h";
      }
      {
        label = "reboot";
        action = "systemctl reboot";
        text = "Reiniciar";
        keybind = "r";
      }
    ];

    style = /* css */ ''
      * {
        background-image: none;
        font-size: 16px;
      }

      window {
        background-color: alpha(${c "crust"}, 0.75);
      }

      button {
        color: ${c "text"};
        background-color: ${c "mauve"};
        outline-style: none;
        border: none;
        border-radius: 0;
        box-shadow: none;
        text-shadow: none;
        background-repeat: no-repeat;
        background-position: center;
        background-size: 20%;
        margin: 200px 0;
        transition: all 0.3s cubic-bezier(.55, 0.0, .28, 1.682);
      }

      button:focus {
        background-color: ${c "surface0"};
        background-size: 30%;
      }

      button:hover {
        background-color: ${c "surface1"};
        background-size: 40%;
        border-radius: 30px;
        margin: 170px 0;
      }

      ${icons}

      #lock {
        border-radius: 20px 0 0 20px;
        margin-left: 200px;
      }

      #reboot {
        border-radius: 0 20px 20px 0;
        margin-right: 200px;
      }

      #lock:hover, #reboot:hover {
        border-radius: 30px;
      }
    '';
  };
}
