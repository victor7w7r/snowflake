{ hypr-colors, ... }: {
  den.aspects.hyprland.provides.to-users.homeManager = { pkgs, ... }: {
    services.swayosd = {
      enable = true;
      stylePath =
        let
          colors = {
            surface = hypr-colors.hex "base";
            surface_bright = hypr-colors.hex "surface1";
            primary = hypr-colors.hex "mauve";
            on_surface = hypr-colors.hex "text";
          };
        in
        pkgs.writeText "style.css" /* css */ ''
          window {
            padding: 0 1em;
            border: none;
            border-radius: 10em;
            background-color: alpha(${colors.surface}, 0.85);
          }
          #container { margin: 1em; }
          image, label { color: ${colors.on_surface}; }
          image { color: ${colors.primary}; }
          image:disabled, label:disabled { opacity: 0.5; }
          progressbar {
            min-height: 0.5em;
            border-radius: 100em;
            background: transparent;
            border: none;
          }
          progressbar:disabled { opacity: 0.5; }
          trough {
            min-height: inherit;
            border-radius: inherit;
            border: none;
            background-color: ${colors.surface_bright};
          }
          progress {
            min-height: inherit;
            border-radius: inherit;
            border: none;
            background-color: ${colors.primary};
          }
        '';
    };
  };
}
