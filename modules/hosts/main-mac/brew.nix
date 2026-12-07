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
            "applite"
            "app-cleaner"
            "appcleaner"
            "coteditor"
            "devtoys"
            "dockdoor"
            "go2shell"
            "jordanbaird-ice"
            "jdownloader"
            "loop"
            "lulu"
            "macfuse"
            "maccy"
            "mist"
            "mounty"
            "onyx"
            "openmtp"
            "openzfs"
            "parallels-client"
            "pearcleaner"
            "quicklook-video"
            "stats"
            "siyuan"
            "switchresx"
            "turbo-boost-switcher"
            "vlc"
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
