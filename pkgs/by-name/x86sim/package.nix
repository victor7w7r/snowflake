{ lib, pkgs }:
let
  version = "0.18.0";

  src = pkgs.fetchurl {
    url = "https://github.com/x86sim/x86sim/releases/download/v${version}/x86sim-${version}-x86_64.AppImage";
    hash = "sha256-ZLwHqNGoh4drCBTo/uk1DtH4CqTQa1KEwXncZPdCR7w=";
  };

  fhs = pkgs.buildFHSEnv (
    pkgs.appimageTools.defaultFhsEnvArgs
    // {
      pname = "x86sim-fhs";
      inherit version;
      targetPkgs = p: pkgs.appimageTools.defaultFhsEnvArgs.targetPkgs p ++ extraPkgs p;
      runScript = pkgs.writeShellScript "x86sim-fhs-run" ''
        export PATH="${systemd-run}/bin:$PATH"
        exec "$@"
      '';
    }
  );

  systemd-run = pkgs.writeShellScriptBin "systemd-run" ''
    real=${pkgs.systemd}/bin/systemd-run
    all=("$@")
    opts=()
    while [ $# -gt 0 ]; do
      case "$1" in
        --scope) exec "$real" "''${all[@]}" ;;
        -p | -E | -u | --property | --setenv | --unit | --slice)
          opts+=("$1" "$2")
          shift 2
          ;;
        --)
          shift
          break
          ;;
        -*)
          opts+=("$1")
          shift
          ;;
        *) break ;;
      esac
    done
    exec "$real" "''${opts[@]}" -- "$X86SIM_NIX_FHS" "$@"
  '';

  extraPkgs =
    p: with p; [
      (python3.withPackages (ps: [
        ps.pip
        ps.virtualenv
      ]))
      bzip2.dev
      curl
      curl.dev
      ffmpeg
      gcc
      gcc.cc
      git
      glibc.dev
      iproute2
      libedit
      libimobiledevice
      libimobiledevice-glue
      libimobiledevice-glue.dev
      libimobiledevice.dev
      libplist
      libplist.dev
      librsvg
      libusb1.dev
      libusbmuxd
      libuuid
      libxml2
      libxml2.dev
      linuxHeaders
      ncurses
      openssl
      openssl.dev
      pkg-config
      sqlite
      sqlite.dev
      stdenv.cc.cc.lib
      unzip
      usbmuxd
      tesseract
      xz.dev
      zip
      zlib
      zlib.dev
    ];
in
pkgs.writeShellScriptBin "x86sim" ''
  set -eu
  dir="''${XDG_CACHE_HOME:-$HOME/.cache}/x86sim-appimage/${version}"
  if [ ! -x "$dir/AppRun" ]; then
    rm -rf "$dir"
    mkdir -p "$(dirname "$dir")"
    ${lib.getExe pkgs.appimage-run} -x "$dir" ${src} >&2
  fi
  export X86SIM_NIX_FHS=${lib.getExe fhs}
  exec "$X86SIM_NIX_FHS" "$dir/AppRun" "$@"
''
