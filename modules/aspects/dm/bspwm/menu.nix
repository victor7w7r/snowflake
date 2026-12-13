{
  den.aspects.hyprland.provides.to-users.homeManager = { pkgs, self', ... }: {
    home.packages = with pkgs; [
      rofi-file-browser
      rofi-power-menu
      self'.packages.rofi-process-killer
      wl-clipboard
      wtype
    ];

    programs.rofi = {
      enable = true;
      plugins = [ pkgs.rofi-emoji ];
      font = "monospace 11";

      extraConfig = {
        modi = "drun,window,emoji";
        show-icons = true;
        case-sensitive = false;
        display-drun = "";
        display-window = "";
        display-emoji = "";
        drun-display-format = "{name}";
      };

      theme = "${pkgs.writeText "tema.rasi" ''
        * {
          bg: #1e1e2e;
          surface: #313244;
          selected: #585b70;
          fg: #cdd6f4;

          background-color: transparent;
          text-color: @fg;
        }

        window {
          width: 800px;
          height: 400px;
          location: center;
          border: 2px;
          border-color: @surface;
          border-radius: 10px;
          background-color: @bg;
        }

        mainbox {
          padding: 5px;
          spacing: 8px;
          children: [ inputbar, message, listview ];
        }

        inputbar {
          padding: 6px;
          background-color: @surface;
          border-radius: 6px;
          children: [ entry ];
        }

        entry {
          placeholder: "Qué necesita uwu...";
          placeholder-color: #7f849c;
        }

        listview {
          columns: 1;
          scrollbar: false;
        }

        element {
          padding: 4px;
          spacing: 8px;
          border-radius: 8px;
        }

        element selected {
          background-color: @selected;
        }

        element-icon {
          size: 28px;
        }

        element-text {
          vertical-align: 0.5;
        }

        message {
          padding: 4px;
        }
      ''}";
    };
  };
}
