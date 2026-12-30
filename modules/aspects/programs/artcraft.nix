{ inputs, ... }: {
  flake-file.inputs.artcraft = {
    url = "github:devitek/artcraft-nixos";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  den.aspects.programs.artcraft = { user, ... }: {
    nixos.environment.persistence."/nix/persist".users."${user.name}".directories = [
      ".config/deckcraft"
      ".config/effectcraft"
      ".config/gridcraft"
      ".config/photocraft"
      ".config/vectorcraft"
      ".config/wordcraft"
      ".config/PdfCraft"
      ".config/ArtCraft"
      ".local/share/filmcraft"
      ".local/share/pdfcraft"
    ];

    homeManager = {
      imports = [ inputs.artcraft.homeManagerModules.default ];
      programs.artcraft = {
        enable = true;
        apps = [
          "deckcraft"
          "effectcraft"
          "figcraft"
          "filmcraft"
          "gridcraft"
          "pdfcraft"
          "photocraft"
          "vectorcraft"
          "wordcraft"
          #"anicraft"
          #"boxcraft"
        ];
      };
    };
  };
}
