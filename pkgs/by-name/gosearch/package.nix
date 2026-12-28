{ buildGoModule, inputs }:
buildGoModule {
  pname = "gosearch";
  version = "latest";
  src = inputs.go-search;
  vendorHash = "sha256-NHTKwUSIbNCUco88JbHOo3gt6S37ggee+LWNbHaRGEs=";
  preBuild = ''export GOCACHE="/var/cache/gocache"'';
  doCheck = false;
  ldflags = [
    "-s"
    "-w"
  ];
  flags = [ "-trimpath" ];
  subPackages = [ "." ];
}
