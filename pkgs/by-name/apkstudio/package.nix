{
  appimageTools,
  fetchurl,
  makeDesktopItem,
}:
let
  pname = "apkstudio";
  version = "6.3.0";

  src = fetchurl {
    url = "https://github.com/vaibhavpandeyvpz/apkstudio/releases/download/v${version}/ApkStudio-v${version}-x86_64.AppImage";
    sha256 = "sha256-LHzoyxobE4RovY2haQ7COhhCIgXcB6MRuOwWoijvjfY=";
  };

  contents = appimageTools.extractType2 { inherit pname version src; };

  desktopItem = makeDesktopItem {
    name = "apkstudio";
    exec = "apkstudio";
    icon = "apkstudio";
    comment = "IDE for decompiling, editing & recompiling Android APKs";
    desktopName = "APK Studio";
    genericName = "APK Reverse Engineering IDE";
    categories = [
      "Development"
      "Utility"
    ];
  };
in
appimageTools.wrapType2 {
  inherit pname version src;

  extraPkgs =
    pkgs: with pkgs; [
      apktool
      android-tools
    ];

  extraInstallCommands = ''
    mkdir -p $out/share/applications
    cp ${desktopItem}/share/applications/* $out/share/applications/

    mkdir -p $out/share/icons/hicolor/512x512/apps
    if [ -f ${contents}/apkstudio.png ]; then
      cp ${contents}/apkstudio.png $out/share/icons/hicolor/512x512/apps/apkstudio.png
    elif [ -f ${contents}/.DirIcon ]; then
      cp ${contents}/.DirIcon $out/share/icons/hicolor/512x512/apps/apkstudio.png
    fi
  '';

  meta.platforms = [ "x86_64-linux" ];
}
