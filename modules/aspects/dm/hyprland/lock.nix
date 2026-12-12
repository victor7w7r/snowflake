{ self, ... }: {
  den.aspects.hyprland.provides.to-users.homeManager.programs.hyprlock = {
    enable = true;
    settings =
      let
        font = "JetBrainsMono Nerd Font";
        text = "rgb(cdd6f4)";
        accent = "rgb(b4befe)";
        surface = "rgb(313244)";
      in
      {
        general = {
          disable_loading_bar = true;
          hide_cursor = true;
        };

        background = {
          path = "${self}/assets/images/wallpaper.jpg";
          color = "$base";
          blur_passes = 0;
          monitor = "";
        };

        label = [
          {
            text = ''cmd[update:30000] echo "<b><big> $(date +"%R") </big></b>"'';
            color = text;
            font_size = 110;
            font_family = font;
            shadow_passes = 3;
            shadow_size = 3;
            position = "0, -100";
            halign = "center";
            valign = "top";
          }
          {
            monitor = "";
            text = ''cmd[update:43200000] echo "$(date +"%A, %d %B %Y")"'';
            color = text;
            font_size = 18;
            font_family = font;
            position = "0, -300";
            halign = "center";
            valign = "top";
          }

        ];

        image = {
          monitor = "";
          path = "${self}/assets/images/avatar.png";
          size = 125;
          border_color = accent;
          position = "0, -450";
          halign = "center";
          valign = "center";
        };

        input-field = {
          monitor = "";
          size = "300, 60";
          outline_thickness = 4;
          dots_size = 0.2;
          dots_spacing = 0.4;
          dots_center = true;
          outer_color = accent;
          inner_color = surface;
          font_color = text;
          fade_on_empty = false;
          placeholder_text = ''<span foreground="##$textAlpha"><i>󰌾  Logged in as </i><span foreground="##$accentAlpha">$USER</span></span>'';
          hide_input = false;
          check_color = accent;
          fail_color = "rgb(f38ba8)";
          fail_text = "<i>$FAIL <b>($ATTEMPTS)</b></i>";
          capslock_color = "rgb(f9e2af)";
          position = "0, -100";
          halign = "center";
          valign = "center";
        };
      };
  };
}
