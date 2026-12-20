{ pkgs }:
pkgs.appimageTools.wrapType2 {
  pname = "x86sim";
  version = "latest";
  src = pkgs.fetchurl {
    url = "https://github.com/x86sim/x86sim/releases/download/v0.18.0/x86sim-0.18.0-x86_64.AppImage";
    sha256 = "sha256-Wz6hIhTmJt6/ux7FFrck7cKgM1CI3jBXOSogLJqYdWA=";
  };
  extraPkgs = pkgs: with pkgs; [ ];
}
