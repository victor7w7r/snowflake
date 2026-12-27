{
  den.aspects.programs.kitty.provides.to-users.homeManager =
    {
      lib,
      isServer,
      isLive,
      pkgs,
      ...
    }:
    {
      programs.kitty = {
        enable = true;
        font = {
          name = "JetBrainsMono Nerd Font";
          size = if pkgs.stdenv.hostPlatform.isLinux then 9.3 else 11.5;
        };
        shellIntegration = {
          enableBashIntegration = true;
          enableZshIntegration = true;
        };
        keybindings = {
          "ctrl+shift+plus" = "change_font_size all +0.1";
          "ctrl+shift+minus" = "change_font_size all -0.1";
        };
        settings = {
          background_blur = if pkgs.stdenv.hostPlatform.isLinux then 2 else 20;
          background_opacity = "0.8";
          close_on_child_death = true;
          confirm_os_window_close = 0;
          cursor = "#f5e0dc";
          cursor_blink_interval = "0.5";
          cursor_shape = "beam";
          cursor_trail = 0;
          cursor_text_color = "#1e1e2e";
          dynamic_background_opacity = true;
          enable_audio_bell = false;
          enabled_layouts = "fat, tall, vertical";
          initial_window_width = if pkgs.stdenv.hostPlatform.isLinux then "121c" else "170c";
          initial_window_height = if pkgs.stdenv.hostPlatform.isLinux then "24c" else "50c";
          foreground = "#cdd6f4";
          background = "#1e1e2e";
          selection_foreground = "#1e1e2e";
          selection_background = "#f5e0dc";
          remember_window_size = "no";
          "modify_font cell_height" = "-1px";
          "modify_font baseline" = 1;
          url_color = "#f5e0dc";
          active_border_color = "#b4befe";
          inactive_border_color = "#6c7086";
          bell_border_color = "#f9e2af";
          wayland_titlebar_color = "system";
          active_tab_foreground = "#11111b";
          active_tab_background = "#cba6f7";
          inactive_tab_foreground = "#cdd6f4";
          inactive_tab_background = "#181825";
          tab_bar_background = "#11111b";
          mark1_foreground = "#1e1e2e";
          mark1_background = "#b4befe";
          mark2_foreground = "#1e1e2e";
          mark2_background = "#cba6f7";
          mark3_foreground = "#1e1e2e";
          mark3_background = "#74c7ec";
          color0 = "#45475a";
          color8 = "#585b70";
          color1 = "#f38ba8";
          color9 = "#f38ba8";
          color2 = "#a6e3a1";
          color10 = "#a6e3a1";
          color3 = "#f9e2af";
          color11 = "#f9e2af";
          color4 = "#89b4fa";
          color12 = "#89b4fa";
          color5 = "#f5c2e7";
          color13 = "#f5c2e7";
          color6 = "#94e2d5";
          color14 = "#94e2d5";
          color7 = "#bac2de";
          color15 = "#a6adc8";

          mouse_hide_wait = "-1.0";
          window_padding_width = 5;
          tab_bar_margin_width = 5;
          update_check_interval = 0;
          term = "xterm-kitty";

          allow_remote_control = true;
          listen_on = "unix:/tmp/kitty";
          notify_on_cmd_finish = "unfocused";
          scrollback_pager = "less --chop-long-lines --raw-control-chars +INPUT_LINE_NUMBER";

          macos_option_as_alt = "left";
          macos_quit_when_last_window_closed = true;
          macos_window_resizable = true;
          macos_thicken_font = 0.3;
          macos_traditional_fullscreen = true;
          macos_show_window_title_in = "window";
          macos_titlebar_color = "background";
        }
        // (lib.optionalAttrs (isServer || isLive) { sync_to_monitor = "no"; });
      };
    };
}
