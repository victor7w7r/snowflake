{ inputs, pkgs }:
pkgs.python3.pkgs.buildPythonApplication {
  pname = "aliens-eye";
  version = "1.0";
  pyproject = true;
  src = inputs.aliens-eye;
  build-system = with pkgs.python3.pkgs; [ setuptools-scm ];
  dependencies = with pkgs.python3.pkgs; [
    hatchling
    aiohttp-socks
    aiohttp
    brotli
    curl-cffi
    platformdirs
    rich
    selectolax
  ];
}
