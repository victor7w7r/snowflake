{ inputs, ... }:
{
  flake-file.inputs.nix-homebrew.url = "github:zhaofengli/nix-homebrew";

  den.aspects.main-mac.brew.darwin =
    { lib, ... }:
    let
      user = "victor7w7r";
    in
    {
      imports = [ inputs.nix-homebrew.darwinModules.nix-homebrew ];

      nix-homebrew = {
        enable = true;
        inherit user;
        enableFishIntegration = false;
        enableRosetta = false;
        autoMigrate = true;
        mutableTaps = true;
      };

      homebrew = {
        enable = true;
        caskArgs.appdir = "~/Applications";
        onActivation = {
          autoUpdate = true;
          upgrade = true;
          cleanup = "uninstall";
          extraFlags = [ "--verbose" ];
        };
        global = {
          autoUpdate = true;
          brewfile = true;
        };

        casks =
          let
            mkGreedy = caskName: {
              name = caskName;
              greedy = true;
            };
          in
          lib.map mkGreedy [
            "alt-tab"
            "android-platform-tools"
            "app-cleaner"
            "appcleaner"
            "applite"
            "bruno"
            "coteditor"
            "devtoys"
            "discord"
            "dockdoor"
            "go2shell"
            "intellij-idea"
            "jdownloader"
            "jordanbaird-ice"
            "loop"
            "lulu"
            "kid3"
            "maccy"
            "macfuse"
            "mist"
            "mounty"
            "onyx"
            "openmtp"
            "openzfs"
            "parallels-client"
            "pdfcraft"
            "pearcleaner"
            "photocraft"
            "quicklook-video"
            "siyuan"
            "spotify"
            "stats"
            "switchresx"
            "transmission"
            "turbo-boost-switcher"
            "vectorcraft"
            "vlc"
            "wordcraft"
            "zed"
            "zen"
          ];

        brews = [
          "mananapr/cfiles/cfiles"
          "orangekame3/tap/paclear"
          "qnkhuat/tap/termishare"
          "arttime"
          "cfonts"
          "progressline"
          "pyenv-virtualenv"
        ];
      };
    };
}
