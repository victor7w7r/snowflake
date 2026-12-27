{
  den.aspects.hyprland.provides.to-users.homeManager = { pkgs, ... }: {
    services.dunst = {
      enable = true;
      iconTheme = {
        name = "Colloid-Purple-Catppuccin-Dark";
        package = pkgs.colloid-icon-theme.override {
          schemeVariants = [ "catppuccin" ];
          colorVariants = [ "purple" ];
        };
      };

      settings = {
        global = {
          frame_color = "#cba6f7";
          separator_color = "frame";
          highlight = "#cba6f7";
          sort = "update";
          transparency = 5;
        };

        urgency_low = {
          background = "#1e1e2e";
          foreground = "#cdd6f4";
          timeout = 5;
        };

        urgency_normal = {
          background = "#1e1e2e";
          foreground = "#cdd6f4";
          timeout = 10;
        };

        urgency_critical = {
          background = "#1e1e2e";
          foreground = "#cdd6f4";
          frame_color = "#fab387";
          timeout = 15;
        };
      };
    };
  };
}
