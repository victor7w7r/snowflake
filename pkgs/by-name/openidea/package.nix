{ pkgs }:
let
  pname = "openidea";
  version = "0.1.65-nightly.20261229";

  src = pkgs.fetchurl {
    url = "https://github.com/l0ng-ai/openidea/releases/download/v${version}/OpenIDEA_${version}_amd64.deb";
    hash = "sha256-ZQarv253RsGNXuUFm6HcCsqiZIkb72rhYk1jSpUc/8o=";
  };

  unwrapped = pkgs.stdenvNoCC.mkDerivation {
    pname = "${pname}-unwrapped";
    inherit version src;

    nativeBuildInputs = [ pkgs.dpkg ];
    dontConfigure = true;
    dontBuild = true;
    dontFixup = true;
    unpackPhase = "dpkg-deb -x $src .";
    installPhase = "mkdir -p $out && cp -r usr $out/";
  };
in
pkgs.buildFHSEnv {
  inherit pname version;

  targetPkgs =
    pkgs: with pkgs; [
      adwaita-icon-theme
      cacert
      cairo
      curl
      dbus
      dejavu_fonts
      fontconfig
      freetype
      gdk-pixbuf
      git
      glib
      glib-networking
      gtk3
      icu
      libGL
      libglvnd
      libsoup_3
      libxkbcommon
      mesa
      openssh
      openssl
      pango
      shared-mime-info
      stdenv.cc.cc.lib
      unzip
      wayland
      webkitgtk_4_1
      xdg-utils
      zip
      zlib
    ];

  passthru = { inherit unwrapped; };

  runScript = pkgs.writeShellScript "openidea-run" ''
    export GIO_EXTRA_MODULES=/usr/lib/gio/modules
    export XDG_DATA_DIRS="${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}:${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}:/usr/share:''${XDG_DATA_DIRS:-}"
    exec ${unwrapped}/usr/bin/openidea "$@"
  '';

  extraInstallCommands = ''
    mkdir -p $out/share/icons
    cp -r ${unwrapped}/usr/share/icons/hicolor $out/share/icons/
    mkdir -p $out/share/applications

    cat > $out/share/applications/openidea.desktop <<EOF
    [Desktop Entry]
    Type=Application
    Name=OpenIDEA
    Comment=An open-source IDE inspired by IntelliJ IDEA
    Exec=$out/bin/openidea
    Icon=openidea
    Terminal=false
    Categories=Development;IDE;
    Keywords=IDE;IntelliJ;Java;Kotlin;Rust;
    StartupWMClass=openidea
    EOF
  '';
}
