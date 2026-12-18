{ pkgs }:
let
  compiler = pkgs.writeShellScriptBin "darling-clang" ''
    previous=""
    for arg in "$@"; do
      if [[ "$previous" = -target || "$previous" = --target ]]; then
        case "$arg" in
          *apple-darwin*) exec ${pkgs.llvmPackages_22.clang-unwrapped}/bin/clang "$@" ;;
        esac
      fi
      case "$arg" in
        --target=*apple-darwin*) exec ${pkgs.llvmPackages_22.clang-unwrapped}/bin/clang "$@" ;;
      esac
      previous="$arg"
    done
    exec ${pkgs.llvmPackages_22.stdenv.cc}/bin/clang "$@"
  '';
  compilerxx = pkgs.writeShellScriptBin "darling-clang++" ''
    previous=""
    for arg in "$@"; do
      if [[ "$previous" = -target || "$previous" = --target ]]; then
        case "$arg" in
          *apple-darwin*) exec ${pkgs.llvmPackages_22.clang-unwrapped}/bin/clang++ "$@" ;;
        esac
      fi
      case "$arg" in
        --target=*apple-darwin*) exec ${pkgs.llvmPackages_22.clang-unwrapped}/bin/clang++ "$@" ;;
      esac
      previous="$arg"
    done
    exec ${pkgs.llvmPackages_22.stdenv.cc}/bin/clang++ "$@"
  '';
  runtime = pkgs.llvmPackages_22.stdenv.mkDerivation rec {
    pname = "darling";
    version = "0.1.20260608";
    src = pkgs.fetchurl {
      url = "https://github.com/darlinghq/darling/releases/download/v${version}/darling-source.tar.xz";
      sha256 = "4fc9eb9a94af2aa396d4fafa0b6bbf0bcd7e210170854d143c080de3b5bb8df7";
    };

    nativeBuildInputs = with pkgs; [
      cmake
      ninja
      pkg-config
      python3
      bison
      flex
      libcap
      binutils
    ];
    buildInputs = with pkgs; [
      libbsd
      openssl
      libxml2
    ];
    dontFixCmake = true;
    dontPatchShebangs = true;
    dontCheckForBrokenSymlinks = true;
    cmakeBuildType = " ";
    cmakeFlags = [
      "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
      "-DCMAKE_C_COMPILER=${compiler}/bin/darling-clang"
      "-DCMAKE_CXX_COMPILER=${compilerxx}/bin/darling-clang++"
      "-DCMAKE_ASM-ATT_COMPILER=${pkgs.binutils}/bin/as"
      "-DTARGET_i386=OFF"
      "-DCOMPONENTS=system"
      "-DCOMPILE_PY2_BYTECODE=OFF"
      "-DENABLE_METAL=OFF"
      "-DDARLING_NO_CCACHE=ON"
    ];
    postPatch = ''
      chmod +x src/external/bootstrap_cmds/migcom.tproj/mig.sh
      patchShebangs src/external/bootstrap_cmds/migcom.tproj/mig.sh \
        src/external/darlingserver/scripts src/external/openssl_certificates/scripts
      substituteInPlace src/startup/CMakeLists.txt --replace-fail SETUID ""
      substituteInPlace src/external/basic_cmds/CMakeLists.txt --replace-fail SETGID ""
      substituteInPlace CMakeLists.txt \
        --replace-fail 'install(CODE "execute_process(COMMAND bash ''${DARLING_TOP_DIRECTORY}/tools/shutdown-user.sh)")' ""
    '';

  };
  launcher = pkgs.writeShellScript "darling" ''
    set -e
    export DPREFIX="''${DPREFIX:-$HOME/.darling}"
    if [[ -r "$DPREFIX/.init.pid" ]]; then
      darling_pid=$(<"$DPREFIX/.init.pid")
      if [[ "$darling_pid" =~ ^[0-9]+$ && -r "/proc/$darling_pid/comm" ]] \
          && [[ $(<"/proc/$darling_pid/comm") = darlingserver ]]; then
        exec ${pkgs.util-linux}/bin/nsenter --target "$darling_pid" --user \
          --preserve-credentials ${runtime}/bin/darling "$@"
      fi
    fi
    if [[ ! -d "$DPREFIX" ]]; then
      ${pkgs.util-linux}/bin/unshare --user --map-root-user --mount \
        ${runtime}/bin/darling --version >/dev/null 2>&1
      ${pkgs.coreutils}/bin/mkdir -p "$DPREFIX/private/tmp" "$DPREFIX/Users/Shared"
    fi
    exec ${pkgs.util-linux}/bin/unshare --user --map-root-user --mount \
      ${runtime}/bin/darling "$@"
  '';
in
pkgs.symlinkJoin {
  name = "darling-${runtime.version}";
  inherit (runtime) version meta;
  paths = [ runtime ];
  postBuild = ''
    rm "$out/bin/darling"
    ln -s ${launcher} "$out/bin/darling"
  '';
}
